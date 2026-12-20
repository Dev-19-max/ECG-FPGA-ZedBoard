"""Generate self-checking ECG Verilog projects for Modules 1–5.

Run interactively: python generate_ecg_tests.py
Or: python generate_ecg_tests.py --module 3 --mode till
Use --mode single to test only the selected module.
"""
import argparse
from collections import deque
from pathlib import Path
import re
import shutil

"""Integer, sample-by-sample reference for the ECG stream."""
from collections import deque

MASK = (1 << 32) - 1
PVC_WIDTH = 16

class Window:
    def __init__(self, n):
        self.q = deque([0]*n)
        self.total = 0
    def push(self, x):
        self.total += x - self.q.pop()
        self.q.appendleft(x)
        return self.total

def front_end(samples):
    a,b,c,d = Window(24),Window(24),Window(64),Window(54)
    lp_hist = deque([0]*32)
    xhist = deque([0]*4)
    out=[]
    for x in samples:
        lp = b.push(a.push(int(x))) >> 9
        delayed=lp_hist.pop()
        lp_hist.appendleft(lp)
        hp=max(-32768,min(32767,delayed-(c.push(lp)>>6)))
        deriv=(2*hp+xhist[0]-xhist[2]-2*xhist[3])>>3
        xhist.pop()
        xhist.appendleft(hp)
        out.append(d.push(deriv*deriv)>>6)
    return out

def update8(old, sample):
    return (old + ((sample-old)>>3)) & MASK

class Detector:
    def __init__(self):
        self.state='LEARN'
        self.count=self.maximum=self.spki=self.npki=0
        self.p1=self.p2=self.width=self.elapsed=self.beats=0
        self.rr=288
        self.have=False
        self.candidate=self.cwidth=0
    def step(self, x):
        threshold=self.npki+((self.spki-self.npki)>>2)
        peak=self.p1>self.p2 and self.p1>=x
        oldwidth=self.width
        self.width=min(65535,self.width+1) if x>threshold else 0
        flag=width=0
        if self.state=='LEARN':
            self.maximum=max(self.maximum,x)
            if self.count==719:
                self.spki=self.maximum>>1
                self.npki=self.maximum>>3
                self.state='SEARCH'
                self.elapsed=73
            else:
                self.count+=1
        else:
            elapsed=min(65535,self.elapsed+1)
            timeout=self.rr+(self.rr>>1)+(self.rr>>3)+(self.rr>>5)
            state=self.state
            self.elapsed=elapsed
            if state=='REFRACTORY' and elapsed>72:
                self.state='SEARCH'
            accepted=state=='SEARCH' and peak and elapsed>72 and self.p1>threshold
            back=state=='SEARCH' and elapsed>timeout and self.candidate!=0 and not accepted
            if accepted or back:
                value=self.p1 if accepted else self.candidate
                width=oldwidth if accepted else self.cwidth
                self.spki=update8(self.spki,value)
                if self.have:
                    self.rr=self.rr-(self.rr>>3)+(elapsed>>3)
                self.have=True
                self.elapsed=0
                self.state='REFRACTORY'
                self.beats=(self.beats+1)&MASK
                self.candidate=self.cwidth=0
                flag=1
            else:
                if peak:
                    self.npki=update8(self.npki,self.p1)
                    if state=='SEARCH' and elapsed>72 and self.p1>(threshold>>1) and self.p1>self.candidate:
                        self.candidate=self.p1
                        self.cwidth=oldwidth
        self.p2,self.p1=self.p1,x
        return (x,flag,self.beats,threshold,width)

class Classifier:
    def __init__(self, cutoff=PVC_WIDTH):
        self.cutoff=cutoff
        self.count=0
        self.hist=[288]*8
        self.have=False
        self.cls=0
        self.bpm=75
        self.measurements=[]
    def step(self,x,flag,width):
        if flag:
            rr=288 if not self.have else min(MASK,self.count+1)
            self.have=True
            self.count=0
            self.hist=[rr]+self.hist[:7]
            avg=sum(self.hist)>>3
            self.cls=3 if rr*5<avg*4 and width>self.cutoff else 1 if avg>360 else 2 if avg<216 else 0
            self.bpm=min(511,21600//max(1,avg))
            self.measurements.append((rr,width,avg,self.cls))
        else:
            self.count=min(MASK,self.count+1)
        return (flag<<31)|(self.cls<<29)|(self.bpm<<20)|min(x,0xfffff)


FILES = ["ecg_bandpass.v", "ecg_deriv_square.v", "ecg_mwi.v",
         "ecg_peak_detector.v", "ecg_classifier.v"]
HOME = Path.home() / "Downloads" / "ECG_Modules_1_to_3"


def locate_rtl(base, name):
    for folder in (base, base / "Module_4", base / "Module_5"):
        path = folder / name
        if path.is_file():
            return path
    raise FileNotFoundError(f"Cannot find {name} under {base}")


def load_samples(base):
    # Prefer the existing 10,000-sample record-119 testbench.
    source = base / "Module_5" / "tb_ecg_soc_top.v"
    if source.is_file():
        pattern = r"\binputs\[(\d+)\]\s*=\s*16'h([0-9a-fA-F]+)\s*;"
    else:
        source = base / "tb_ecg_pt_chain.v"
        pattern = r"\bin_mem\[(\d+)\]\s*=\s*16'h([0-9a-fA-F]+)\s*;"
    pairs = {int(i): int(v, 16) for i, v in re.findall(
        pattern, source.read_text(encoding="utf-8"))}
    if not pairs or set(pairs) != set(range(len(pairs))):
        raise ValueError(f"Missing or incomplete input vectors in {source}")
    return [pairs[i] - 65536 if pairs[i] >= 32768 else pairs[i]
            for i in range(len(pairs))]


def calculate(samples):
    # Each list contains one value per accepted input sample.
    bp1, bp2, bp3 = Window(24), Window(24), Window(64)
    lp_delay = deque([0] * 32)
    history = deque([0] * 4)
    integrator = Window(54)
    detector, classifier = Detector(), Classifier()
    stages = [[] for _ in range(5)]
    detector_inputs = []
    for x in samples:
        lp = bp2.push(bp1.push(x)) >> 9
        delayed = lp_delay.pop()
        lp_delay.appendleft(lp)
        bp = max(-32768, min(32767, delayed - (bp3.push(lp) >> 6)))
        d = (2 * bp + history[0] - history[2] - 2 * history[3]) >> 3
        history.pop()
        history.appendleft(bp)
        sq = d * d
        energy = integrator.push(sq) >> 6
        row = detector.step(energy)
        value, flag, count, threshold, width = row
        packed_detector = (((((value << 1) | flag) << 32 | count) << 32
                            | threshold) << 32) | width
        packed_class = classifier.step(value, flag, width)
        for target, val in zip(stages, (bp & 65535, sq, energy,
                                        packed_detector, packed_class)):
            target.append(val)
        detector_inputs.append((value << 33) | (flag << 32) | width)
    return stages, detector_inputs


def chain_wrapper(n):
    # Modules 2 and 4 need small wrappers for the partial pipelines.
    name = f"ecg_chain_to_{n}"
    detector_ports = ("""
    output wire m_axis_r_peak,
    output wire [31:0] m_axis_beat_count, m_axis_thr1, m_axis_qrs_width,
""" if n == 4 else "")
    parts = [f"""\u0060timescale 1ns/1ps
module {name}(
    input wire aclk, aresetn,
    input wire signed [15:0] s_axis_tdata,
    input wire s_axis_tvalid, s_axis_tlast,
    output wire s_axis_tready,
{detector_ports}
    output wire [31:0] m_axis_tdata,
    output wire m_axis_tvalid, m_axis_tlast,
    input wire m_axis_tready
);""",
        "wire signed [15:0] bp; wire bv, br, bl;",
        """ecg_bandpass u_bp(.aclk(aclk),.aresetn(aresetn),
    .s_axis_tdata(s_axis_tdata),.s_axis_tvalid(s_axis_tvalid),
    .s_axis_tready(s_axis_tready),.s_axis_tlast(s_axis_tlast),
    .m_axis_tdata(bp),.m_axis_tvalid(bv),.m_axis_tready(br),.m_axis_tlast(bl));"""]
    if n == 2:
        parts.append("""ecg_deriv_square u_sq(.aclk(aclk),.aresetn(aresetn),
    .s_axis_tdata(bp),.s_axis_tvalid(bv),.s_axis_tready(br),.s_axis_tlast(bl),
    .m_axis_tdata(m_axis_tdata),.m_axis_tvalid(m_axis_tvalid),
    .m_axis_tready(m_axis_tready),.m_axis_tlast(m_axis_tlast));""")
    else:
        parts += ["wire [31:0] sq, mw; wire sv, sr, sl, mv, mr, ml;",
            """ecg_deriv_square u_sq(.aclk(aclk),.aresetn(aresetn),
    .s_axis_tdata(bp),.s_axis_tvalid(bv),.s_axis_tready(br),.s_axis_tlast(bl),
    .m_axis_tdata(sq),.m_axis_tvalid(sv),.m_axis_tready(sr),.m_axis_tlast(sl));""",
            """ecg_mwi u_mwi(.aclk(aclk),.aresetn(aresetn),
    .s_axis_tdata(sq),.s_axis_tvalid(sv),.s_axis_tready(sr),.s_axis_tlast(sl),
    .m_axis_tdata(mw),.m_axis_tvalid(mv),.m_axis_tready(mr),.m_axis_tlast(ml));""",
            """ecg_peak_detector u_det(.aclk(aclk),.aresetn(aresetn),
    .s_axis_tdata(mw),.s_axis_tvalid(mv),.s_axis_tready(mr),.s_axis_tlast(ml),
    .m_axis_tdata(m_axis_tdata),.m_axis_tvalid(m_axis_tvalid),
    .m_axis_tready(m_axis_tready),.m_axis_tlast(m_axis_tlast),
    .m_axis_r_peak(m_axis_r_peak),.m_axis_beat_count(m_axis_beat_count),
    .m_axis_thr1(m_axis_thr1),.m_axis_qrs_width(m_axis_qrs_width));"""]
    return name, "\n".join(parts + ["endmodule", ""])


def make_testbench(dut, n, mode, inputs, expected, iw, ow):
    tb = "tb_" + dut
    detector = n == 4
    classifier = mode == "single" and n == 5
    decl = ""
    in_ports = ".s_axis_tdata(sd)"
    if classifier:
        in_ports = (".s_axis_tdata(sd[64:33]),.s_axis_r_peak(sd[32]),"
                    ".s_axis_qrs_width(sd[31:0])")
    if detector:
        decl = "wire [31:0] data_o, count_o, thr_o, width_o; wire peak_o;"
        out_ports = (".m_axis_tdata(data_o),.m_axis_r_peak(peak_o),"
                     ".m_axis_beat_count(count_o),.m_axis_thr1(thr_o),"
                     ".m_axis_qrs_width(width_o)")
        assign = "assign md={data_o,peak_o,count_o,thr_o,width_o};"
    else:
        out_ports = ".m_axis_tdata(md)"
        assign = ""
    lines = [f"""\u0060timescale 1ns/1ps
module {tb};
localparam N={len(inputs)};
reg clk=0, resetn=0, sv=0, mr=0, sl=0;
reg [{iw-1}:0] sd=0;
wire sr,mv,ml;
wire [{ow-1}:0] md;
reg [{iw-1}:0] inputs[0:N-1];
reg [{ow-1}:0] expected[0:N-1];
{decl}
{dut} dut(.aclk(clk),.aresetn(resetn),{in_ports},
    .s_axis_tvalid(sv),.s_axis_tready(sr),.s_axis_tlast(sl),
    {out_ports},.m_axis_tvalid(mv),.m_axis_tready(mr),.m_axis_tlast(ml));
{assign}
always #5 clk=~clk;
integer sent=0, got=0, cycles=0;
reg accepted=0;
reg [31:0] rng=32'h315ace21;
initial begin"""]
    lines.extend(f"  inputs[{i}]={iw}'h{a:x}; expected[{i}]={ow}'h{b:x};"
                 for i, (a, b) in enumerate(zip(inputs, expected)))
    lines.append("""  repeat(5) @(negedge clk);
  resetn=1;
end
always @(negedge clk) if(resetn) begin
  rng={rng[30:0],rng[31]^rng[21]^rng[1]^rng[0]};
  mr=rng[4]|rng[9];
  if(!sv || accepted) begin
    if(sent<N && (rng[0]|rng[3])) begin
      sd=inputs[sent]; sl=(sent%257==256 || sent==N-1); sv=1;
    end else sv=0;
  end
end
always @(posedge clk) if(resetn) begin
  cycles=cycles+1;
  accepted=sv && sr;
  if(accepted) sent=sent+1;
  if(mv && mr) begin
    if(got>=N || md !== expected[got] || ml !== ((got%257==256 || got==N-1) ? 1'b1 : 1'b0)) begin
      $display("FAIL index=%0d actual=%h expected=%h last=%b",got,md,expected[got],ml);
      $finish;
    end
    got=got+1;
    if(got==N) begin
      $display("PASS %m %0d words",got);
      $finish;
    end
  end
  if(cycles>N*60) begin $display("FAIL timeout sent=%0d got=%0d",sent,got); $finish; end
end
endmodule""")
    return tb, "\n".join(lines) + "\n"


def choose(prompt, options):
    while True:
        answer = input(prompt).strip().lower()
        if answer in options:
            return answer
        print("Choose " + ", ".join(options))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--module", type=int, choices=range(1, 6))
    parser.add_argument("--mode", choices=("single", "till"))
    parser.add_argument("--rtl-dir", type=Path, default=HOME)
    parser.add_argument("--out-dir", type=Path,
                        default=Path.home() / "Downloads" / "ECG_Generated")
    parser.add_argument("--samples", type=int, default=0,
                        help="Limit samples; 0 uses all available")
    args = parser.parse_args()
    n = args.module or int(choose("Module (1-5): ", list("12345")))
    mode = args.mode or choose("Mode: single or till? ", ["single", "till"])
    if args.samples < 0:
        parser.error("--samples must be nonnegative")
    samples = load_samples(args.rtl_dir)
    if args.samples:
        samples = samples[:args.samples]
    stages, detector_inputs = calculate(samples)

    selected = [n-1] if mode == "single" else list(range(n))
    sources = [locate_rtl(args.rtl_dir, FILES[i]) for i in selected]
    if mode == "single":
        dut = Path(FILES[n-1]).stem
        inputs = ([v & 65535 for v in samples] if n == 1 else
                  stages[0] if n == 2 else stages[1] if n == 3 else
                  stages[2] if n == 4 else detector_inputs)
    else:
        dut = (Path(FILES[0]).stem if n == 1 else "ecg_pt_chain" if n == 3
               else "ecg_soc_top" if n == 5 else f"ecg_chain_to_{n}")
        inputs = [v & 65535 for v in samples]
        if n in (3, 5):
            sources.append(locate_rtl(args.rtl_dir, dut + ".v"))
    iw = 65 if mode == "single" and n == 5 else 16 if mode == "till" or n <= 2 else 32
    ow = 16 if n == 1 else 129 if n == 4 else 32
    tb_name, tb_text = make_testbench(dut, n, mode, inputs, stages[n-1], iw, ow)

    args.out_dir.mkdir(parents=True, exist_ok=True)
    target = args.out_dir / f"{mode}_{n}"
    suffix = 2
    while target.exists():
        target = args.out_dir / f"{mode}_{n}_{suffix}"
        suffix += 1
    target.mkdir()
    for source in sources:
        shutil.copy2(source, target / source.name)
    if mode == "till" and n in (2, 4):
        _, wrapper = chain_wrapper(n)
        (target / (dut + ".v")).write_text(wrapper, encoding="utf-8")
    (target / (tb_name + ".v")).write_text(tb_text, encoding="utf-8")
    print(f"\nCreated {target}")
    print(f"Design top: {dut}")
    print(f"Simulation top: {tb_name}")
    print(f"Expected: PASS {tb_name} {len(samples)} words")
    print("Add non-tb .v files as Design Sources and tb_*.v as Simulation Sources.")


if __name__ == "__main__":
    main()


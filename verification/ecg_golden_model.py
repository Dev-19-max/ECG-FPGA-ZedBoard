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

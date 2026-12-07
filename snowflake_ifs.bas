'SnowIFS

Const width=320
Const height=320
Const iters=250000
CLS

w=width
h=height
cx=w/2
cy=h/2
scale=w*0.45

xd=0
yd=0
cos60=Cos(Pi/3)
sin60=Sin(Pi/3)
Randomize &H12345678
For i=1 To iters
rn=Int(99*Rnd())
If rn<20 Then
nx=0.6*x
ny=0.6*y
ElseIf rn<45 Then
nx=0.4*x+0.6
ny=0.2*y
Else
nx=cos60*x-sin60*y
ny=sin60*x+cos60*y
EndIf
x=nx
y=ny

If i>20 Then
px=Int(cx+x*scale)
py=Int(cy-y*scale)

If (px>0) And (px<w) And (py>0) And (py<h) Then
 dist=Sqr(x*x+y*y)
If dist<0.5 Then
 ptc=ic(15,45,130,0,150,235,dist*2)
Else
 ptc=ic(0,150,235,190,245,255,2*dist)
EndIf
Pixel px,py,ptc
EndIf
EndIf
Next i
'Save image "sfi.bmp"
Function ic(r1,g1,b1,r2,g2,b2,t!) As integer
If t!<0 Then t!=0
If t!>1 Then t!=1

r=Int(r1+(r2-r1)*t!)
g=Int(g1+(g2-g1)*t!)
b=Int(b1+(b2-b1)*t!)

ic=RGB(r,g,b)
End Function

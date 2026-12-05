'Barnsley tree fractal
CLS
Dim float cx=0.6
Dim float ci=1.1
Dim integer maxiter=100
Dim integer wi=320
Dim integer he=320

dx=4/(wi-1)
For y=0 To he-1
For x=0 To wi-1
zx=-2+x*dx
zy=2-y*dx

For i=1 To maxiter
If zx>=0 Then
s=1
Else
s=-1
EndIf
tmp=zx-s
zx=cx*tmp-ci*zy
zy=cx*zy+ci*tmp
m2=zx*zx+zy*zy
If m2>4 Then
Pixel x,y,magma(i/maxiter)
Exit For
End If
Next i
Next x
Next y

Function magma(t As float) As integer
Local r,g,b
If t<0 Then t=0
If t>1 Then t=1

If t<0.25 Then
r=79*t/0.25
g=18*t/0.25
b=4+119*t/0.25
ElseIf t<0.5 Then
r=79+102*(t-0.25)/0.25
g=18+ 36*(t-0.25)/0.25
b=123-(t-0.25)/0.25
ElseIf t<0.75 Then
r=181+70*(t-0.5)/0.25
g=54 +81*(t-0.5)/0.25
b=122-25*(t-0.5)/0.25
Else
r=251+(t-0.75)/0.25
g=135+118*(t-0.75)/0.25
b=97 +94*(t-0.75)/0.25
EndIf
magma=RGB(Int(r),Int(g),Int(b))
End Function

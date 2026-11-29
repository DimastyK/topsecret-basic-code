'Circle fractal,VB6
CLS RGB(180,255,200)

Dim cx=MM.HRES/2
Dim cy=MM.VRES/2
Dim r0=Min(MM.HRES,MM.VRES)*0.23

drawfractal(cx,cy,r0,0,4)

Sub drawfractal(x,y,r,d,md)
Local i,an,nx,ny,nr,dist,fc
Local nc=10
Local sc=0.35
Local sa=2*Pi/nc
'color
Select Case d
Case 0,1
fc=RGB(255,0,0)
Case 2
fc=RGB(255,230,50)
Case 3
fc=RGB(180,70,0)
Case Else
fc=RGB(0,120,0)
End Select

Circle x,y,r,1,1,RGB(40,60,20),fc

If d<md Then
nr=r*sc
dist=r+nr*1.25
For i=0 To nc-1
an=i*sa
nx=x+Cos(an)*dist
ny=y+Sin(an)*dist
drawfractal(nx,ny,nr,d+1,md)
Next i
End If
End Sub

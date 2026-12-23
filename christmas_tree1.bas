'Christmas tree, Python
CLS
Color RGB(green)
tree(160,0,0,15,60)
Save image "ctree.bmp"
Sub tree(x,y,a,d,s As float)
Local x0,y0
If d>0 Then
x0=x+s*Sin(a*Pi/180)
y0=y+s*Cos(a*Pi/180)
Line x,290-y,x0,290-y0
tree(x0,y0,a,d-1,s*0.8)
tree(x0,y0,a+120,d-3,s/2)
tree(x0,y0,a+240,d-3,s/2)
EndIf
End Sub

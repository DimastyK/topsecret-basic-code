'Fractal Star demo
Option BASE 0
Option EXPLICIT

Const W% = 320
Const H% = 320
Const MAX_SHAPES% = 1365
Const MAX_DEPTH% = 6
Const STACK_SIZE% = 64

Dim SX!(MAX_SHAPES%)
Dim SY!(MAX_SHAPES%)
Dim SR!(MAX_SHAPES%)
Dim SANG%(MAX_SHAPES%)
Dim SCOL%(MAX_SHAPES%)
Dim ShapeCnt% = 0

Dim StkX!(STACK_SIZE%)
Dim StkY!(STACK_SIZE%)
Dim StkR!(STACK_SIZE%)
Dim StkT%(STACK_SIZE%)
Dim StkState%(STACK_SIZE%)
Dim SP% = 0

Dim SinT!(359)
Dim CosT!(359)
Dim i%
For i% = 0 To 359
  SinT!(i%) = Sin(Rad(i%))
  CosT!(i%) = Cos(Rad(i%))
Next i%

Dim PX%(3)
Dim PY%(3)

Function LevelColor%(t%)
  Select Case t%
    Case 1 : LevelColor% = RGB(RED)
    Case 2 : LevelColor% = RGB(GREEN)
    Case 3 : LevelColor% = RGB(BLUE)
    Case 4 : LevelColor% = RGB(CYAN)
    Case 5 : LevelColor% = RGB(MAGENTA)
    Case 6 : LevelColor% = RGB(YELLOW)
    Case Else : LevelColor% = RGB(WHITE)
  End Select
End Function

Sub BuildFractal(cx!, cy!, r0!, depth%)
  Local x!, y!, r!, t%, st%
  SP% = 0
  StkX!(SP%) = cx!
  StkY!(SP%) = cy!
  StkR!(SP%) = r0!
  StkT%(SP%) = depth%
  StkState%(SP%) = 0
  SP% = SP% + 1

  Do While SP% > 0
    SP% = SP% - 1
    x! = StkX!(SP%)
    y! = StkY!(SP%)
    r! = StkR!(SP%)
    t% = StkT%(SP%)
    st% = StkState%(SP%)

    If t% > 0 Then
      If st% = 0 Then

        StkX!(SP%) = x!
        StkY!(SP%) = y!
        StkR!(SP%) = r!
        StkT%(SP%) = t%
        StkState%(SP%) = 1
        SP% = SP% + 1

        StkX!(SP%) = x! - r! : StkY!(SP%) = y! + r! : StkR!(SP%) = r! / 2 : StkT%(SP%) = t% - 1 : StkState%(SP%) = 0 : SP% = SP% + 1
        StkX!(SP%) = x! + r! : StkY!(SP%) = y! + r! : StkR!(SP%) = r! / 2 : StkT%(SP%) = t% - 1 : StkState%(SP%) = 0 : SP% = SP% + 1
        StkX!(SP%) = x! + r! : StkY!(SP%) = y! - r! : StkR!(SP%) = r! / 2 : StkT%(SP%) = t% - 1 : StkState%(SP%) = 0 : SP% = SP% + 1
        StkX!(SP%) = x! - r! : StkY!(SP%) = y! - r! : StkR!(SP%) = r! / 2 : StkT%(SP%) = t% - 1 : StkState%(SP%) = 0 : SP% = SP% + 1
      Else
        SX!(ShapeCnt%) = x!
        SY!(ShapeCnt%) = y!
        SR!(ShapeCnt%) = r!
        SANG%(ShapeCnt%) = Int(Rnd * 360)
        SCOL%(ShapeCnt%) = LevelColor%(t%)
        ShapeCnt% = ShapeCnt% + 1
      EndIf
    EndIf
  Loop
End Sub

BuildFractal 160, 160, 78, MAX_DEPTH%

'FRAMEBUFFER CREATE
'FRAMEBUFFER WRITE F

Dim ang%, c%, s!, co!, cx!, cy!, rr!, d1!, d2!

'Do
  CLS RGB(BLACK)

  For i% = 0 To ShapeCnt% - 1
    ang% = SANG%(i%)
    c% = SCOL%(i%)
    s! = SinT!(ang%)
    co! = CosT!(ang%)
    cx! = SX!(i%)
    cy! = SY!(i%)
    rr! = SR!(i%)

    d1! = rr! * co!
    d2! = rr! * s!

    PX%(0) = Cint(cx! - d1! + d2!)
    PY%(0) = Cint(cy! - d2! - d1!)

    PX%(1) = Cint(cx! + d1! + d2!)
    PY%(1) = Cint(cy! + d2! - d1!)

    PX%(2) = Cint(cx! + d1! - d2!)
    PY%(2) = Cint(cy! + d2! + d1!)

    PX%(3) = Cint(cx! - d1! - d2!)
    PY%(3) = Cint(cy! - d2! + d1!)

    Polygon 4, PX%(), PY%(), c%,c%

    ang% = ang% + 1
    If ang% = 360 Then ang% = 0
    SANG%(i%) = ang%
  Next i%

'  FRAMEBUFFER COPY F, N
'Loop

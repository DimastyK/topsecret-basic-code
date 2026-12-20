' Fibonacci Cross / Tile (320x320, O(1) RAM, F_12/F_15/F_18/F_21)
' UP / + / W  increase order (F_12 -> F_15 -> F_18 -> F_21).
' DOWN / - / S  decrease order
'1-4  choose F_12, F_15, F_18 Or F_21.
' Q / Esc  exit
Option EXPLICIT
Option DEFAULT NONE

Const SCREEN_W% = 320
Const SCREEN_H% = 320
Const MARGIN%   = 14

Dim FLOAT phi = (1.0 + Sqr(5.0)) / 2.0
Dim INTEGER orders%(3) = (12, 15, 18, 21)
Dim INTEGER stepsList%(3) = (144, 610, 2584, 10946)
Dim INTEGER idx% = 2  ' qr`pr q F_18 (2584)
Dim STRING kstr$
Dim INTEGER code%

DrawCross idx%
Save image"fibc.bmp"
Do
  kstr$ = Inkey$
  If kstr$ <> "" Then
    code% = Asc(kstr$)
    If code% = 128 Or kstr$ = "+" Or kstr$ = "=" Or kstr$ = "w" Or kstr$ = "W" Then
      If idx% < 3 Then
        idx% = idx% + 1
        DrawCross idx%
      EndIf
    ElseIf code% = 129 Or kstr$ = "-" Or kstr$ = "s" Or kstr$ = "S" Then
      If idx% > 0 Then
        idx% = idx% - 1
        DrawCross idx%
      EndIf

    ElseIf kstr$ >= "1" And kstr$ <= "4" Then
      idx% = Val(kstr$) - 1
      DrawCross idx%
    ElseIf code% = 27 Or kstr$ = "q" Or kstr$ = "Q" Then
      Exit Do
    EndIf
  EndIf
  Pause 20
Loop

Sub DrawCross(sel%)
  Local INTEGER stp% = stepsList%(sel%)
  Local INTEGER totalSteps% = stp% * 4
  Local INTEGER side%, k%, sym%, tmp%, stepIdx%
  Local INTEGER x%, y%, nx%, ny%, dx%, dy%
  Local INTEGER minX%, maxX%, minY%, maxY%
  Local FLOAT spanX, spanY, innerW, innerH, scale, offX, offY, t
  Local INTEGER sx1%, sy1%, sx2%, sy2%
  Local INTEGER r%, g%, b%, col%

  x% = 0 : y% = 0
  minX% = 0 : maxX% = 0 : minY% = 0 : maxY% = 0

  For side% = 0 To 3
    Select Case side%
      Case 0 : dx% =  1 : dy% =  0
      Case 1 : dx% =  0 : dy% =  1
      Case 2 : dx% = -1 : dy% =  0
      Case 3 : dx% =  0 : dy% = -1
    End Select

    For k% = 1 To stp%
      nx% = x% + dx%
      ny% = y% + dy%
      If nx% < minX% Then minX% = nx%
      If nx% > maxX% Then maxX% = nx%
      If ny% < minY% Then minY% = ny%
      If ny% > maxY% Then maxY% = ny%
      x% = nx% : y% = ny%

      sym% = Int((k% + 1) * phi) - Int(k% * phi) - 1
      If sym% = 0 Then
        tmp% = dx%
        If (k% And 1) = 0 Then
          dx% = -dy%
          dy% = tmp%
        Else
          dx% = dy%
          dy% = -tmp%
        EndIf
      EndIf
    Next k%
  Next side%

  spanX = maxX% - minX%
  spanY = maxY% - minY
  If spanX <= 0 Then spanX = 1
  If spanY <= 0 Then spanY = 1

  innerW = SCREEN_W% - 2 * MARGIN%
  innerH = SCREEN_H% - 2 * MARGIN%
  If spanX / innerW > spanY / innerH Then
    scale = innerW / spanX
  Else
    scale = innerH / spanY
  EndIf

  offX = (SCREEN_W% - spanX * scale) * 0.5 - minX% * scale
  offY = (SCREEN_H% - spanY * scale) * 0.5 - minY% * scale

  CLS RGB(BLACK)
  Text 6, 4, "F_" + Str$(orders%(sel%)) + " (" + Str$(stp%) + ")", "LT", 7, 1, RGB(150, 200, 255), RGB(BLACK)

  x% = 0 : y% = 0
  stepIdx% = 0

  For side% = 0 To 3
    Select Case side%
      Case 0 : dx% =  1 : dy% =  0
      Case 1 : dx% =  0 : dy% =  1
      Case 2 : dx% = -1 : dy% =  0
      Case 3 : dx% =  0 : dy% = -1
    End Select

    For k% = 1 To stp%
      stepIdx% = stepIdx% + 1
      nx% = x% + dx%
      ny% = y% + dy%

      sx1% = Cint(x% * scale + offX)
      sy1% = Cint(y% * scale + offY)
      sx2% = Cint(nx% * scale + offX)
      sy2% = Cint(ny% * scale + offY)

      t = stepIdx% / totalSteps%
      r% = Cint(40.0 + 180.0 * t)
      g% = Cint(140.0 + 115.0 * (1.0 - Abs(2.0 * t - 1.0)))
      b% = 255
      col% = RGB(r%, g%, b%)

      Line sx1%, sy1%, sx2%, sy2%, 1, col%

      x% = nx% : y% = ny%

      sym% = Int((k% + 1) * phi) - Int(k% * phi) - 1
      If sym% = 0 Then
        tmp% = dx%
        If (k% And 1) = 0 Then
          dx% = -dy%
          dy% = tmp%
        Else
          dx% = dy%
          dy% = -tmp%
        EndIf
      EndIf
    Next k%
  Next side%
End Sub

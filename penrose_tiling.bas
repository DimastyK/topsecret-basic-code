'Penrose tiling, BBC Microbot
OPTION EXPLICIT
OPTION DEFAULT FLOAT

DIM Depth% = 5
DIM S = 245
DIM G = 0.61803398875
DIM H = 1 - G
DIM CX = 160
DIM CY = 160


DIM PX%(2), PY%(2)

DIM I%
DIM Ang, U, V, X, Y

CLS

X = 0
Y = S

FOR I% = 1 TO 10
  Ang = RAD(I% * 36)
  IF (I% AND 1) THEN
    U = S * SIN(Ang)
    V = S * COS(Ang)
  ELSE
    X = S * SIN(Ang)
    Y = S * COS(Ang)
  ENDIF
  PROCA(0, 0, U, V, X, Y, Depth%)
NEXT I%

DO WHILE INKEY$ = "": LOOP
END

SUB PROCA(Ax, Ay, Bx, By, Cx_pt, Cy_pt, Lvl%)
  LOCAL Px, Qy
  IF Lvl% > 0 THEN
    Px = Ax * H + Bx * G
    Qy = Ay * H + By * G
    PROCA(Cx_pt, Cy_pt, Px, Qy, Bx, By, Lvl% - 1)
    PROCO(Px, Qy, Cx_pt, Cy_pt, Ax, Ay, Lvl% - 1)
  ELSE
    DrawTile(Ax, Ay, Bx, By, Cx_pt, Cy_pt, RGB(BLUE))
  ENDIF
END SUB

SUB PROCO(Ax, Ay, Bx, By, Cx_pt, Cy_pt, Lvl%)
  LOCAL Px, Qy, Rx, Sy
  IF Lvl% > 0 THEN
    Rx = Bx * H + Ax * G
    Sy = By * H + Ay * G
    Px = Bx * H + Cx_pt * G
    Qy = By * H + Cy_pt * G
    PROCO(Rx, Sy, Px, Qy, Bx, By, Lvl% - 1)
    PROCA(Px, Qy, Rx, Sy, Ax, Ay, Lvl% - 1)
    PROCO(Px, Qy, Cx_pt, Cy_pt, Ax, Ay, Lvl% - 1)
  ELSE
    DrawTile(Ax, Ay, Bx, By, Cx_pt, Cy_pt, RGB(RED))
  ENDIF
END SUB

SUB DrawTile(X1, Y1, X2, Y2, X3, Y3, Col)
  PX%(0) = CINT(CX + X1) : PY%(0) = CINT(CY - Y1)
  PX%(1) = CINT(CX + X2) : PY%(1) = CINT(CY - Y2)
  PX%(2) = CINT(CX + X3) : PY%(2) = CINT(CY - Y3)
  
  POLYGON 3, PX%(), PY%(), Col, Col
  
  LINE PX%(2), PY%(2), PX%(0), PY%(0), 1, RGB(WHITE)
  LINE PX%(0), PY%(0), PX%(1), PY%(1), 1, RGB(WHITE)
END SUB

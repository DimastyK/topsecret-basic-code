CLS RGB(BLACK)

DIM x, y AS FLOAT
DIM xx%, yy%

FOR xx% = 0 TO 319
  x = (xx% - 160) / 25.0
  FOR yy% = 0 TO 319
    y = (320 - yy%) / 25.0
    IF (2 - 0.2 * COS(6.8 * y + 0.7 * ABS(x)) * (y - 12) - 2 * ABS(x) - 0.51 * (y + ABS(y)) + 5 * (y - ABS(y - 2))) > 0 THEN
      PIXEL xx%, yy%, RGB(GREEN)
    END IF
  NEXT yy%
NEXT xx%

DO : LOOP UNTIL INKEY$ <> ""

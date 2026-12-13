'Menger Sponge
OPTION EXPLICIT
OPTION DEFAULT INTEGER

' --- Настройки ---
CONST DEPTH% = 3        ' Глубина рекурсии (2 или 3; при 3 рисует 8000 кубиков)
CONST SIZE! = 155.0     ' Размер стороны базового куба (в экранных единицах)

' Координаты центра экрана (для 320x320)
CONST CX% = 160
CONST CY% = 175

' Изометрические векторы (оси X, Y, Z на плоскости экрана)
CONST COS30! = 0.8660254
CONST SIN30! = 0.5

' Цвета трёх видимых граней для имитации освещения
DIM ColTop% = RGB(245, 200, 110)    ' Верхняя грань (самая светлая)
DIM ColLeft% = RGB(195, 130, 50)    ' Левая грань (средняя)
DIM ColRight% = RGB(130, 80, 30)    ' Правая грань (в тени)
DIM ColEdge% = RGB(50, 30, 10)      ' Контур граней (если нужен)

CLS RGB(15, 18, 25)

' Запуск построения (от дальнего угла к ближнему)
BuildMenger 0.0, 0.0, 0.0, SIZE!, DEPTH%

' Ожидание нажатия клавиши перед выходом
DO WHILE INKEY$ = "" : LOOP
END

' --- Рекурсивный обход губки Менгера ---
SUB BuildMenger(x!, y!, z!, s!, lvl%)
  LOCAL ns!, ix%, iy%, iz%
  
  IF lvl% <= 0 THEN
    DrawCube x!, y!, z!, s!
  ELSE
    ns! = s! / 3.0
    ' Строгий порядок обхода (Painter's Algorithm):
    ' iy: от 0 до 2 (снизу вверх)
    ' ix: от 0 до 2 (от дальнего левого края к ближнему правому)
    ' iz: от 0 до 2 (от дальнего правого края к ближнему левому)
    FOR iy% = 0 TO 2
      FOR ix% = 0 TO 2
        FOR iz% = 0 TO 2
          ' Пропускаем центр и центры граней
          IF (ix% = 1 AND iy% = 1) OR (ix% = 1 AND iz% = 1) OR (iy% = 1 AND iz% = 1) THEN
            ' Пропуск
          ELSE
            BuildMenger x! + ix% * ns!, y! + iy% * ns!, z! + iz% * ns!, ns!, lvl% - 1
          END IF
        NEXT iz%
      NEXT ix%
    NEXT iy%
  END IF
END SUB

' --- Отрисовка одного изометрического куба ---
SUB DrawCube(x!, y!, z!, s!)
  LOCAL px%(3), py%(3)
  LOCAL x0!, y0!, dx!, dy!, dz!
  
  ' Переводим центр куба (x, y, z) в базовую экранную точку
  ' Смещаем центр всей губки (SIZE/2) в (0,0,0) для центрирования на экране
  dx! = x! - SIZE! / 2.0
  dy! = y! - SIZE! / 2.0
  dz! = z! - SIZE! / 2.0
  
  ' Изометрическая проекция нижней ближней вершины
  x0! = CX% + (dx! - dz!) * COS30!
  y0! = CY% + (dx! + dz!) * SIN30! - dy!
  
  LOCAL w! = s! * COS30!
  LOCAL h! = s! * SIN30!
  
  ' 1. Верхняя грань (+Y)
  px%(0) = CINT(x0!)          : py%(0) = CINT(y0! - s!)
  px%(1) = CINT(x0! + w!)     : py%(1) = CINT(y0! - s! - h!)
  px%(2) = CINT(x0!)          : py%(2) = CINT(y0! - s! - 2.0 * h!)
  px%(3) = CINT(x0! - w!)     : py%(3) = CINT(y0! - s! - h!)
  POLYGON 4, px%(), py%(), ColTop%, ColTop%
  
  ' 2. Левая грань (+Z)
  px%(0) = CINT(x0!)          : py%(0) = CINT(y0!)
  px%(1) = CINT(x0! - w!)     : py%(1) = CINT(y0! - h!)
  px%(2) = CINT(x0! - w!)     : py%(2) = CINT(y0! - s! - h!)
  px%(3) = CINT(x0!)          : py%(3) = CINT(y0! - s!)
  POLYGON 4, px%(), py%(), ColLeft%, ColLeft%
  
  ' 3. Правая грань (+X)
  px%(0) = CINT(x0!)          : py%(0) = CINT(y0!)
  px%(1) = CINT(x0! + w!)     : py%(1) = CINT(y0! - h!)
  px%(2) = CINT(x0! + w!)     : py%(2) = CINT(y0! - s! - h!)
  px%(3) = CINT(x0!)          : py%(3) = CINT(y0! - s!)
  POLYGON 4, px%(), py%(), ColRight%, ColRight%
END SUB

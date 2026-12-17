'Trefoil BBC Basic, loong precalc (inverted)
OPTION EXPLICIT
OPTION BASE 0

CONST SZ% = 320
CONST RTUBE = 0.72
CONST SCALE = 39.0
CONST CAMZ = 11.0
CONST NT% = 1500
CONST NU% = 260

DIM bayer%(3, 3)
DATA  0,  8,  2, 10
DATA 12,  4, 14,  6
DATA  3, 11,  1,  9
DATA 15,  7, 13,  5

DIM r%, c%
FOR r% = 0 TO 3
  FOR c% = 0 TO 3
    READ bayer%(r%, c%)
  NEXT c%
NEXT r%

CLS RGB(BLACK)

DIM lx, ly, lz, llen
lx = -0.45 : ly = -0.55 : lz = 0.70
llen = SQR(lx * lx + ly * ly + lz * lz)
lx = lx / llen : ly = ly / llen : lz = lz / llen

DIM ax, ay, cax, sax, cay, say
ax = 0.25 : ay = -0.20
cax = COS(ax) : sax = SIN(ax)
cay = COS(ay) : say = SIN(ay)

DIM ord%(NT% - 1)
DIM ringZ(NT% - 1)
DIM k%, t
DIM cx, cy, cz, ry, rz

FOR k% = 0 TO NT% - 1
  t = 2.0 * PI * k% / NT%
  cx = SIN(t) + 2.0 * SIN(2.0 * t)
  cy = COS(t) - 2.0 * COS(2.0 * t)
  cz = -SIN(3.0 * t)

  ry = cy * cax - cz * sax
  rz = cy * sax + cz * cax
  rz = -cx * say + rz * cay

  ord%(k%) = k%
  ringZ(k%) = rz
NEXT k%

DIM stL%(64), stR%(64)
DIM sp%, lo%, hi%, i%, j%, tmp%
DIM pivot

sp% = 0
stL%(0) = 0
stR%(0) = NT% - 1

DO WHILE sp% >= 0
  lo% = stL%(sp%)
  hi% = stR%(sp%)
  sp% = sp% - 1

  IF lo% < hi% THEN
    pivot = ringZ(ord%((lo% + hi%) \ 2))
    i% = lo%
    j% = hi%

    DO
      DO WHILE ringZ(ord%(i%)) < pivot
        i% = i% + 1
      LOOP
      DO WHILE ringZ(ord%(j%)) > pivot
        j% = j% - 1
      LOOP
      IF i% <= j% THEN
        tmp% = ord%(i%)
        ord%(i%) = ord%(j%)
        ord%(j%) = tmp%
        i% = i% + 1
        j% = j% - 1
      ENDIF
    LOOP WHILE i% <= j%

    IF lo% < j% THEN
      sp% = sp% + 1
      stL%(sp%) = lo%
      stR%(sp%) = j%
    ENDIF
    IF i% < hi% THEN
      sp% = sp% + 1
      stL%(sp%) = i%
      stR%(sp%) = hi%
    ENDIF
  ENDIF
LOOP

DIM stepIdx%, it%, iu%, u
DIM tx, ty, tz, tlen
DIM bx, by, bz, blen, nx, ny, nz
DIM cu, su, snx, sny, snz
DIM px, py, pz
DIM rx, rnx, rny, rnz
DIM persp, sx%, sy%, dx%, dy%, drawX%, drawY%
DIM diff, spec, lum, thr

FOR stepIdx% = 0 TO NT% - 1
  it% = ord%(stepIdx%)
  t = 2.0 * PI * it% / NT%

  cx = SIN(t) + 2.0 * SIN(2.0 * t)
  cy = COS(t) - 2.0 * COS(2.0 * t)
  cz = -SIN(3.0 * t)

  tx = COS(t) + 4.0 * COS(2.0 * t)
  ty = -SIN(t) + 4.0 * SIN(2.0 * t)
  tz = -3.0 * COS(3.0 * t)
  tlen = SQR(tx * tx + ty * ty + tz * tz)
  tx = tx / tlen : ty = ty / tlen : tz = tz / tlen

  bx = ty : by = -tx : bz = 0.0
  blen = SQR(bx * bx + by * by)
  bx = bx / blen : by = by / blen

  nx = by * tz - bz * ty
  ny = bz * tx - bx * tz
  nz = bx * ty - by * tx

  FOR iu% = 0 TO NU% - 1
    u = 2.0 * PI * iu% / NU%
    cu = COS(u)
    su = SIN(u)

    snx = cu * nx + su * bx
    sny = cu * ny + su * by
    snz = cu * nz + su * bz

    rny = sny * cax - snz * sax
    rnz = sny * sax + snz * cax
    rnx = snx * cay + rnz * say
    rnz = -snx * say + rnz * cay

    IF rnz > -0.15 THEN
      px = cx + RTUBE * snx
      py = cy + RTUBE * sny
      pz = cz + RTUBE * snz

      ry = py * cax - pz * sax
      rz = py * sax + pz * cax
      rx = px * cay + rz * say
      rz = -px * say + rz * cay

      persp = CAMZ / (CAMZ - rz)
      sx% = CINT(SZ% * 0.5 + rx * SCALE * persp)
      sy% = CINT(SZ% * 0.5 + ry * SCALE * persp)

      diff = rnx * lx + rny * ly + rnz * lz
      IF diff < 0.0 THEN diff = 0.0
      spec = diff * diff
      spec = spec * spec * spec * 0.25
      lum = 0.06 + 0.78 * diff + spec
      IF lum > 1.0 THEN lum = 1.0

      FOR dy% = 0 TO 1
        drawY% = sy% + dy%
        IF drawY% >= 0 AND drawY% < SZ% THEN
          FOR dx% = 0 TO 1
            drawX% = sx% + dx%
            IF drawX% >= 0 AND drawX% < SZ% THEN
              thr = (bayer%(drawY% AND 3, drawX% AND 3) + 0.5) / 16.0
              IF lum < thr THEN
                PIXEL drawX%, drawY%, RGB(WHITE)
              ELSE
                PIXEL drawX%, drawY%, RGB(BLACK)
              ENDIF
            ENDIF
          NEXT dx%
        ENDIF
      NEXT dy%
    ENDIF
  NEXT iu%
NEXT stepIdx%


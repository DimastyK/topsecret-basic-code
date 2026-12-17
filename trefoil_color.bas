'Trefoil color,BBC Basic, loooong precalc
Option EXPLICIT
Option BASE 0

Const SZ% = 320
Const RTUBE = 0.72
Const SCALE = 39.0
Const CAMZ = 11.0
Const NT% = 900
Const NU% = 180
Const GAMMA = 1.45


Dim bayer%(3, 3)
Data  0,  8,  2, 10
Data 12,  4, 14,  6
Data  3, 11,  1,  9
Data 15,  7, 13,  5

Dim r%, c%
For r% = 0 To 3
  For c% = 0 To 3
    Read bayer%(r%, c%)
  Next c%
Next r%


Dim pal%(255)
Dim i%, rr%, gg%, bb%, f, f2
For i% = 0 To 255
  f = i% / 255.0
  f2 = f * f
  rr% = Cint(18.0 + 237.0 * Sqr(f))
  gg% = Cint(8.0 + 185.0 * f + 52.0 * f2)
  bb% = Cint(6.0 + 70.0 * f2 + 135.0 * f2 * f2)
  If rr% > 255 Then rr% = 255
  If gg% > 255 Then gg% = 255
  If bb% > 255 Then bb% = 255
  pal%(i%) = RGB(rr%, gg%, bb%)
Next i%

CLS RGB(10, 10, 14)


Dim lx, ly, lz, llen
lx = -0.45 : ly = -0.55 : lz = 0.70
llen = Sqr(lx * lx + ly * ly + lz * lz)
lx = lx / llen : ly = ly / llen : lz = lz / llen


Dim ax, ay, cax, sax, cay, say
ax = 0.25 : ay = -0.20
cax = Cos(ax) : sax = Sin(ax)
cay = Cos(ay) : say = Sin(ay)


Dim cosu(NU% - 1), sinu(NU% - 1)
Dim iu%, u
For iu% = 0 To NU% - 1
  u = 2.0 * Pi * iu% / NU%
  cosu(iu%) = Cos(u)
  sinu(iu%) = Sin(u)
Next iu%


Dim ord%(NT% - 1)
Dim zkey%(NT% - 1)
Dim it%, t, cx, cy, cz, ry, rz

For it% = 0 To NT% - 1
  t = 2.0 * Pi * it% / NT%
  cx = Sin(t) + 2.0 * Sin(2.0 * t)
  cy = Cos(t) - 2.0 * Cos(2.0 * t)
  cz = -Sin(3.0 * t)

  ry = cy * cax - cz * sax
  rz = cy * sax + cz * cax
  rz = -cx * say + rz * cay

  ord%(it%) = it%
  zkey%(it%) = Cint(rz * 10000.0)
Next it%


Dim k%, tmpOrd%, tmpZ%, j%
For k% = 1 To NT% - 1
  tmpOrd% = ord%(k%)
  tmpZ% = zkey%(k%)
  j% = k% - 1
  Do While j% >= 0
    If zkey%(j%) <= tmpZ% Then Exit Do
    ord%(j% + 1) = ord%(j%)
    zkey%(j% + 1) = zkey%(j%)
    j% = j% - 1
  Loop
  ord%(j% + 1) = tmpOrd%
  zkey%(j% + 1) = tmpZ%
Next k%

Dim tx, ty, tz, tlen
Dim bx, by, bz, blen, nx, ny, nz
Dim cu, su, snx, sny, snz
Dim px, py, pz, rx
Dim rnx, rny, rnz
Dim persp, sx%, sy%
Dim diff, spec, lum, dither, idx%

For k% = 0 To NT% - 1
  it% = ord%(k%)
  t = 2.0 * Pi * it% / NT%


  cx = Sin(t) + 2.0 * Sin(2.0 * t)
  cy = Cos(t) - 2.0 * Cos(2.0 * t)
  cz = -Sin(3.0 * t)

  tx = Cos(t) + 4.0 * Cos(2.0 * t)
  ty = -Sin(t) + 4.0 * Sin(2.0 * t)
  tz = -3.0 * Cos(3.0 * t)
  tlen = Sqr(tx * tx + ty * ty + tz * tz)
  tx = tx / tlen : ty = ty / tlen : tz = tz / tlen

  bx = ty : by = -tx : bz = 0.0
  blen = Sqr(bx * bx + by * by)
  bx = bx / blen : by = by / blen

  nx = by * tz - bz * ty
  ny = bz * tx - bx * tz
  nz = bx * ty - by * tx

  For iu% = 0 To NU% - 1
    cu = cosu(iu%)
    su = sinu(iu%)

    snx = cu * nx + su * bx
    sny = cu * ny + su * by
    snz = cu * nz + su * bz

    rny = sny * cax - snz * sax
    rnz = sny * sax + snz * cax
    rnx = snx * cay + rnz * say
    rnz = -snx * say + rnz * cay

    If rnz > 0.0 Then
      px = cx + RTUBE * snx
      py = cy + RTUBE * sny
      pz = cz + RTUBE * snz

      ry = py * cax - pz * sax
      rz = py * sax + pz * cax
      rx = px * cay + rz * say
      rz = -px * say + rz * cay

      persp = CAMZ / (CAMZ - rz)
      sx% = Cint(SZ% * 0.5 + rx * SCALE * persp)
      sy% = Cint(SZ% * 0.5 + ry * SCALE * persp)

      If sx% >= 0 And sx% < SZ% And sy% >= 0 And sy% < SZ% Then
        diff = rnx * lx + rny * ly + rnz * lz
        If diff < 0.0 Then diff = 0.0
        spec = diff * diff
        spec = spec * spec * spec * 0.25
        lum = 0.06 + 0.78 * diff + spec
        If lum > 1.0 Then lum = 1.0
        lum = lum ^ GAMMA

        dither = (bayer%(sy% And 3, sx% And 3) + 0.5) / 16.0 - 0.5
        idx% = Int(lum * 255.0 + dither)
        If idx% < 0 Then idx% = 0
        If idx% > 255 Then idx% = 255

        Pixel sx%, sy%, pal%(idx%)
      EndIf
    EndIf
  Next iu%
Next k%

'Do While Inkey$ = ""
'Loop

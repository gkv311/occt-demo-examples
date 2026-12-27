pload MODELING VISUALIZATION
vinit View1

# duplicate cad.tcl

# make base
box b0 0  0 0 12 7 6
explode b0 e
blend b01 b0 1 b0_8
blend b02 b01 1 b0_6

# make cut at bottom
box b1 3 -1 0 2 9 1.5
bcut b2 b02 b1
explode b2 e
blend b3 b2 1 b2_27
blend b4 b3 1 b2_30

# make central cut
box h1 3 -1 2.5 2 9 0.5
box h2 3 -1 3 2 9 2
plane p 4 -1 3 0 1 0
pcylinder c p 1 9
bcommon h3 h2 c
bcut b5 b4 h1
bcut b6 b5 h3

# make side cut
box b7 9 -1 1 2 9 4
explode b7 e
blend b71 b7 1 b7_6
blend b72 b71 1 b7_8
bcut b8 b6 b72

# make box for inner cylindrical cut
box bc1 -1 0 2 9 1 4
box bc2 2 -1 2 4 3 3
bcut bc3 bc1 bc2
explode bc3 e
blend bc4 bc3 1 bc3_20
blend bc5 bc4 1 bc3_23
blend bc6 bc5 1.99 bc3_21
blend bc7 bc6 1.99 bc3_22

# make inner cylindrical cut
explode bc7 f
revol r bc7_1 -1 0 6 1 0 0 100
bcut b9 b8 r

# make outer cylindrical cut
plane p2 -1 0 6 1 0 0
pcylinder c2 p2 6 15
bcommon res b9 c2

proc test_isohatch {thePattern} {
  upvar res res
  if { "$thePattern" == "LINES" } {
    visohatch res -isoOnTriangulation 1 -pattern 45 -offset 0.1 -0.1
  } elseif { "$thePattern" == "HEXAGONS" } {
    visohatch res -isoOnTriangulation 1 -scale 0.005 \
      -pattern 0   -basePoint 33.2 0.0 -offset   0.0  -65.991 -dashes 38.1 -76.2 \
      -pattern 120 -basePoint 33.2 0.0 -offset -57.15 -32.996 -dashes 38.1 -76.2 \
      -pattern 60  -basePoint 71.3 0.0 -offset -57.15  32.996 -dashes 38.1 -76.2
  } elseif { "$thePattern" == "STONES" } {
    visohatch res -isoOnTriangulation 1 -scale 0.005 \
      -pattern 228.01278750418334  -basePoint 37001.196 7028.525 -offset -2438.4 -2743.2 -dashes 41.007 -4059.658 \
      -pattern 184.9697407281103   -basePoint 36973.764 6998.045 -offset  3657.6   304.8 -dashes 70.369 -6966.486 \
      -pattern 132.51044707800085  -basePoint 36903.66  6991.949 -offset  3048.0 -3352.8 -dashes 49.618 -4912.167 \
      -pattern 267.2736890060937   -basePoint 36784.788 6915.749 -offset   304.8  6096.0 -dashes 64.081 -6343.972 \
      -pattern 292.83365417791754  -basePoint 36781.74  6851.741 -offset -1524.0  3657.6 -dashes 62.836 -6220.777 \
      -pattern 357.2736890060937   -basePoint 36806.124 6793.829 -offset -6096.0   304.8 -dashes 64.081 -6343.972 \
      -pattern 37.69424046668917   -basePoint 36870.132 6790.781 -offset -3962.4 -3048.0 -dashes 84.743 -8389.574 \
      -pattern 72.25532837494306   -basePoint 36937.188 6842.597 -offset  2133.6  6705.6 -dashes 80.006 -7920.631 \
      -pattern 121.42956561483851  -basePoint 36961.572 6918.797 -offset -2438.4  3962.4 -dashes 64.298 -6365.465 \
      -pattern 175.2363583092738   -basePoint 36928.044 6973.661 -offset  3352.8  -304.8 -dashes 73.406 -3596.872 \
      -pattern 222.3974377975002   -basePoint 36854.892 6979.757 -offset -3657.6 -3352.8 -dashes 94.929 -9398.013 \
      -pattern 138.81407483429035  -basePoint 37086.54  6912.701 -offset -2133.6  1828.8 -dashes 32.401 -3207.668 \
      -pattern 171.46923439005187  -basePoint 37062.156 6934.037 -offset  3962.4  -609.6 -dashes 61.642 -6102.557 \
      -pattern 225.0               -basePoint 37001.196 6943.181 -offset     0.0  -304.8 -dashes 43.105 -387.947 \
      -pattern 203.19859051364818  -basePoint 36979.86  6979.757 -offset  1524.0   609.6 -dashes 23.213 -2298.075 \
      -pattern 291.8014094863518   -basePoint 36958.524 6970.613 -offset  -304.8   914.4 -dashes 32.828 -1608.57 \
      -pattern 30.96375653207352   -basePoint 36970.716 6940.133 -offset   914.4   609.6 -dashes 53.318 -1723.956 \
      -pattern 161.565051177078    -basePoint 37016.436 6967.565 -offset   609.6  -304.8 -dashes 38.554 -925.308 \
      -pattern 16.389540334034784  -basePoint 36781.74  6970.613 -offset  3048.0   914.4 -dashes 54.011 -5347.059 \
      -pattern 70.3461759419467    -basePoint 36833.556 6985.853 -offset -1219.2 -3352.8 -dashes 45.312 -4485.866 \
      -pattern 293.1985905136482   -basePoint 37016.436 7028.525 -offset  -609.6  1524.0 -dashes 46.426 -2274.862 \
      -pattern 343.6104596659652   -basePoint 37034.724 6985.853 -offset -3048.0   914.4 -dashes 54.011 -5347.059 \
      -pattern 339.44395478041656  -basePoint 36781.74  6781.637 -offset -1524.0   609.6 -dashes 52.084 -2552.128 \
      -pattern 294.77514056883194  -basePoint 36830.508 6763.349 -offset -1524.0  3352.8 -dashes 43.641 -4320.431 \
      -pattern 66.80140948635182   -basePoint 37019.484 6723.725 -offset   609.6  1524.0 -dashes 46.426 -2274.862 \
      -pattern 17.35402463626132   -basePoint 37037.772 6766.397 -offset -3962.4 -1219.2 -dashes 51.094 -5058.285 \
      -pattern 69.44395478041653   -basePoint 36870.132 6723.725 -offset  -609.6 -1524.0 -dashes 26.042 -2578.17 \
      -pattern 101.30993247402021  -basePoint 37001.196 6723.725 -offset  -304.8  1219.2 -dashes 15.542 -1538.639 \
      -pattern 165.96375653207352  -basePoint 36998.148 6738.965 -offset   914.4  -304.8 -dashes 62.836 -1193.887 \
      -pattern 186.00900595749454  -basePoint 36937.188 6754.205 -offset  3048.0   304.8 -dashes 58.232 -5764.964 \
      -pattern 303.69006752597977  -basePoint 36970.716 6912.701 -offset  -304.8   609.6 -dashes 43.959 -1055.013 \
      -pattern 353.15722658736905  -basePoint 36995.1   6876.125 -offset  5181.6  -609.6 -dashes 76.747 -7597.921 \
      -pattern 60.94539590092286   -basePoint 37071.3   6866.981 -offset -1219.2 -2133.6 -dashes 31.381 -3106.727 \
      -pattern 90.0                -basePoint 37086.54  6894.413 -offset  -304.8   304.8 -dashes 18.288 -286.512 \
      -pattern 120.25643716352927  -basePoint 36931.092 6763.349 -offset  1219.2 -2133.6 -dashes 42.344 -4192.073 \
      -pattern 48.01278750418334   -basePoint 36909.756 6799.925 -offset  2438.4  2743.2 -dashes 82.013 -4018.651 \
      -pattern 0.0                 -basePoint 36964.62  6860.885 -offset   304.8   304.8 -dashes 79.248 -225.552 \
      -pattern 325.304846468766    -basePoint 37043.868 6860.885 -offset  3048.0 -2133.6 -dashes 48.193 -4771.118 \
      -pattern 254.05460409907715  -basePoint 37083.492 6833.453 -offset  -304.8 -1219.2 -dashes 44.379 -2174.598 \
      -pattern 207.64597536373867  -basePoint 37071.3   6790.781 -offset -5791.2 -3048.0 -dashes 72.257 -7153.496 \
      -pattern 175.42607874009914  -basePoint 37007.292 6757.253 -offset -3962.4   304.8 -dashes 76.444 -7567.902
  }
}

# show result
vtop
vdisplay res -dispMode 1
vaspects res -material CHARCOAL
test_isohatch LINES
vfit

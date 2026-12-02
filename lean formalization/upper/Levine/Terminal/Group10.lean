import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-140-2120-4384-8720-19635-30532-2235`. -/
private def model120 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (0,3), (1,5), (0,5), (0,1), (5,6), (0,2), (1,2), (0,4), (1,4), (0,6), (1,6)]
  normal := ![0, 0, 3, 0, 3, 0, 0, 0, 0, 3, 0, 3, 0, 2, 0]
  weight := ![6, 8, 8, 8, 8, 12, 6, 8, 14, 6, 6, 6, 6, 8, 2]
  coeff := ![
    scores 56 0 0 0 0 0 0 8 0 (-56) 0 0 0 0 (-8) 0,
    scores 28 12 (-28) (-12) (-28) (-12) (-28) 4 16 56 (-8) 0 (-8) 0 8 0,
    scores (-20) (-8) 20 8 (-20) (-8) 20 8 4 (-8) (-4) 8 4 (-8) (-4) 8,
    scores (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16),
    scores (-20) (-8) (-20) (-8) 20 8 20 8 4 (-8) 4 (-8) (-4) 8 (-4) 8,
    scores (-4) (-20) 32 (-8) 32 (-8) (-4) (-20) (-32) 8 4 20 4 20 (-32) 8,
    scores (-24) 8 (-4) 20 (-4) 20 (-24) 8 24 (-8) 4 (-20) 4 (-20) 24 (-8)]

def entry120 : Verified where
  hats := 7
  orientation := 0
  stars := [10965, 21675, 1538, 20, 6152, 352, 24832]
  model := model120
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-140-2120-4384-8720-17527-32640-8`. -/
private def model121 : Model 7 where
  edge := ![(0,1), (0,2), (1,3), (0,4), (1,3), (1,5), (0,5), (0,1), (5,6), (1,2), (0,2), (1,4), (0,4), (0,6), (1,6)]
  normal := ![0, 0, 3, 0, 3, 0, 0, 0, 0, 3, 0, 3, 0, 2, 0]
  weight := ![6, 8, 8, 8, 8, 12, 6, 8, 14, 6, 6, 6, 6, 8, 2]
  coeff := ![
    scores 56 8 0 0 0 0 0 0 0 0 0 0 0 0 (-8) (-56),
    scores 28 4 (-28) (-12) (-28) (-12) (-28) 12 16 0 (-8) 0 (-8) 0 8 56,
    scores (-20) (-8) 20 8 (-20) (-8) 20 8 4 (-8) (-4) 8 4 (-8) (-4) 8,
    scores (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16),
    scores (-20) (-8) (-20) (-8) 20 8 20 8 4 (-8) 4 (-8) (-4) 8 (-4) 8,
    scores (-4) (-20) 32 (-8) 32 (-8) (-4) (-20) (-32) 8 4 20 4 20 (-32) 8,
    scores (-24) 8 (-4) 20 (-4) 20 (-24) 8 24 (-8) 4 (-20) 4 (-20) 24 (-8)]

def entry121 : Verified where
  hats := 7
  orientation := 0
  stars := [13515, 19125, 1538, 20, 6152, 352, 24832]
  model := model121
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-414-1638-10280-21840-31361-0`. -/
private def model122 : Model 6 where
  edge := ![(2,3), (4,3), (1,0), (4,5), (3,5), (3,5), (2,5), (1,5), (1,2), (1,4), (2,5), (1,4), (2,3), (1,3), (1,2)]
  normal := ![1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0]
  weight := ![2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 0, 2]
  coeff := ![
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores 14 (-2) (-2) 6 6 (-2) (-2) (-2) (-6) (-6) (-6) 2 2 (-6) (-6) 10,
    scores 6 (-6) 2 (-2) (-2) 2 (-6) 6 2 (-2) (-2) 2 2 (-2) 14 (-14),
    scores (-4) 4 (-4) 4 (-4) (-4) 4 4 4 (-4) 4 (-4) (-12) 4 (-4) 12,
    scores 0 0 0 0 0 0 0 0 8 8 0 0 0 0 (-8) (-8),
    scores (-12) 0 0 (-4) 4 0 0 (-4) (-4) 0 0 4 12 0 0 4]

def entry122 : Verified where
  hats := 6
  orientation := 384
  stars := [4, 27524, 21825, 12339, 2570, 1272]
  model := model122
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-486-7701-13440-19200-24696-389`. -/
private def model123 : Model 7 where
  edge := ![(3,2), (2,4), (0,1), (5,4), (5,2), (2,5), (3,5), (1,5), (1,3), (4,1), (5,6), (4,1), (2,6), (1,2), (1,3)]
  normal := ![1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0]
  weight := ![2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 0, 2]
  coeff := ![
    scores 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores (-2) (-2) 6 (-2) (-2) 6 14 (-2) (-6) 10 2 (-6) (-6) 2 (-6) (-6),
    scores 4 4 (-4) (-4) (-4) 4 (-4) 4 (-4) 12 (-12) 4 4 (-4) 4 (-4),
    scores 0 0 0 0 0 0 0 0 8 (-8) 0 0 0 0 8 (-8),
    scores 0 0 0 0 0 0 0 0 (-8) (-8) 0 0 0 0 8 8,
    scores 0 (-4) 4 0 0 (-4) (-12) 0 0 4 12 0 0 4 (-4) 0,
    scores (-6) 6 (-2) 2 2 (-2) 6 (-6) 6 (-6) 2 (-2) (-2) 2 (-6) 6]

def entry123 : Verified where
  hats := 7
  orientation := 611
  stars := [4, 27524, 12339, 16705, 2570, 1272, 5120]
  model := model123
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-422-7765-13440-19200-24696-389`. -/
private def model124 : Model 7 where
  edge := ![(3,2), (2,4), (0,1), (5,4), (5,1), (2,5), (3,5), (1,5), (1,3), (4,1), (5,6), (4,1), (2,6), (1,2), (1,3)]
  normal := ![1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 2, 0, 1, 0, 0]
  weight := ![4, 4, 4, 2, 4, 4, 2, 4, 2, 2, 4, 4, 4, 0, 4]
  coeff := ![
    scores 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores (-4) 0 0 4 4 8 24 (-4) (-12) 16 0 (-4) (-4) (-8) (-8) (-12),
    scores 8 8 (-8) (-8) (-8) 8 (-8) 8 0 16 (-16) 0 0 0 0 0,
    scores 0 0 4 (-4) 4 (-4) 0 0 12 (-12) 0 0 0 0 12 (-12),
    scores 0 0 4 4 (-4) (-4) 0 0 (-12) (-12) 0 0 0 0 12 12,
    scores 0 (-12) 4 0 0 (-4) (-20) 0 0 4 20 0 0 12 (-4) 0,
    scores (-8) 8 0 0 0 0 8 (-8) 8 (-8) 0 0 0 0 (-8) 8]

def entry124 : Verified where
  hats := 7
  orientation := 611
  stars := [4, 27540, 12323, 16705, 2570, 1272, 5120]
  model := model124
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-405-1638-13440-19200-30840-7`. -/
private def model125 : Model 7 where
  edge := ![(3,2), (2,4), (0,1), (5,4), (5,2), (2,5), (3,5), (1,5), (2,3), (4,2), (5,6), (4,1), (2,6), (1,2), (1,3)]
  normal := ![1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 2, 0, 1, 0, 0]
  weight := ![4, 4, 4, 2, 4, 4, 2, 4, 2, 2, 4, 4, 4, 0, 4]
  coeff := ![
    scores 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores 0 0 0 0 0 16 16 0 (-8) 8 8 (-8) (-8) (-8) (-8) (-8),
    scores 4 8 (-8) (-4) (-4) 0 0 4 (-4) 24 (-24) 4 4 0 0 (-4),
    scores 0 0 4 (-4) 4 (-4) 0 0 12 (-12) 0 0 0 0 12 (-12),
    scores 0 0 4 4 (-4) (-4) 0 0 (-12) (-12) 0 0 0 0 12 12,
    scores 0 (-12) 4 0 0 (-4) (-20) 0 0 4 20 0 0 12 (-4) 0,
    scores (-8) 8 0 0 0 0 8 (-8) 8 (-8) 0 0 0 0 (-8) 8]

def entry125 : Verified where
  hats := 7
  orientation := 611
  stars := [4, 26756, 13107, 16705, 2570, 1272, 5120]
  model := model125
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-469-1638-13440-19200-30776-56`. -/
private def model126 : Model 7 where
  edge := ![(3,2), (2,4), (0,1), (5,4), (5,1), (2,5), (3,5), (1,5), (2,3), (4,2), (5,6), (4,1), (2,6), (1,2), (1,3)]
  normal := ![11, 0, 0, 0, 0, 11, 0, 2, 0, 13, 14, 0, 13, 0, 0]
  weight := ![38, 38, 48, 24, 36, 40, 24, 42, 26, 26, 38, 40, 50, 2, 40]
  coeff := ![
    scores 48 (-48) (-48) 48 48 (-48) (-48) 48 48 (-48) (-48) 48 48 (-48) (-48) 48,
    scores (-40) 48 (-28) 28 28 132 208 (-40) (-128) 120 52 (-52) (-52) (-108) (-40) (-128),
    scores 88 12 (-12) (-88) (-88) 36 (-36) 88 (-8) 220 (-220) 8 8 36 (-36) (-8),
    scores (-4) 4 28 (-28) 28 (-28) (-4) 4 128 (-128) 0 0 0 0 128 (-128),
    scores 4 4 28 28 (-28) (-28) (-4) (-4) (-128) (-128) 0 0 0 0 128 128,
    scores (-8) (-108) 44 0 0 (-52) (-204) (-8) 0 52 204 8 8 108 (-44) 0,
    scores (-88) 88 (-12) 12 12 (-12) 88 (-88) 88 (-88) 12 (-12) (-12) 12 (-88) 88]

def entry126 : Verified where
  hats := 7
  orientation := 611
  stars := [4, 26772, 13091, 16705, 2570, 1272, 5120]
  model := model126
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-390-1589-6248-13440-19200-24656-421`. -/
private def model127 : Model 7 where
  edge := ![(2,3), (1,4), (5,2), (4,0), (2,6), (0,1), (3,5), (3,0), (5,1), (0,6), (4,5), (6,1), (2,4), (1,3), (1,2)]
  normal := ![1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0]
  weight := ![4, 4, 4, 4, 8, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 0 0 (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16,
    scores 0 0 (-16) 0 0 16 0 0 0 0 16 0 16 0 (-16) (-16),
    scores 8 (-8) 24 (-24) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 8 (-8),
    scores 0 0 0 16 0 16 0 0 0 0 (-16) 0 (-16) 0 0 0,
    scores 0 0 0 16 0 (-16) 0 0 0 0 16 0 (-16) 0 0 0,
    scores 0 0 8 (-8) 8 (-8) 0 0 0 0 (-8) 8 8 (-8) (-16) 16,
    scores (-8) 8 0 16 0 (-16) 8 (-8) (-8) 8 (-16) 0 16 0 8 (-8)]

def entry127 : Verified where
  hats := 7
  orientation := 205
  stars := [680, 26914, 20501, 8385, 5130, 1348, 2576]
  model := model127
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-2-48-2313-4316-9252-13056-16962-19584-520`. -/
private def model128 : Model 9 where
  edge := ![(2,3), (1,4), (5,2), (4,0), (7,6), (0,1), (3,7), (3,0), (7,1), (0,8), (4,7), (8,1), (2,4), (1,3), (1,2)]
  normal := ![2, 1, 1, 3, 3, 16, 2, 2, 16, 3, 3, 1, 1, 2, 0]
  weight := ![28, 28, 44, 28, 44, 16, 28, 28, 16, 40, 28, 48, 28, 28, 16]
  coeff := ![
    scores 0 0 (-112) (-112) 24 24 (-24) (-24) (-24) (-24) 24 24 0 0 112 112,
    scores (-8) (-8) (-120) (-56) 32 96 32 32 32 32 96 32 56 (-8) (-120) (-120),
    scores (-4) 4 116 (-116) (-28) 28 28 (-28) (-28) 28 28 (-28) (-4) 4 116 (-116),
    scores 0 0 0 112 0 112 0 0 0 0 (-112) 0 (-112) 0 0 0,
    scores 0 0 0 112 0 (-112) 0 0 0 0 112 0 (-112) 0 0 0,
    scores 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44,
    scores (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44),
    scores 4 (-4) 116 (-116) (-28) 28 (-28) 28 28 (-28) 28 (-28) (-4) 4 (-116) 116,
    scores 8 8 88 88 (-88) (-88) (-8) (-8) (-8) (-8) (-88) (-88) 88 88 8 8]

def entry128 : Verified where
  hats := 9
  orientation := 237
  stars := [680, 26914, 20485, 8385, 5130, 4, 16, 1360, 2560]
  model := model128
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-784-6573-13504-18448-26214-265`. -/
private def model129 : Model 7 where
  edge := ![(1,2), (0,3), (0,2), (1,4), (1,5), (0,1), (0,2), (3,4), (1,2), (0,4), (0,6), (1,3), (1,6), (0,1), (0,2)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 17, 14, 17, 0, 7, 8, 5, 0]
  weight := ![22, 22, 44, 20, 26, 32, 38, 68, 46, 46, 24, 48, 42, 36, 30]
  coeff := ![
    scores 272 0 (-272) 0 0 0 0 0 0 (-56) 0 56 (-8) (-32) 8 32,
    scores 136 (-136) 272 0 0 0 (-136) (-136) (-64) 16 (-72) 8 16 32 24 40,
    scores (-180) 180 44 (-44) (-44) 44 (-92) 92 (-28) 28 76 (-76) (-12) 12 60 (-60),
    scores (-2) (-2) 42 42 94 94 138 138 (-42) (-42) 2 2 (-138) (-138) (-94) (-94),
    scores (-134) (-134) (-42) (-42) (-94) (-94) (-2) (-2) 94 94 2 2 134 134 42 42,
    scores (-26) 26 (-26) 26 26 (-26) 26 (-26) (-26) 26 (-26) 26 26 (-26) 26 (-26),
    scores (-66) 66 (-18) 18 18 (-18) 66 (-66) 66 (-66) 18 (-18) (-18) 18 (-66) 66]

def entry129 : Verified where
  hats := 7
  orientation := 0
  stars := [26214, 14649, 16709, 2178, 648, 16, 5120]
  model := model129
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-2-48-2240-7710-13056-17472-25005-2066`. -/
private def model130 : Model 8 where
  edge := ![(1,2), (0,3), (0,4), (1,5), (1,6), (0,1), (0,2), (3,5), (1,2), (0,5), (0,7), (1,3), (1,7), (0,1), (0,2)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 5, 3, 3, 3, 2, 2, 0, 0]
  weight := ![8, 6, 8, 4, 8, 10, 8, 18, 10, 12, 10, 14, 10, 8, 10]
  coeff := ![
    scores 72 0 (-72) 0 0 0 0 0 (-8) 0 8 0 (-8) (-8) 8 8,
    scores 36 (-36) 72 0 0 0 (-36) (-36) (-16) (-8) (-12) (-4) 12 12 8 8,
    scores (-36) 36 0 0 0 0 (-36) 36 4 (-4) 0 0 0 0 4 (-4),
    scores (-2) (-2) 10 10 26 26 38 38 (-10) (-10) 2 2 (-38) (-38) (-26) (-26),
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores (-34) (-34) (-10) (-10) (-26) (-26) (-2) (-2) 26 26 2 2 34 34 10 10,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores (-20) 20 0 0 0 0 20 (-20) 20 (-20) 0 0 0 0 (-20) 20]

def entry130 : Verified where
  hats := 8
  orientation := 0
  stars := [26214, 14649, 16705, 2178, 4, 648, 16, 5120]
  model := model130
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-784-11565-13440-18512-21222-265`. -/
private def model131 : Model 7 where
  edge := ![(1,2), (0,3), (0,4), (1,5), (1,3), (0,1), (0,2), (3,5), (1,2), (0,5), (0,6), (1,3), (1,6), (0,1), (0,2)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 10, 16, 13, 37, 25, 1, 18, 0]
  weight := ![54, 68, 48, 44, 96, 76, 54, 120, 66, 52, 72, 76, 24, 44, 66]
  coeff := ![
    scores 480 0 (-480) 0 0 0 0 0 12 84 (-12) (-84) (-28) (-4) 28 4,
    scores 240 (-240) 480 0 0 0 (-240) (-240) (-4) (-124) 60 (-60) (-20) 148 (-84) 84,
    scores (-240) 240 0 0 0 0 (-240) 240 24 (-24) 0 0 0 0 24 (-24),
    scores (-120) 72 16 208 224 32 360 168 (-208) (-16) (-72) 120 (-168) (-360) (-32) (-224),
    scores (-48) 48 48 (-48) (-48) 48 48 (-48) (-48) 48 48 (-48) (-48) 48 48 (-48),
    scores (-216) (-216) (-112) (-112) (-128) (-128) (-24) (-24) 128 128 24 24 216 216 112 112,
    scores (-96) 96 48 (-48) (-48) 48 96 (-96) 96 (-96) (-48) 48 48 (-48) (-96) 96]

def entry131 : Verified where
  hats := 7
  orientation := 0
  stars := [26214, 14649, 16705, 2194, 4, 648, 5120]
  model := model131
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

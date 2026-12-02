import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-1-414-1638-30840-32640-0`. -/
private def model0 : Model 6 where
  edge := ![(3,2), (3,2), (0,1), (4,5), (4,2), (4,2), (4,5), (2,5), (3,5), (3,5), (2,5), (2,4), (3,4), (3,4), (2,4)]
  normal := ![0, 1, 0, 0, 4, 1, 0, 0, 1, 0, 0, 0, 1, 4, 0]
  weight := ![6, 6, 12, 10, 6, 6, 2, 6, 8, 4, 6, 6, 2, 10, 6]
  coeff := ![
    scores 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12,
    scores (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12),
    scores 0 0 0 48 0 0 0 0 (-48) 0 0 0 0 0 0 0,
    scores 36 4 (-4) (-36) 12 (-12) 12 (-12) (-12) (-4) 4 12 12 12 (-12) (-12),
    scores 0 0 16 0 0 0 (-16) 0 48 16 0 0 (-48) (-16) 0 0,
    scores (-36) (-4) (-12) (-12) (-12) 12 4 12 12 (-12) (-4) (-12) 36 4 12 12]

def entry0 : Verified where
  hats := 6
  orientation := 816
  stars := [4, 4, 19635, 13059, 30840, 1992]
  model := model0
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-2035-7684-24964-30840-3`. -/
private def model1 : Model 5 where
  edge := ![(0,1), (0,1), (1,2), (3,4), (0,1), (0,2), (1,2), (1,4), (0,4), (0,4), (1,4), (1,3), (0,3), (0,3), (1,3)]
  normal := ![1, 2, 0, 0, 0, 3, 0, 0, 1, 2, 0, 0, 0, 3, 0]
  weight := ![2, 10, 12, 6, 8, 4, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 48 4 (-4) (-48) 0 12 (-12) 0 0 4 (-4) 0 0 12 (-12) 0,
    scores 22 (-18) (-18) 62 2 (-22) 10 10 (-26) (-18) (-18) 14 2 (-22) 10 10,
    scores (-22) 14 22 (-14) (-2) 10 2 (-10) (-22) 14 22 (-14) (-2) 10 2 (-10),
    scores (-18) 6 6 6 18 (-6) (-6) (-6) 30 6 6 6 (-30) (-6) (-6) (-6),
    scores (-30) (-6) (-6) (-6) (-18) 6 6 6 18 (-6) (-6) (-6) 30 6 6 6]

def entry1 : Verified where
  hats := 5
  orientation := 0
  stars := [13107, 19671, 100, 30728, 1928]
  model := model1
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-7808-8995-17733-30840-0`. -/
private def model2 : Model 5 where
  edge := ![(1,2), (4,3), (1,2), (4,3), (0,2), (1,0), (0,2), (2,4), (0,4), (2,3), (0,3), (2,3), (1,3), (2,4), (1,4)]
  normal := ![0, 0, 0, 1, 0, 0, 0, 0, 0, 2, 0, 0, 2, 0, 1]
  weight := ![3, 3, 4, 4, 1, 5, 4, 5, 2, 2, 1, 3, 6, 2, 3]
  coeff := ![
    scores 3 (-13) 3 7 3 7 (-1) (-9) (-3) (-7) 1 9 (-3) 13 (-3) (-7),
    scores 21 (-11) (-3) (-7) (-7) (-3) 1 9 3 7 (-9) (-1) 11 (-21) 7 3,
    scores 0 24 8 0 0 4 0 4 (-24) 0 0 (-8) (-4) 0 (-4) 0,
    scores (-19) (-5) (-7) 3 7 (-3) 19 5 5 (-9) 5 (-5) (-5) 5 (-5) 9,
    scores (-5) 5 (-1) (-3) (-3) (-5) (-19) (-9) 19 9 3 5 1 3 5 (-5)]

def entry2 : Verified where
  hats := 5
  orientation := 336
  stars := [1392, 20517, 10965, 7690, 24970]
  model := model2
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-981-11558-22144-30840-902`. -/
private def model3 : Model 5 where
  edge := ![(0,1), (2,3), (2,1), (3,2), (1,2), (1,4), (1,3), (2,0), (2,4), (3,0), (3,4), (0,3), (1,3), (0,2), (1,2)]
  normal := ![0, 7, 0, 0, 3, 0, 0, 0, 0, 0, 9, 7, 4, 0, 0]
  weight := ![16, 16, 14, 14, 16, 30, 14, 20, 10, 18, 26, 12, 4, 10, 20]
  coeff := ![
    scores 0 (-32) 16 (-16) (-44) (-76) 12 (-20) 32 0 16 (-16) 76 44 20 (-12),
    scores 54 6 (-46) (-14) (-114) 54 42 18 6 54 (-14) (-46) (-66) 6 10 50,
    scores 0 24 0 0 120 0 0 16 0 (-16) (-120) 0 0 0 0 (-24),
    scores 12 (-4) (-16) 16 44 (-44) (-40) 32 (-44) 28 104 16 (-76) (-44) 16 0,
    scores (-66) 6 46 14 (-6) 66 (-14) (-46) 6 (-66) 14 46 66 (-6) (-46) (-14)]

def entry3 : Verified where
  hats := 5
  orientation := 202
  stars := [10881, 20597, 24990, 7754, 1312]
  model := model3
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-1-414-9830-22648-32640-6`. -/
private def model4 : Model 6 where
  edge := ![(3,2), (3,2), (0,1), (4,5), (4,2), (3,2), (4,5), (2,5), (3,5), (3,5), (2,5), (2,4), (3,4), (3,4), (2,4)]
  normal := ![0, 0, 0, 0, 3, 1, 0, 0, 2, 0, 0, 0, 1, 3, 0]
  weight := ![6, 4, 10, 8, 6, 4, 2, 6, 6, 4, 4, 6, 2, 8, 4]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10),
    scores 0 8 0 40 0 0 0 0 (-40) 0 (-8) 0 0 0 0 0,
    scores 34 6 (-6) (-34) 6 (-14) 14 (-6) (-6) (-2) 2 6 6 2 (-2) (-6),
    scores (-4) (-8) 16 4 4 8 (-16) (-4) 36 8 8 4 (-36) (-8) (-8) (-4),
    scores (-30) (-6) (-10) (-10) (-10) 6 2 10 10 (-6) (-2) (-10) 30 6 10 10]

def entry4 : Verified where
  hats := 6
  orientation := 816
  stars := [4, 4, 19635, 13091, 30808, 1992]
  model := model4
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-1-1016-6686-25702-32128-0`. -/
private def model5 : Model 6 where
  edge := ![(3,2), (3,2), (0,1), (4,5), (3,5), (2,4), (4,5), (3,4), (4,2), (4,2), (3,4), (3,5), (2,5), (2,5), (3,5)]
  normal := ![0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0]
  weight := ![3, 1, 4, 3, 2, 2, 1, 3, 2, 2, 1, 2, 1, 3, 2]
  coeff := ![
    scores 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-2) 6 (-6) 2 (-14) (-2) 2 14 (-2) 2 (-2) 2 2 2 (-2) (-2),
    scores 14 (-2) 6 2 2 2 2 (-2) (-2) (-6) 2 (-14) 2 (-2) (-2) (-2),
    scores 2 (-2) 2 (-2) (-2) (-2) (-6) (-14) 2 2 6 14 (-2) 2 (-2) 2,
    scores (-14) (-2) (-2) (-2) 14 2 2 2 2 2 (-6) (-2) (-2) (-2) 6 2]

def entry5 : Verified where
  hats := 6
  orientation := 774
  stars := [4, 4, 13091, 19603, 2024, 30808]
  model := model5
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-504-6685-26214-32128-512`. -/
private def model6 : Model 5 where
  edge := ![(0,1), (3,2), (0,2), (3,2), (0,1), (1,4), (0,4), (1,3), (0,3), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
  weight := ![4, 4, 4, 4, 4, 8, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 32 (-32) 0 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 16 32 (-16) 0 (-8) (-8) 8 8 (-16) 0 (-16) 0 (-8) (-8) 8 8,
    scores (-28) (-4) 4 (-4) (-4) 4 28 4 4 (-4) 4 (-4) (-4) 4 (-4) 4,
    scores (-8) 8 0 0 0 0 (-24) (-8) 24 8 0 0 0 0 8 (-8),
    scores (-12) (-4) 12 4 12 4 (-12) (-4) (-12) (-4) 12 4 12 4 (-12) (-4)]

def entry6 : Verified where
  hats := 5
  orientation := 320
  stars := [21845, 10929, 7694, 24970, 96]
  model := model6
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-504-6686-26213-32128-515`. -/
private def model7 : Model 5 where
  edge := ![(0,1), (2,3), (2,1), (2,3), (0,1), (1,4), (0,4), (1,2), (0,2), (1,3), (0,3), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![0, 2, 2, 2, 2, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores 14 (-14) (-2) 2 (-6) 6 2 (-2) (-2) 2 (-2) 2 (-6) 6 2 (-2),
    scores 8 16 (-4) (-4) (-4) (-4) 8 0 (-8) 0 (-4) (-4) (-4) (-4) 8 0,
    scores (-2) 2 (-2) 2 2 (-2) (-14) (-2) 14 2 (-2) 2 2 (-2) 2 (-2),
    scores (-12) (-4) 0 0 0 0 12 4 4 (-4) 0 0 0 0 (-4) 4,
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0]

def entry7 : Verified where
  hats := 5
  orientation := 128
  stars := [21841, 10933, 24974, 7690, 96]
  model := model7
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-1016-7189-26214-31104-15`. -/
private def model8 : Model 5 where
  edge := ![(1,2), (3,4), (3,2), (3,4), (1,2), (0,1), (0,2), (2,3), (0,3), (2,4), (1,4), (2,4), (1,4), (2,3), (1,3)]
  normal := ![0, 0, 1, 2, 1, 0, 0, 0, 0, 1, 0, 1, 2, 0, 2]
  weight := ![6, 4, 4, 8, 4, 8, 6, 6, 4, 4, 4, 4, 8, 6, 4]
  coeff := ![
    scores 18 (-2) (-10) (-6) (-10) (-6) 18 (-2) 10 6 (-18) 2 (-18) 2 10 6,
    scores 18 (-34) 18 (-2) 2 14 (-14) (-2) (-14) (-2) 18 (-2) 18 (-2) 2 (-18),
    scores 0 40 0 0 0 0 0 8 (-40) 0 0 0 0 0 (-8) 0,
    scores (-4) 4 0 8 0 (-8) (-36) (-12) 36 12 0 8 0 (-8) 4 (-4),
    scores (-32) (-8) (-8) 0 8 0 32 8 8 (-16) 0 (-8) 0 8 (-8) 16]

def entry8 : Verified where
  hats := 5
  orientation := 128
  stars := [352, 21553, 10965, 24974, 7690]
  model := model8
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `139-1365-14456-16934-32640-38`. -/
private def model9 : Model 5 where
  edge := ![(1,2), (4,3), (1,3), (4,3), (4,3), (1,0), (0,2), (2,3), (0,3), (2,4), (0,4), (2,4), (1,4), (2,3), (1,3)]
  normal := ![0, 1, 0, 3, 0, 0, 1, 0, 0, 0, 0, 3, 0, 0, 0]
  weight := ![1, 2, 1, 7, 6, 7, 8, 3, 4, 5, 4, 4, 3, 4, 5]
  coeff := ![
    scores 9 (-23) (-1) 15 7 7 1 (-15) (-7) (-7) (-1) 15 (-9) 23 1 (-15),
    scores 17 (-3) (-9) (-5) (-13) (-1) 9 5 1 13 (-5) (-9) 3 (-17) 5 9,
    scores 7 25 5 (-9) 7 (-7) (-11) 7 (-25) (-7) 9 (-5) 7 (-7) (-7) 11,
    scores (-32) 0 (-8) 0 12 0 0 4 0 (-4) (-12) 0 8 0 32 0,
    scores (-1) 1 13 (-1) (-13) 1 1 (-1) 31 5 9 (-1) (-9) 1 (-31) (-5)]

def entry9 : Verified where
  hats := 5
  orientation := 368
  stars := [1376, 20517, 10945, 24990, 7706]
  model := model9
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-7808-8995-17749-30824-257`. -/
private def model10 : Model 5 where
  edge := ![(1,2), (4,3), (1,2), (4,3), (0,3), (1,0), (0,2), (2,4), (0,4), (2,3), (0,3), (2,3), (1,3), (2,4), (1,4)]
  normal := ![0, 0, 0, 1, 0, 1, 0, 0, 1, 1, 0, 3, 3, 0, 2]
  weight := ![6, 4, 6, 10, 6, 8, 8, 10, 4, 8, 6, 4, 8, 4, 4]
  coeff := ![
    scores 16 (-32) 4 12 4 12 (-8) (-8) (-4) (-12) 8 8 (-16) 32 (-4) (-12),
    scores 32 (-16) (-4) (-12) (-8) (-8) 4 12 8 8 (-12) (-4) 16 (-32) 12 4,
    scores 6 46 10 (-6) 6 14 (-6) 10 (-46) (-6) 6 (-10) (-14) (-6) (-10) 6,
    scores (-46) (-6) (-10) 6 10 (-6) 46 6 6 (-10) (-14) (-6) 14 6 (-6) 10,
    scores (-8) 8 0 0 (-12) (-12) (-36) (-20) 36 20 12 12 0 0 8 (-8)]

def entry10 : Verified where
  hats := 5
  orientation := 336
  stars := [1392, 20517, 10949, 7706, 24970]
  model := model10
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-2034-2564-30085-30840-2`. -/
private def model11 : Model 6 where
  edge := ![(0,1), (0,1), (2,3), (4,3), (0,5), (0,1), (1,5), (1,4), (0,3), (0,4), (1,3), (1,3), (0,3), (0,3), (1,3)]
  normal := ![64, 11, 0, 0, 17, 13, 0, 0, 28, 0, 0, 17, 61, 0, 86]
  weight := ![256, 110, 194, 194, 122, 106, 206, 192, 98, 130, 208, 58, 224, 142, 136]
  coeff := ![
    scores 1188 (-212) 212 (-1188) 0 (-16) 16 0 0 (-112) 112 0 276 (-244) 244 (-276),
    scores 328 (-260) (-340) 1272 (-260) 520 16 260 (-860) (-72) (-152) 84 (-672) 396 (-108) (-152),
    scores 194 (-194) (-194) 194 194 (-194) (-194) 194 194 (-194) (-194) 194 194 (-194) (-194) 194,
    scores (-1254) 466 106 (-326) 254 534 502 (-282) 478 (-466) (-106) (-450) (-254) 242 274 282,
    scores (-128) (-128) 132 132 (-516) (-516) (-256) (-256) 516 516 256 256 128 128 (-132) (-132),
    scores (-328) 328 84 (-84) 328 (-328) (-84) 84 (-328) 328 84 (-84) 328 (-328) (-84) 84]

def entry11 : Verified where
  hats := 6
  orientation := 64
  stars := [13107, 19683, 4, 32012, 648, 80]
  model := model11
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

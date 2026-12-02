import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-10-760-11558-12416-18944-21845-674`. -/
private def model144 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (5,4), (0,1), (6,4), (0,1), (2,4), (0,4), (1,4), (0,4), (1,6), (0,6), (1,5), (0,5)]
  normal := ![0, 3, 1, 0, 4, 3, 1, 0, 0, 9, 3, 0, 0, 9, 3]
  weight := ![12, 32, 28, 20, 16, 20, 16, 24, 24, 8, 16, 20, 16, 20, 16]
  coeff := ![
    scores 144 (-144) (-8) 8 16 (-16) (-8) 8 0 0 (-24) 24 0 0 (-24) 24,
    scores 36 124 (-52) (-28) 20 (-20) (-52) (-28) (-60) 28 (-36) (-12) 84 44 (-36) (-12),
    scores (-8) (-8) 56 56 (-8) (-8) 56 56 (-56) (-56) 8 8 (-56) (-56) 8 8,
    scores (-28) 28 28 (-28) (-28) 28 28 (-28) (-28) 28 28 (-28) (-28) 28 28 (-28),
    scores (-112) (-32) (-24) (-8) (-32) 48 (-24) (-8) 32 (-48) 24 8 112 32 24 8,
    scores (-16) 16 56 24 16 (-16) (-56) (-24) 56 24 (-16) 16 (-56) (-24) 16 (-16),
    scores (-16) 16 (-56) (-24) 16 (-16) 56 24 56 24 16 (-16) (-56) (-24) (-16) 16]

def entry144 : Verified where
  hats := 7
  orientation := 80
  stars := [21845, 10835, 130, 4, 1960, 24584, 6176]
  model := model144
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-725-5248-11558-17152-30840-257`. -/
private def model145 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (4,5), (1,4), (4,6), (1,4), (4,2), (0,4), (4,1), (0,4), (1,6), (0,6), (1,5), (0,5)]
  normal := ![8, 27, 0, 0, 0, 27, 0, 6, 0, 22, 5, 0, 0, 22, 5]
  weight := ![18, 108, 106, 54, 62, 54, 62, 60, 58, 60, 78, 60, 68, 60, 68]
  coeff := ![
    scores 396 (-396) (-108) 108 124 (-124) (-108) 108 (-148) 148 (-68) 68 124 (-124) (-68) 68,
    scores 274 62 (-66) (-30) (-214) 70 (-66) (-30) 154 (-58) (-186) (-150) 146 430 (-186) (-150),
    scores (-168) (-168) 48 48 (-168) (-168) 48 48 (-48) (-48) 168 168 (-48) (-48) 168 168,
    scores (-106) 106 106 (-106) (-106) 106 106 (-106) (-106) 106 106 (-106) (-106) 106 106 (-106),
    scores (-32) 488 20 (-20) 0 24 20 (-20) 0 (-24) (-20) 20 32 (-488) (-20) 20,
    scores (-182) (-46) 74 (-62) 182 46 (-74) 62 74 (-62) (-182) (-46) (-74) 62 182 46,
    scores (-182) (-46) (-74) 62 182 46 74 (-62) 74 (-62) 182 46 (-74) 62 (-182) (-46)]

def entry145 : Verified where
  hats := 7
  orientation := 10
  stars := [21765, 10835, 130, 4, 2040, 24584, 6176]
  model := model145
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2376-5661-26214-31104-391`. -/
private def model146 : Model 6 where
  edge := ![(0,1), (1,2), (0,3), (4,3), (1,4), (4,5), (1,4), (4,2), (0,4), (4,1), (0,4), (1,5), (0,5), (1,3), (0,3)]
  normal := ![1, 5, 0, 0, 0, 3, 0, 0, 0, 3, 0, 0, 0, 2, 1]
  weight := ![2, 14, 14, 6, 6, 8, 10, 6, 6, 8, 10, 6, 8, 8, 8]
  coeff := ![
    scores 48 (-48) (-16) 16 16 (-16) (-16) 16 (-16) 16 (-8) 8 16 (-16) (-8) 8,
    scores 34 6 (-14) (-2) (-26) 10 (-2) (-6) 22 (-6) (-26) (-14) 18 54 (-22) (-26),
    scores (-20) (-20) 8 8 (-20) (-20) 8 8 (-8) (-8) 20 20 (-8) (-8) 20 20,
    scores (-36) 8 24 (-20) 8 20 4 (-8) (-4) 8 (-8) (-20) (-24) 20 36 (-8),
    scores (-4) 60 4 (-12) 0 0 0 0 0 0 0 0 4 (-60) (-4) 12,
    scores (-22) (-6) (-6) 10 22 6 6 (-10) 6 (-10) 22 6 (-6) 10 (-22) (-6)]

def entry146 : Verified where
  hats := 6
  orientation := 74
  stars := [21765, 10835, 130, 24588, 2040, 6176]
  model := model146
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-2040-10389-13312-18688-21094-9`. -/
private def model147 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (4,5), (1,4), (4,6), (0,4), (4,2), (1,4), (4,1), (0,4), (1,6), (0,6), (1,5), (0,5)]
  normal := ![1, 1, 0, 0, 0, 1, 0, 1, 1, 1, 0, 0, 0, 1, 0]
  weight := ![2, 4, 6, 2, 4, 2, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 24 (-24) (-12) 12 0 0 (-4) 4 0 0 (-4) 4 8 (-8) 4 (-4),
    scores 14 2 6 (-6) (-10) (-6) (-2) 2 (-2) 2 (-10) (-6) 6 26 (-18) 2,
    scores (-8) (-8) 0 0 (-8) (-8) 0 0 0 0 8 8 0 0 8 8,
    scores (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6),
    scores (-4) 28 0 0 4 4 0 0 (-4) (-4) 0 0 4 (-28) 0 0,
    scores (-10) (-2) 6 (-2) 10 2 (-6) 2 6 (-2) (-10) (-2) (-6) 2 10 2,
    scores (-10) (-2) (-6) 2 10 2 6 (-2) 6 (-2) 10 2 (-6) 2 (-10) (-2)]

def entry147 : Verified where
  hats := 7
  orientation := 10
  stars := [21573, 11027, 130, 4, 2040, 24584, 6176]
  model := model147
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-192-2564-10019-21908-30840-515`. -/
private def model148 : Model 7 where
  edge := ![(0,1), (0,2), (2,3), (4,5), (0,6), (0,5), (2,6), (2,5), (0,2), (0,5), (1,5), (2,4), (0,5), (0,4), (2,5)]
  normal := ![69, 46, 0, 11, 50, 108, 19, 0, 23, 0, 5, 60, 0, 0, 0]
  weight := ![166, 178, 296, 248, 276, 172, 228, 88, 198, 256, 338, 216, 188, 130, 150]
  coeff := ![
    scores 1564 (-92) 92 (-1564) 32 232 (-232) (-32) 20 (-92) 92 (-20) (-240) 0 0 240,
    scores 172 (-172) (-504) 504 172 (-172) (-504) 504 (-504) 504 172 (-172) (-504) 504 172 (-172),
    scores 602 (-350) (-390) 1354 (-586) (-26) (-66) 166 90 (-1054) (-302) 50 366 (-466) 286 326,
    scores (-296) 296 296 (-296) (-296) 296 296 (-296) (-296) 296 296 (-296) (-296) 296 296 (-296),
    scores (-98) (-98) 162 162 98 98 (-162) (-162) 594 594 334 334 (-594) (-594) (-334) (-334),
    scores (-1440) (-88) 392 (-208) 76 76 620 (-132) 600 (-752) (-544) 56 764 764 (-468) 284,
    scores (-504) 504 (-48) 48 504 (-504) 48 (-48) (-504) 504 (-48) 48 504 (-504) 48 (-48)]

def entry148 : Verified where
  hats := 7
  orientation := 0
  stars := [13107, 1025, 18886, 4, 10248, 22184, 80]
  model := model148
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-192-1843-2564-30084-30840-3`. -/
private def model149 : Model 7 where
  edge := ![(0,1), (0,2), (2,3), (4,5), (0,6), (0,2), (2,6), (2,5), (0,5), (0,5), (1,5), (2,4), (0,5), (0,4), (2,5)]
  normal := ![55, 1, 0, 17, 28, 74, 25, 0, 4, 0, 0, 46, 36, 0, 0]
  weight := ![148, 100, 198, 226, 196, 128, 148, 86, 154, 186, 204, 148, 182, 50, 134]
  coeff := ![
    scores 1144 (-216) 216 (-1144) 32 184 (-184) (-32) 0 (-16) 16 0 (-184) (-144) 144 184,
    scores 56 (-56) (-352) 352 56 (-56) (-352) 352 (-352) 352 56 (-56) (-352) 352 56 (-56),
    scores 486 (-474) (-18) 942 (-118) 50 (-6) (-174) (-250) (-674) (-218) 206 274 (-94) (-150) 218,
    scores (-198) 198 198 (-198) (-198) 198 198 (-198) (-198) 198 198 (-198) (-198) 198 198 (-198),
    scores 28 28 128 128 (-28) (-28) (-128) (-128) 424 424 324 324 (-424) (-424) (-324) (-324),
    scores (-1172) 176 (-124) (-128) (-88) (-4) 424 228 720 (-628) (-328) (-324) 540 456 28 224,
    scores (-344) 344 (-48) 48 344 (-344) 48 (-48) (-344) 344 (-48) 48 344 (-344) 48 (-48)]

def entry149 : Verified where
  hats := 7
  orientation := 0
  stars := [13107, 1025, 18662, 4, 10248, 22408, 80]
  model := model149
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-784-10854-12416-19624-21845-514`. -/
private def model150 : Model 6 where
  edge := ![(0,1), (2,3), (0,1), (4,3), (0,2), (5,3), (0,3), (0,4), (2,5), (0,5), (2,4), (0,3), (1,3), (0,2), (2,3)]
  normal := ![6, 4, 5, 0, 7, 10, 0, 0, 0, 1, 0, 1, 0, 0, 4]
  weight := ![22, 24, 28, 22, 22, 18, 16, 6, 20, 20, 32, 18, 26, 20, 10]
  coeff := ![
    scores 152 (-24) (-16) (-16) 0 (-24) (-24) 0 24 (-152) 16 16 24 0 0 24,
    scores (-24) 24 32 (-32) (-76) 76 (-20) 20 (-76) 76 (-20) 20 (-24) 24 32 (-32),
    scores 44 (-36) (-48) 40 108 (-20) (-24) (-64) (-40) 128 (-44) (-44) (-16) 24 20 (-28),
    scores (-134) (-30) 2 2 86 (-18) 46 46 (-26) (-66) 70 6 (-22) 18 (-22) 42,
    scores (-16) 48 48 (-16) (-60) 4 4 (-60) 60 (-4) (-4) 60 16 (-48) (-48) 16,
    scores (-22) 18 (-18) 22 (-58) (-18) 18 58 58 18 (-18) (-58) 22 (-18) 18 (-22)]

def entry150 : Verified where
  hats := 6
  orientation := 80
  stars := [10965, 4101, 25874, 22634, 1160, 800]
  model := model150
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-1004-6656-13396-19635-24832-406`. -/
private def model151 : Model 7 where
  edge := ![(0,1), (2,3), (0,4), (5,3), (0,2), (6,3), (0,3), (0,5), (2,6), (0,6), (2,5), (0,3), (1,3), (0,2), (2,3)]
  normal := ![2, 1, 0, 0, 1, 2, 0, 1, 0, 0, 0, 0, 0, 0, 1]
  weight := ![4, 4, 6, 4, 4, 2, 4, 2, 4, 4, 8, 4, 6, 4, 4]
  coeff := ![
    scores 32 (-4) (-4) 0 0 (-4) (-4) 0 4 (-32) 0 4 4 0 0 4,
    scores 2 (-2) 2 (-2) (-10) 10 (-10) 10 (-10) 10 (-10) 10 2 (-2) 2 (-2),
    scores 12 (-12) (-12) 12 20 (-4) (-4) (-12) (-12) 28 (-4) (-12) (-4) 4 4 (-4),
    scores (-28) 0 0 (-4) 20 (-8) 8 12 0 (-12) 12 0 (-8) 4 (-4) 8,
    scores (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6),
    scores (-6) 10 10 (-6) (-14) 2 2 (-14) 14 (-2) (-2) 14 6 (-10) (-10) 6,
    scores (-6) 2 (-2) 6 (-10) (-2) 2 10 10 2 (-2) (-10) 6 (-2) 2 (-6)]

def entry151 : Verified where
  hats := 7
  orientation := 80
  stars := [10965, 4097, 25874, 22634, 4, 1160, 800]
  model := model151
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-6557-13384-19200-26214-145`. -/
private def model152 : Model 6 where
  edge := ![(1,0), (2,0), (2,3), (2,4), (5,0), (4,0), (2,5), (4,2), (0,1), (0,4), (1,2), (3,2), (0,1), (0,3), (1,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0]
  weight := ![4, 0, 4, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4]
  coeff := ![
    scores 4 4 (-4) (-4) 0 4 (-4) 0 (-24) 4 (-4) 24 4 4 (-4) (-4),
    scores 4 (-4) (-10) 10 4 (-4) 6 (-6) 4 (-4) 18 (-18) 4 (-4) 2 (-2),
    scores (-4) (-4) (-4) (-4) 0 (-4) (-4) 0 24 (-4) (-4) 24 (-4) (-4) (-4) (-4),
    scores (-4) 4 12 4 (-4) 4 (-4) (-12) (-4) 4 (-4) (-12) (-4) 4 12 4,
    scores 0 0 0 0 0 0 12 12 0 0 (-12) (-12) 0 0 0 0,
    scores 0 0 6 (-6) 0 0 (-6) 6 0 0 6 (-6) 0 0 (-6) 6]

def entry152 : Verified where
  hats := 6
  orientation := 825
  stars := [13107, 21761, 19662, 10244, 680, 80]
  model := model152
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-85-1958-2560-8320-21760-30840-6`. -/
private def model153 : Model 8 where
  edge := ![(0,1), (0,2), (1,3), (2,4), (5,0), (4,0), (2,5), (2,4), (6,0), (4,0), (2,6), (7,2), (0,1), (0,7), (1,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 28 (-4) 4 (-28),
    scores 0 0 (-16) 16 0 0 0 0 0 0 0 0 0 0 (-16) 16,
    scores 8 0 0 8 8 0 0 8 8 0 0 8 (-24) 0 0 (-24),
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores 0 0 (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16,
    scores 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0 (-8) 8,
    scores 0 0 8 (-8) 0 0 8 (-8) 0 0 (-8) 8 0 0 (-8) 8,
    scores 0 0 8 8 0 0 (-8) (-8) 0 0 (-8) (-8) 0 0 8 8]

def entry153 : Verified where
  hats := 8
  orientation := 55
  stars := [13107, 20485, 19658, 4, 680, 80, 1280, 10240]
  model := model153
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-200-6557-13056-19456-26214-153`. -/
private def model154 : Model 7 where
  edge := ![(0,1), (0,2), (3,2), (2,4), (5,0), (4,0), (2,5), (2,4), (6,0), (4,0), (2,6), (3,2), (0,1), (0,3), (1,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0]
  weight := ![4, 0, 4, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4]
  coeff := ![
    scores 0 (-4) 4 0 (-4) (-4) 4 4 (-4) (-4) 4 4 24 (-4) 4 (-24),
    scores (-4) 4 (-12) 12 (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) 12,
    scores 0 4 4 0 4 4 4 4 4 4 4 4 (-24) 4 4 (-24),
    scores 4 (-4) 4 12 4 (-4) (-12) (-4) 4 (-4) (-12) (-4) 4 (-4) 4 12,
    scores 0 0 (-12) (-12) 0 0 0 0 0 0 0 0 0 0 12 12,
    scores 0 0 6 (-6) 0 0 (-6) 6 0 0 6 (-6) 0 0 (-6) 6,
    scores 0 0 6 (-6) 0 0 6 (-6) 0 0 (-6) 6 0 0 (-6) 6]

def entry154 : Verified where
  hats := 7
  orientation := 183
  stars := [13107, 20481, 19662, 10244, 680, 80, 1280]
  model := model154
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-85-1964-2560-8320-21760-30834-12`. -/
private def model155 : Model 8 where
  edge := ![(1,0), (2,0), (1,3), (1,2), (2,4), (1,0), (0,4), (2,5), (0,6), (0,5), (2,6), (2,7), (0,5), (0,7), (2,5)]
  normal := ![3, 0, 0, 3, 1, 0, 0, 1, 3, 0, 0, 3, 1, 0, 0]
  weight := ![8, 0, 8, 8, 12, 8, 12, 8, 8, 8, 8, 8, 8, 8, 8]
  coeff := ![
    scores 28 (-12) (-12) (-4) (-12) 28 (-4) (-12) (-36) (-12) (-12) 60 (-12) 28 (-4) (-12),
    scores 32 0 0 0 0 (-32) 0 0 32 0 0 0 0 (-32) 0 0,
    scores 36 (-20) 4 12 (-4) 20 (-4) 20 (-28) (-20) 4 (-52) (-4) 20 (-4) 20,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores (-24) 24 0 0 24 (-24) 0 0 (-24) 24 0 0 24 (-24) 0 0,
    scores (-32) 0 0 0 0 (-32) 0 0 32 0 0 0 0 32 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0,
    scores (-16) (-16) 0 0 16 16 0 0 16 16 0 0 (-16) (-16) 0 0]

def entry155 : Verified where
  hats := 8
  orientation := 784
  stars := [13155, 45, 19610, 4, 80, 21120, 1280, 10240]
  model := model155
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

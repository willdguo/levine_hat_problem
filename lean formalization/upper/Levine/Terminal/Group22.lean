import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `3-176-840-6318-13056-19456-25685-682`. -/
private def model264 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (3,5), (4,3), (2,6), (5,3), (2,6), (5,2), (3,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1]
  weight := ![4, 2, 2, 3, 5, 3, 5, 3, 3, 3, 3, 2, 4, 4, 2]
  coeff := ![
    scores 12 (-12) 4 (-4) 0 0 0 0 0 0 0 0 12 (-12) 4 (-4),
    scores 0 12 (-4) 0 (-12) 0 0 4 (-12) 0 0 4 0 12 (-4) 0,
    scores (-6) (-14) (-6) 6 2 (-2) 22 (-2) 6 (-6) (-6) 2 (-10) 14 (-2) 2,
    scores (-2) (-14) 6 (-2) 6 6 (-22) (-2) 10 2 6 (-6) (-6) 14 2 2,
    scores 6 6 0 0 (-6) (-6) 0 0 6 6 0 0 (-6) (-6) 0 0,
    scores 1 11 (-5) 5 11 1 5 (-5) (-11) (-1) (-5) 5 (-1) (-11) 5 (-5),
    scores (-11) 11 5 (-5) (-1) 1 (-5) 5 1 (-1) 5 (-5) 11 (-11) (-5) 5]

def entry264 : Verified where
  hats := 7
  orientation := 346
  stars := [20485, 10245, 6986, 25778, 40, 656, 1344]
  model := model264
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-1831-2560-13440-16704-30840-7`. -/
private def model265 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (3,4), (3,5), (2,4), (2,4), (3,6), (3,7), (2,6), (2,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![3, 0, 0, 1, 1, 0, 2, 0, 4, 0, 2, 2, 0, 0, 0]
  weight := ![12, 4, 8, 6, 12, 6, 12, 8, 8, 8, 8, 10, 4, 6, 8]
  coeff := ![
    scores 32 (-32) 0 0 8 (-8) 8 (-8) 8 (-8) 8 (-8) 32 (-32) 0 0,
    scores 4 28 (-8) 16 (-28) (-4) (-16) 8 (-28) (-4) (-16) 8 4 28 (-8) 16,
    scores 8 0 (-8) 0 0 8 0 (-8) 4 (-4) (-4) 4 (-60) 12 60 (-12),
    scores 24 (-8) 16 (-16) 16 16 8 8 20 4 12 (-4) (-44) 4 (-52) (-4),
    scores (-24) 0 12 (-12) 24 0 (-12) 12 (-24) 0 12 (-12) 24 0 (-12) 12,
    scores (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12),
    scores (-16) (-16) 0 0 (-16) (-16) 0 0 16 16 0 0 16 16 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0]

def entry265 : Verified where
  hats := 8
  orientation := 256
  stars := [20485, 10241, 26214, 6554, 104, 16, 640, 1280]
  model := model265
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-2560-11565-13440-16704-21106-2189`. -/
private def model266 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (3,4), (3,4), (2,4), (2,5), (3,6), (3,7), (2,6), (2,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![3, 0, 0, 1, 1, 0, 2, 0, 4, 0, 2, 2, 0, 0, 0]
  weight := ![12, 4, 8, 6, 12, 6, 12, 8, 8, 8, 8, 10, 4, 6, 8]
  coeff := ![
    scores 32 (-32) 0 0 8 (-8) 8 (-8) 8 (-8) 8 (-8) 32 (-32) 0 0,
    scores 4 28 (-8) 16 (-28) (-4) (-16) 8 (-28) (-4) (-16) 8 4 28 (-8) 16,
    scores 8 0 (-8) 0 0 8 0 (-8) 4 (-4) (-4) 4 (-60) 12 60 (-12),
    scores 24 (-8) 16 (-16) 16 16 8 8 20 4 12 (-4) (-44) 4 (-52) (-4),
    scores (-24) 0 (-12) 12 24 0 12 (-12) (-24) 0 (-12) 12 24 0 12 (-12),
    scores (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12,
    scores (-16) (-16) 0 0 (-16) (-16) 0 0 16 16 0 0 16 16 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0]

def entry266 : Verified where
  hats := 8
  orientation := 256
  stars := [20485, 10241, 26214, 6554, 56, 64, 640, 1280]
  model := model266
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-776-6549-12360-19584-26214-273`. -/
private def model267 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (3,4), (3,5), (2,4), (2,6), (3,7), (3,7), (2,7), (2,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 1, 0, 1, 0, 2, 0, 1, 1, 0, 0, 0]
  weight := ![6, 2, 4, 3, 5, 3, 5, 4, 4, 4, 4, 5, 1, 3, 3]
  coeff := ![
    scores 14 (-14) 0 0 6 (-6) 4 (-4) 6 (-6) 4 (-4) 14 (-14) 0 0,
    scores 2 14 (-4) 8 (-14) (-2) (-8) 4 (-14) (-2) (-8) 4 2 14 (-4) 8,
    scores 4 0 (-4) 0 0 4 0 (-4) 0 0 0 0 (-28) 4 28 (-4),
    scores 12 (-4) 8 (-8) 8 8 4 4 8 4 4 0 (-20) 0 (-24) (-4),
    scores (-6) (-6) 0 0 6 6 0 0 (-6) (-6) 0 0 6 6 0 0,
    scores (-5) 5 (-5) 5 5 (-5) 5 (-5) (-5) 5 (-5) 5 5 (-5) 5 (-5),
    scores (-5) 5 5 (-5) 5 (-5) (-5) 5 (-5) 5 5 (-5) 5 (-5) (-5) 5,
    scores (-16) 0 0 0 (-16) 0 0 0 16 0 0 0 16 0 0 0]

def entry267 : Verified where
  hats := 8
  orientation := 256
  stars := [20485, 10241, 26214, 6554, 40, 16, 64, 1920]
  model := model267
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-200-768-6429-12288-19584-26214-281`. -/
private def model268 : Model 9 where
  edge := ![(0,1), (3,2), (0,2), (3,4), (3,5), (2,4), (2,6), (3,7), (3,8), (2,7), (2,8), (1,3), (0,3), (1,2), (0,2)]
  normal := ![9, 0, 0, 3, 3, 0, 6, 0, 10, 0, 6, 4, 2, 0, 0]
  weight := ![36, 12, 24, 18, 32, 18, 32, 22, 22, 22, 22, 28, 14, 16, 26]
  coeff := ![
    scores 100 (-100) 0 0 20 (-20) 24 (-24) 20 (-20) 24 (-24) 100 (-100) 0 0,
    scores 8 80 (-24) 48 (-80) (-8) (-48) 24 (-80) (-8) (-48) 24 8 80 (-24) 48,
    scores 16 8 (-16) (-8) 0 16 0 (-16) 12 (-12) (-12) 12 (-172) 36 172 (-36),
    scores 64 (-16) 40 (-40) 48 40 24 16 60 12 36 (-12) (-124) 12 (-148) (-12),
    scores (-36) (-36) 0 0 36 36 0 0 (-36) (-36) 0 0 36 36 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32,
    scores (-44) (-44) 0 0 (-44) (-44) 0 0 44 44 0 0 44 44 0 0,
    scores (-44) 44 0 0 (-44) 44 0 0 44 (-44) 0 0 44 (-44) 0 0]

def entry268 : Verified where
  hats := 9
  orientation := 256
  stars := [20485, 10241, 26214, 6554, 40, 16, 64, 640, 1280]
  model := model268
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-776-6566-12360-19584-26197-290`. -/
private def model269 : Model 8 where
  edge := ![(1,0), (3,2), (3,0), (2,4), (2,5), (3,4), (3,6), (3,7), (3,7), (2,7), (2,7), (1,2), (0,2), (1,3), (0,3)]
  normal := ![3, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 1, 1, 0, 0]
  weight := ![8, 2, 6, 4, 6, 4, 6, 4, 6, 4, 6, 4, 4, 2, 6]
  coeff := ![
    scores (-4) 4 (-4) 4 (-24) 24 0 0 (-24) 24 0 0 (-4) 4 (-4) 4,
    scores 14 (-2) 10 (-6) 2 (-14) 6 (-10) 2 (-14) 6 (-10) 14 (-2) 10 (-6),
    scores 10 (-6) (-6) 2 6 (-2) (-10) 6 6 (-2) 30 (-2) (-30) 2 (-6) 2,
    scores 20 (-4) 0 0 16 (-8) 4 4 16 (-8) (-36) 12 (-20) 4 0 0,
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6),
    scores (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6,
    scores (-20) 4 0 0 (-20) 4 0 0 20 (-4) 0 0 20 (-4) 0 0]

def entry269 : Verified where
  hats := 8
  orientation := 896
  stars := [20485, 10241, 7706, 25062, 40, 16, 64, 1920]
  model := model269
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-840-6173-13440-19200-25702-537`. -/
private def model270 : Model 7 where
  edge := ![(1,0), (2,3), (2,0), (4,2), (5,6), (4,3), (5,6), (3,6), (3,5), (2,6), (2,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
  weight := ![2, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 2, 0]
  coeff := ![
    scores 0 0 0 0 (-4) 4 (-4) 4 (-4) 4 (-4) 4 0 0 0 0,
    scores 4 0 0 (-4) 0 (-4) 4 0 0 (-4) 4 0 4 0 0 (-4),
    scores 1 3 (-7) (-1) 7 1 (-1) (-3) 1 (-1) 1 (-5) (-1) 5 (-1) 1,
    scores (-3) (-5) 7 5 3 1 1 (-1) (-3) (-1) (-1) 1 (-5) (-3) 1 3,
    scores 2 2 0 0 (-2) (-2) 0 0 2 2 0 0 (-2) (-2) 0 0,
    scores 0 0 0 0 (-4) 4 0 0 4 (-4) 0 0 0 0 0 0,
    scores (-4) 0 0 0 0 (-4) 0 0 0 4 0 0 4 0 0 0]

def entry270 : Verified where
  hats := 7
  orientation := 720
  stars := [20485, 10241, 7694, 24994, 40, 1360, 720]
  model := model270
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-200-768-6446-12288-19584-26197-298`. -/
private def model271 : Model 9 where
  edge := ![(0,1), (3,2), (0,2), (4,3), (2,5), (4,2), (3,6), (7,3), (2,8), (7,2), (3,8), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 1, 0, 2, 0, 1, 1, 0, 0, 0]
  weight := ![6, 2, 4, 4, 6, 4, 6, 4, 4, 4, 4, 6, 2, 4, 4]
  coeff := ![
    scores 16 (-16) 0 0 4 (-4) 4 (-4) 4 (-4) 4 (-4) 16 (-16) 0 0,
    scores 4 16 (-4) 8 (-16) (-4) (-8) 4 (-16) (-4) (-8) 4 4 16 (-4) 8,
    scores (-12) (-16) 32 (-4) 0 4 (-4) 0 4 0 0 (-4) (-16) 20 (-4) 0,
    scores (-4) (-20) (-28) (-4) 8 8 8 0 12 4 4 4 (-8) 16 8 (-8),
    scores 8 8 0 0 (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6),
    scores (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6,
    scores 8 8 0 0 8 8 0 0 (-8) (-8) 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry271 : Verified where
  hats := 9
  orientation := 346
  stars := [20485, 10241, 25398, 7370, 40, 16, 64, 640, 1280]
  model := model271
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-1900-2624-13440-16640-30771-12`. -/
private def model272 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (4,3), (2,5), (4,2), (3,6), (6,3), (2,7), (6,2), (3,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![2, 0, 0, 2, 1, 0, 2, 0, 2, 0, 2, 2, 1, 0, 0]
  weight := ![10, 4, 6, 8, 10, 8, 10, 7, 7, 7, 7, 9, 5, 5, 9]
  coeff := ![
    scores 30 (-30) 0 0 2 (-2) 8 (-8) 2 (-2) 8 (-8) 30 (-30) 0 0,
    scores 4 24 (-6) 14 (-24) (-4) (-14) 6 (-24) (-4) (-14) 6 4 24 (-6) 14,
    scores (-22) (-26) 56 (-8) 2 2 (-8) 4 6 (-6) 0 0 (-26) 38 (-8) (-4),
    scores (-8) (-32) (-50) (-6) 16 12 14 (-2) 20 4 6 2 (-12) 32 14 (-10),
    scores 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0,
    scores (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10),
    scores 4 24 10 (-10) 24 4 (-10) 10 (-24) (-4) 10 (-10) (-4) (-24) (-10) 10,
    scores (-14) 14 0 0 (-14) 14 0 0 14 (-14) 0 0 14 (-14) 0 0]

def entry272 : Verified where
  hats := 8
  orientation := 346
  stars := [20485, 10241, 25398, 7370, 40, 16, 704, 1280]
  model := model272
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-2624-11622-13440-16640-21049-2233`. -/
private def model273 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (4,3), (2,5), (4,2), (3,6), (5,3), (2,7), (5,2), (3,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![2, 0, 0, 2, 1, 0, 2, 0, 2, 0, 2, 2, 1, 0, 0]
  weight := ![10, 4, 6, 8, 10, 8, 10, 7, 7, 7, 7, 9, 5, 5, 9]
  coeff := ![
    scores 30 (-30) 0 0 2 (-2) 8 (-8) 2 (-2) 8 (-8) 30 (-30) 0 0,
    scores 4 24 (-6) 14 (-24) (-4) (-14) 6 (-24) (-4) (-14) 6 4 24 (-6) 14,
    scores (-22) (-26) 56 (-8) 2 2 (-8) 4 6 (-6) 0 0 (-26) 38 (-8) (-4),
    scores (-8) (-32) (-50) (-6) 16 12 14 (-2) 20 4 6 2 (-12) 32 14 (-10),
    scores 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0,
    scores 4 24 (-10) 10 24 4 10 (-10) (-24) (-4) (-10) 10 (-4) (-24) 10 (-10),
    scores (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10,
    scores (-14) 14 0 0 (-14) 14 0 0 14 (-14) 0 0 14 (-14) 0 0]

def entry273 : Verified where
  hats := 8
  orientation := 346
  stars := [20485, 10241, 25398, 7370, 40, 656, 64, 1280]
  model := model273
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-840-6357-12800-19584-25902-558`. -/
private def model274 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (3,5), (4,3), (2,6), (7,3), (2,4), (7,2), (3,4), (1,2), (0,2), (1,3), (0,3)]
  normal := ![2, 0, 3, 1, 1, 0, 0, 0, 4, 0, 0, 2, 1, 0, 3]
  weight := ![14, 6, 8, 8, 12, 8, 12, 10, 8, 10, 8, 6, 10, 12, 4]
  coeff := ![
    scores 36 (-36) 12 (-12) 8 (-8) 0 0 8 (-8) 0 0 36 (-36) 12 (-12),
    scores 4 32 (-20) 8 (-32) (-4) (-8) 20 (-32) (-4) (-8) 20 4 32 (-20) 8,
    scores (-28) (-32) (-4) 8 (-4) 0 68 (-8) 8 (-4) (-8) (-4) (-32) 44 0 (-4),
    scores (-8) (-40) 12 (-4) 16 16 (-60) (-12) 28 12 16 (-16) (-12) 36 8 8,
    scores 0 32 0 0 (-32) 0 0 0 32 0 0 0 0 (-32) 0 0,
    scores (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12),
    scores (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12,
    scores 20 20 0 0 20 20 0 0 (-20) (-20) 0 0 (-20) (-20) 0 0]

def entry274 : Verified where
  hats := 8
  orientation := 346
  stars := [20485, 10241, 6990, 25778, 1320, 16, 64, 640]
  model := model274
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-2624-5248-10023-16640-30840-256`. -/
private def model275 : Model 8 where
  edge := ![(0,1), (3,2), (3,2), (3,4), (3,5), (2,4), (2,6), (3,7), (3,6), (2,7), (2,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![7, 0, 0, 1, 7, 0, 10, 0, 10, 0, 12, 4, 2, 0, 0]
  weight := ![48, 22, 26, 24, 34, 26, 32, 28, 28, 26, 30, 40, 10, 18, 32]
  coeff := ![
    scores 90 (-90) 26 (-26) 6 (-6) 70 (-70) 6 (-6) 70 (-70) 90 (-90) 26 (-26),
    scores 10 106 (-26) 70 (-106) (-10) (-70) 26 (-106) (-10) (-70) 26 10 106 (-26) 70,
    scores 16 8 (-16) (-8) 0 (-8) 0 8 4 (-12) (-4) 12 (-212) 28 212 (-28),
    scores 112 (-44) 16 (-36) 96 36 0 44 100 16 4 24 (-116) (-24) (-212) (-16),
    scores (-50) (-50) 2 2 50 50 (-2) (-2) (-50) (-50) 2 2 50 50 (-2) (-2),
    scores (-34) 34 (-34) 34 34 (-34) 34 (-34) (-34) 34 (-34) 34 34 (-34) 34 (-34),
    scores (-90) 90 34 (-34) (-26) 26 (-30) 30 26 (-26) 30 (-30) 90 (-90) (-34) 34,
    scores (-54) (-54) (-2) (-2) (-54) (-54) (-2) (-2) 54 54 2 2 54 54 2 2]

def entry275 : Verified where
  hats := 8
  orientation := 384
  stars := [20481, 10241, 26214, 6558, 40, 16, 1344, 640]
  model := model275
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

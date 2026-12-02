import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `11-469-2816-5248-26150-30840-1`. -/
private def model72 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,1), (5,2), (0,1), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
  weight := ![4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 0, 4, 4, 4]
  coeff := ![
    scores 32 (-32) 0 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 0 24 (-8) 0 8 0 0 8 (-24) 0 0 8 0 (-8) (-8) 0,
    scores (-20) (-4) 4 4 4 4 12 (-4) (-12) (-12) 12 (-4) (-4) 12 4 4,
    scores (-4) 4 4 (-4) 12 4 (-12) (-4) 12 4 (-12) (-4) (-4) 4 4 (-4),
    scores (-4) 4 (-4) 4 (-12) (-4) (-12) (-4) 12 4 12 4 4 (-4) 4 (-4),
    scores (-4) 4 4 (-4) (-12) (-4) 12 4 12 4 (-12) (-4) 4 (-4) (-4) 4]

def entry72 : Verified where
  hats := 6
  orientation := 336
  stars := [21845, 10961, 6190, 24578, 392, 1568]
  model := model72
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-405-2816-13440-18022-30840-384`. -/
private def model73 : Model 6 where
  edge := ![(0,1), (2,3), (0,3), (2,4), (0,1), (2,5), (0,1), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 0, 0, 2, 0, 3, 0, 0, 0, 3, 1, 0, 0, 0]
  weight := ![8, 6, 2, 6, 4, 6, 4, 4, 6, 4, 6, 8, 0, 2, 6]
  coeff := ![
    scores 36 (-36) 0 0 8 (-8) 12 (-12) 0 0 12 (-12) (-4) 4 0 0,
    scores 2 34 (-2) 14 (-2) (-2) (-14) 2 (-34) (-2) (-14) 2 2 2 (-2) 14,
    scores 10 10 (-14) (-14) 2 2 2 2 26 26 2 2 (-14) (-14) (-14) (-14),
    scores (-16) 0 16 0 0 (-8) 0 8 0 (-8) 0 8 (-16) 0 16 0,
    scores (-16) (-4) (-16) (-4) (-4) 8 (-4) 8 4 (-8) 4 (-8) 16 4 16 4,
    scores (-16) (-4) 16 4 (-4) 8 4 (-8) 4 (-8) (-4) 8 16 4 (-16) (-4)]

def entry73 : Verified where
  hats := 6
  orientation := 0
  stars := [21845, 10961, 6186, 24582, 392, 1568]
  model := model73
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-422-7765-9344-17152-30840-389`. -/
private def model74 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,2), (5,2), (0,2), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
  weight := ![4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 0, 4, 4, 4]
  coeff := ![
    scores 32 (-32) 0 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 8 16 (-8) 0 0 8 0 8 (-16) (-8) 0 8 (-8) 0 (-8) 0,
    scores (-28) 4 4 4 12 (-4) 12 (-4) (-20) (-4) 12 (-4) 4 4 4 4,
    scores (-4) 4 4 (-4) 12 4 (-12) (-4) 12 4 (-12) (-4) (-4) 4 4 (-4),
    scores (-4) 4 (-4) 4 (-12) (-4) (-12) (-4) 12 4 12 4 4 (-4) 4 (-4),
    scores (-4) 4 4 (-4) (-12) (-4) 12 4 12 4 (-12) (-4) 4 (-4) (-4) 4]

def entry74 : Verified where
  hats := 6
  orientation := 336
  stars := [21845, 10881, 6270, 24578, 392, 1568]
  model := model74
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-1016-7189-13440-18688-25190-401`. -/
private def model75 : Model 6 where
  edge := ![(0,1), (2,3), (2,3), (2,4), (0,1), (2,5), (0,1), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 1, 0, 0, 5, 0, 9, 0, 1, 0, 9, 5, 0, 1, 0]
  weight := ![24, 20, 8, 20, 16, 20, 16, 16, 20, 16, 20, 24, 0, 8, 20]
  coeff := ![
    scores 116 (-116) 4 (-4) 12 (-12) 44 (-44) (-4) 4 44 (-44) (-28) 28 4 (-4),
    scores 8 120 (-8) 40 8 (-8) (-40) 8 (-120) (-8) (-40) 8 8 (-8) (-8) 40,
    scores 44 28 (-52) (-36) 12 (-4) (-4) 12 92 76 (-4) 12 (-36) (-52) (-52) (-36),
    scores (-56) 0 56 0 0 (-24) 0 24 0 (-24) 0 24 (-56) 0 56 0,
    scores (-56) (-16) (-56) (-16) (-16) 24 (-16) 24 16 (-24) 16 (-24) 56 16 56 16,
    scores (-56) (-16) 56 16 (-16) 24 16 (-24) 16 (-24) (-16) 24 56 16 (-56) (-16)]

def entry75 : Verified where
  hats := 6
  orientation := 0
  stars := [21841, 10961, 6190, 24582, 392, 1568]
  model := model75
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `30-994-11309-21841-31360-1`. -/
private def model76 : Model 5 where
  edge := ![(0,1), (3,2), (3,1), (3,4), (0,4), (3,2), (0,1), (1,4), (0,4), (1,2), (0,2), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0]
  weight := ![2, 2, 2, 4, 4, 4, 2, 4, 2, 2, 2, 2, 2, 2, 4]
  coeff := ![
    scores 18 (-18) 2 (-2) (-6) 6 2 (-2) (-2) 2 6 (-6) (-2) 2 (-2) 2,
    scores 4 16 4 0 0 4 0 4 (-16) (-4) 0 (-4) (-4) 0 (-4) 0,
    scores (-16) (-4) 16 4 4 0 (-4) 0 4 (-8) (-4) 8 0 4 0 (-4),
    scores 8 8 (-8) 0 0 (-8) 0 0 16 8 0 0 (-8) (-8) (-8) 0,
    scores (-14) (-2) (-14) (-2) 2 (-2) 2 (-2) (-2) 2 (-2) 2 14 2 14 2]

def entry76 : Verified where
  hats := 5
  orientation := 400
  stars := [21841, 10949, 26146, 6190, 408]
  model := model76
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-469-2816-13440-18022-30776-447`. -/
private def model77 : Model 6 where
  edge := ![(0,1), (3,2), (3,1), (4,2), (0,2), (5,2), (0,1), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 3]
  weight := ![10, 6, 4, 8, 4, 8, 4, 8, 4, 8, 4, 0, 10, 6, 4]
  coeff := ![
    scores 40 (-40) 16 (-16) (-4) 4 4 (-4) (-4) 4 4 (-4) 8 (-8) 16 (-16),
    scores 4 40 (-8) (-4) 0 20 (-4) 16 (-40) (-4) 4 8 (-20) 0 (-16) 4,
    scores (-36) (-8) (-8) 20 24 (-4) 20 (-8) (-16) (-28) 12 0 4 16 0 12,
    scores 0 0 0 0 20 4 (-20) (-4) 20 4 (-20) (-4) 0 0 0 0,
    scores (-4) 4 (-4) 4 (-20) (-12) (-20) (-12) 20 12 20 12 4 (-4) 4 (-4),
    scores (-4) 4 4 (-4) (-20) (-12) 20 12 20 12 (-20) (-12) 4 (-4) (-4) 4]

def entry77 : Verified where
  hats := 6
  orientation := 464
  stars := [21841, 10949, 6202, 24582, 392, 1568]
  model := model77
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-996-13385-19507-31488-775`. -/
private def model78 : Model 5 where
  edge := ![(0,1), (3,2), (3,4), (3,4), (0,4), (3,2), (0,1), (1,4), (0,4), (1,2), (0,2), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 1, 0, 2, 1, 0, 0, 0, 0, 0, 1, 1, 2, 0, 0]
  weight := ![4, 2, 4, 6, 4, 8, 4, 4, 2, 4, 4, 4, 4, 4, 6]
  coeff := ![
    scores 28 (-28) 0 0 (-8) 8 4 (-4) (-4) 4 8 (-8) 0 0 4 (-4),
    scores 8 24 0 0 0 0 (-8) 8 (-24) (-8) 0 0 0 0 (-8) 8,
    scores (-28) (-8) 28 8 8 4 (-8) (-4) 8 (-12) (-8) 12 4 8 (-4) (-8),
    scores 12 12 (-16) 0 0 (-16) 4 4 28 12 0 0 (-16) (-16) (-12) 4,
    scores (-20) 0 (-12) (-8) 0 4 8 (-4) (-8) 4 0 (-4) 12 8 20 0]

def entry78 : Verified where
  hats := 5
  orientation := 272
  stars := [21841, 10945, 26146, 6190, 412]
  model := model78
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-486-7701-9344-19200-28792-389`. -/
private def model79 : Model 6 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (0,2), (5,2), (0,1), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 2]
  weight := ![9, 5, 4, 6, 3, 7, 2, 6, 3, 7, 2, 0, 9, 5, 4]
  coeff := ![
    scores 32 (-32) 16 (-16) (-4) 4 4 (-4) (-4) 4 4 (-4) 12 (-12) 12 (-12),
    scores 7 29 (-13) 1 1 15 (-7) 15 (-29) (-7) (-1) 13 (-15) (-1) (-15) 7,
    scores (-34) (-2) (-2) 14 16 0 20 (-12) (-16) (-20) 16 (-4) (-2) 18 2 6,
    scores 0 0 0 0 18 2 (-18) (-2) 18 2 (-18) (-2) 0 0 0 0,
    scores (-3) 3 (-3) 3 (-15) (-9) (-15) (-9) 15 9 15 9 3 (-3) 3 (-3),
    scores (-2) 2 2 (-2) (-16) (-12) 16 12 16 12 (-16) (-12) 2 (-2) (-2) 2]

def entry79 : Verified where
  hats := 6
  orientation := 464
  stars := [21841, 10945, 6206, 24582, 392, 1568]
  model := model79
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-952-7253-12416-19200-25702-401`. -/
private def model80 : Model 6 where
  edge := ![(0,1), (2,3), (2,1), (4,3), (0,3), (5,3), (0,3), (1,4), (0,4), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1]
  weight := ![3, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 0, 3, 2, 1]
  coeff := ![
    scores 11 (-11) 5 (-5) (-1) 1 1 (-1) (-1) 1 1 (-1) 3 (-3) 5 (-5),
    scores 2 10 (-4) 0 (-2) 6 0 4 (-10) (-2) 0 4 (-6) 2 (-4) 0,
    scores 0 0 0 0 6 2 (-6) (-2) 6 2 (-6) (-2) 0 0 0 0,
    scores (-11) (-1) (-1) 5 7 (-3) 5 (-1) (-5) (-7) 5 (-1) 1 3 (-1) 5,
    scores (-1) 1 (-1) 1 (-5) (-3) (-5) (-3) 5 3 5 3 1 (-1) 1 (-1),
    scores (-1) 1 1 (-1) (-5) (-3) 5 3 5 3 (-5) (-3) 1 (-1) (-1) 1]

def entry80 : Verified where
  hats := 6
  orientation := 208
  stars := [21841, 10885, 24582, 6266, 392, 1568]
  model := model80
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-422-7765-9344-19200-28792-389`. -/
private def model81 : Model 6 where
  edge := ![(0,1), (2,3), (2,3), (4,3), (0,3), (5,3), (0,3), (1,4), (0,4), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 1, 9, 0, 0, 0, 0, 0, 0, 0, 0, 5, 5, 1, 9]
  weight := ![24, 20, 8, 20, 16, 20, 16, 20, 16, 20, 16, 0, 24, 20, 8]
  coeff := ![
    scores 120 (-120) 40 (-40) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 40 (-40),
    scores 36 84 (-44) 4 (-4) 44 (-4) 44 (-84) (-36) (-4) 44 (-44) 4 (-44) 4,
    scores 0 0 0 0 56 24 (-56) (-24) 56 24 (-56) (-24) 0 0 0 0,
    scores (-124) 4 4 36 68 (-28) 52 (-12) (-76) (-44) 52 (-12) 20 20 4 36,
    scores (-16) 16 (-16) 16 (-56) (-24) (-56) (-24) 56 24 56 24 16 (-16) 16 (-16),
    scores (-16) 16 16 (-16) (-56) (-24) 56 24 56 24 (-56) (-24) 16 (-16) (-16) 16]

def entry81 : Verified where
  hats := 6
  orientation := 80
  stars := [21841, 10881, 24582, 6270, 392, 1568]
  model := model81
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-486-3669-13440-19200-28728-2051`. -/
private def model82 : Model 6 where
  edge := ![(0,1), (2,3), (2,3), (2,4), (2,1), (2,5), (0,5), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 0, 2, 6, 0, 11, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![24, 18, 6, 22, 12, 18, 16, 10, 20, 14, 16, 26, 2, 8, 20]
  coeff := ![
    scores 98 (-98) (-6) 6 22 (-22) 62 (-62) (-18) 18 22 (-22) (-6) 6 18 (-18),
    scores 22 94 (-22) 50 (-22) 2 (-34) (-10) (-94) (-22) (-50) 22 (-2) 22 10 34,
    scores 48 16 (-36) (-44) 0 8 (-12) 20 104 64 20 4 (-56) (-40) (-68) (-28),
    scores (-52) 0 52 0 4 (-24) (-4) 24 4 (-24) (-4) 24 (-52) 0 52 0,
    scores (-52) (-12) (-52) (-12) (-8) 32 (-8) 32 8 (-32) 8 (-32) 52 12 52 12,
    scores (-64) 0 64 0 4 4 (-4) (-4) (-4) (-4) 4 4 64 0 (-64) 0]

def entry82 : Verified where
  hats := 6
  orientation := 32
  stars := [21825, 10897, 6206, 24582, 392, 1632]
  model := model82
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `139-888-6374-25621-32512-140`. -/
private def model83 : Model 5 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (4,2), (4,3), (0,3), (1,4), (0,3), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
  weight := ![2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 2, 0, 2]
  coeff := ![
    scores 14 (-14) (-2) 2 2 (-2) 2 (-2) (-2) 2 (-2) 2 2 (-2) 2 (-2),
    scores 4 12 4 4 0 8 0 0 (-12) (-4) (-4) (-4) (-8) 0 0 0,
    scores (-14) (-2) (-2) 2 2 (-2) 14 2 2 (-2) (-2) 2 2 (-2) (-2) 2,
    scores (-8) 4 4 0 8 4 (-12) 0 0 (-4) 4 0 8 4 (-4) (-8),
    scores 4 0 (-4) (-8) (-12) (-8) (-4) 0 12 8 4 0 (-4) 0 4 8]

def entry83 : Verified where
  hats := 5
  orientation := 368
  stars := [21829, 10885, 7706, 24930, 184]
  model := model83
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

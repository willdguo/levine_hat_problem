import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-10-2035-2564-30084-30840-3`. -/
private def model12 : Model 6 where
  edge := ![(0,1), (0,1), (1,2), (4,3), (0,5), (0,1), (1,5), (1,4), (0,3), (0,4), (1,3), (1,3), (0,3), (0,3), (1,3)]
  normal := ![10, 6, 0, 0, 19, 0, 0, 0, 25, 0, 0, 19, 24, 6, 22]
  weight := ![100, 34, 90, 90, 60, 68, 82, 96, 54, 74, 76, 44, 56, 78, 46]
  coeff := ![
    scores 524 (-16) 16 (-524) 0 (-76) 76 0 0 (-100) 100 0 12 (-72) 72 (-12),
    scores 232 (-156) (-152) 636 24 148 (-120) 156 (-292) (-192) (-188) 112 (-140) 104 (-164) (-8),
    scores (-90) 90 90 (-90) (-90) 90 90 (-90) (-90) 90 90 (-90) (-90) 90 90 (-90),
    scores (-444) 20 (-44) (-68) 184 240 88 24 264 (-200) (-136) (-112) (-4) (-60) 92 156,
    scores (-80) (-80) 68 68 (-260) (-260) (-112) (-112) 260 260 112 112 80 80 (-68) (-68),
    scores (-142) 142 22 (-22) 142 (-142) (-22) 22 (-142) 142 22 (-22) 142 (-142) (-22) 22]

def entry12 : Verified where
  hats := 6
  orientation := 64
  stars := [13107, 19687, 4, 32008, 648, 80]
  model := model12
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-2040-6677-27750-29056-407`. -/
private def model13 : Model 5 where
  edge := ![(1,0), (3,2), (3,2), (1,4), (1,3), (3,2), (1,2), (4,2), (0,2), (4,3), (0,3), (1,2), (0,2), (1,3), (0,3)]
  normal := ![2, 0, 0, 0, 7, 3, 0, 0, 1, 0, 5, 5, 3, 0, 0]
  weight := ![18, 8, 16, 18, 16, 20, 8, 14, 14, 12, 22, 16, 8, 8, 10]
  coeff := ![
    scores 36 (-36) (-28) 28 0 0 (-24) 24 (-72) 72 (-8) 8 (-36) 36 (-12) 12,
    scores 84 0 52 0 (-48) (-36) (-16) (-36) 36 (-48) 36 (-16) 0 12 0 (-20),
    scores (-104) (-12) 0 (-4) 0 28 (-8) (-12) 0 4 104 12 8 12 0 (-28),
    scores (-24) 40 (-8) (-8) 4 (-36) 28 4 80 16 (-112) 16 36 (-52) (-4) 20,
    scores 8 8 (-16) (-16) 44 44 20 20 (-44) (-44) (-20) (-20) (-8) (-8) 16 16]

def entry13 : Verified where
  hats := 5
  orientation := 922
  stars := [21761, 10329, 6630, 26166, 648]
  model := model13
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-1638-10537-20817-32384-1`. -/
private def model14 : Model 5 where
  edge := ![(1,0), (2,3), (1,0), (3,4), (3,4), (2,4), (2,4), (1,4), (0,4), (1,2), (0,2), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0]
  weight := ![1, 2, 1, 2, 1, 0, 1, 1, 2, 1, 0, 1, 0, 1, 2]
  coeff := ![
    scores 2 (-2) 0 0 (-2) 2 4 (-4) (-6) 6 0 0 (-2) 2 (-4) 4,
    scores 6 2 0 0 2 (-2) 0 0 (-2) (-6) 0 0 2 (-2) 0 0,
    scores (-1) 1 1 (-1) 3 1 (-3) (-1) 7 1 (-7) (-1) (-1) 5 1 (-5),
    scores 0 (-2) 4 2 (-4) (-2) 0 2 2 0 6 4 (-6) (-4) (-2) 0,
    scores (-7) 1 (-5) (-1) 1 1 (-1) 3 (-1) (-1) 1 (-3) 7 (-1) 5 1]

def entry14 : Verified where
  hats := 5
  orientation := 640
  stars := [21765, 10885, 26210, 6170, 504]
  model := model14
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-2891-9509-24192-28784-909`. -/
private def model15 : Model 5 where
  edge := ![(0,2), (1,3), (0,1), (4,3), (3,2), (4,1), (1,2), (4,2), (0,4), (4,2), (0,4), (3,2), (0,3), (1,2), (0,1)]
  normal := ![0, 1, 0, 0, 2, 1, 0, 0, 0, 3, 2, 0, 0, 0, 0]
  weight := ![4, 7, 7, 3, 3, 8, 4, 5, 5, 2, 6, 8, 4, 3, 3]
  coeff := ![
    scores 29 (-29) (-3) 3 15 (-15) (-5) 5 (-7) 7 (-3) 3 7 (-7) (-1) 1,
    scores (-4) 8 4 (-8) 4 20 (-4) (-20) (-4) (-4) 4 4 4 32 (-4) (-32),
    scores (-29) (-7) (-11) (-5) 7 1 (-3) 7 7 29 5 11 (-1) (-7) (-7) 3,
    scores (-3) (-1) 11 13 (-11) (-13) 3 1 (-11) (-25) 3 (-11) (-3) 11 11 25,
    scores 7 29 (-1) (-3) (-15) 7 9 7 15 (-7) (-9) (-7) (-7) (-29) 1 3]

def entry15 : Verified where
  hats := 5
  orientation := 123
  stars := [21765, 24678, 10961, 6170, 1960]
  model := model15
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-138-1906-14445-16404-32640-6`. -/
private def model16 : Model 6 where
  edge := ![(0,1), (0,1), (2,1), (4,3), (0,3), (5,3), (1,3), (4,1), (0,4), (5,1), (0,5), (1,3), (0,3), (0,3), (1,3)]
  normal := ![5, 10, 0, 0, 4, 0, 0, 7, 3, 4, 0, 0, 4, 12, 0]
  weight := ![16, 26, 42, 20, 20, 22, 22, 30, 32, 24, 26, 18, 20, 36, 38]
  coeff := ![
    scores 176 (-52) 0 (-124) 24 (-44) (-8) 28 (-52) 32 20 0 20 104 (-52) (-72),
    scores (-60) (-64) 4 72 (-216) 20 88 (-84) (-64) 84 56 (-28) 4 88 60 40,
    scores 42 (-42) (-42) 42 42 (-42) (-42) 42 42 (-42) (-42) 42 42 (-42) (-42) 42,
    scores (-196) 4 40 0 196 (-4) (-40) 0 28 (-4) (-32) 0 (-28) 4 32 0,
    scores 18 82 18 82 (-22) 42 (-22) 42 22 (-42) 22 (-42) (-18) (-82) (-18) (-82),
    scores 20 72 (-20) (-72) (-24) 28 24 (-28) 24 (-28) (-24) 28 (-20) (-72) 20 72]

def entry16 : Verified where
  hats := 6
  orientation := 218
  stars := [13587, 19143, 4, 30840, 392, 1568]
  model := model16
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-486-7701-13440-19200-24696-389`. -/
private def model17 : Model 6 where
  edge := ![(1,0), (3,2), (1,0), (3,4), (3,4), (3,5), (3,5), (1,4), (0,4), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
  weight := ![2, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 2, 0]
  coeff := ![
    scores 2 (-2) 0 0 (-2) 2 (-4) 4 (-6) 6 (-4) 4 (-2) 2 0 0,
    scores 6 2 0 (-4) 2 (-2) 4 0 (-2) (-6) 4 0 2 (-2) 0 (-4),
    scores (-4) (-4) 4 4 0 0 0 0 0 0 0 0 (-4) (-4) 4 4,
    scores 4 4 (-4) 0 0 0 0 (-4) 8 0 0 (-4) (-4) 4 (-4) 0,
    scores (-4) 0 (-4) 0 0 0 0 0 0 0 0 0 4 0 4 0,
    scores (-4) 0 4 0 0 0 0 0 0 0 0 0 4 0 (-4) 0]

def entry17 : Verified where
  hats := 6
  orientation := 896
  stars := [21765, 10885, 24578, 6266, 408, 1632]
  model := model17
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-888-6293-25702-32640-8`. -/
private def model18 : Model 5 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (0,2), (4,3), (0,3), (1,4), (0,3), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
  weight := ![2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 2, 0, 2]
  coeff := ![
    scores 16 (-16) 0 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 4 12 4 4 0 8 0 0 (-12) (-4) (-4) (-4) (-8) 0 0 0,
    scores (-14) (-2) (-2) 2 2 (-2) 14 2 2 (-2) (-2) 2 2 (-2) (-2) 2,
    scores (-8) 4 4 0 8 4 (-12) 0 0 (-4) 4 0 8 4 (-4) (-8),
    scores 2 2 (-6) (-6) (-10) (-10) (-2) (-2) 10 10 2 2 (-2) (-2) 6 6]

def entry18 : Verified where
  hats := 5
  orientation := 336
  stars := [21845, 10885, 7706, 24930, 168]
  model := model18
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-1016-7445-25190-31872-15`. -/
private def model19 : Model 5 where
  edge := ![(0,1), (3,2), (3,1), (4,2), (0,2), (4,3), (0,3), (0,4), (1,3), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![3, 3, 1, 0, 1, 0, 0, 0, 3, 6, 0, 3, 0, 0, 0]
  weight := ![8, 10, 16, 4, 10, 14, 18, 12, 14, 10, 10, 10, 10, 8, 6]
  coeff := ![
    scores 76 4 4 4 (-16) 24 16 (-16) (-4) (-76) (-4) (-4) (-24) 16 16 (-16),
    scores 16 (-16) 16 (-16) (-16) 16 8 (-8) (-64) 64 0 0 (-32) 32 8 (-8),
    scores (-64) (-4) (-4) 16 4 (-16) 64 4 16 (-4) (-4) 16 4 (-16) (-16) 4,
    scores (-34) 10 6 18 58 6 (-86) 22 22 (-14) 6 (-14) 58 (-26) (-30) (-2),
    scores 6 6 (-22) (-22) (-30) (-30) (-2) (-2) 30 30 2 2 (-6) (-6) 22 22]

def entry19 : Verified where
  hats := 5
  orientation := 464
  stars := [10961, 21765, 7706, 24934, 168]
  model := model19
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-1016-7445-26214-30848-15`. -/
private def model20 : Model 5 where
  edge := ![(0,1), (3,2), (3,2), (4,3), (0,3), (4,2), (0,2), (0,4), (1,3), (0,2), (1,2), (0,3), (1,3), (0,2), (1,2)]
  normal := ![1, 0, 0, 0, 1, 0, 2, 0, 0, 0, 0, 1, 0, 1, 2]
  weight := ![6, 5, 3, 7, 3, 2, 6, 4, 6, 3, 5, 3, 3, 4, 4]
  coeff := ![
    scores 29 (-1) 3 (-3) (-3) 3 11 (-7) 1 (-29) 3 (-3) (-3) 3 7 (-11),
    scores 12 (-12) (-6) 6 (-2) 2 (-4) 4 (-24) 24 (-6) 6 (-10) 10 (-8) 8,
    scores (-32) 4 32 (-4) 0 (-4) 0 4 0 0 0 0 0 (-8) 0 8,
    scores (-14) 4 (-30) 0 18 12 2 8 10 (-8) (-6) (-12) 18 0 2 (-4),
    scores 5 5 1 1 (-13) (-13) (-9) (-9) 13 13 9 9 (-5) (-5) (-1) (-1)]

def entry20 : Verified where
  hats := 5
  orientation := 464
  stars := [10961, 21761, 26214, 6430, 168]
  model := model20
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-1830-10945-21825-30776-57`. -/
private def model21 : Model 5 where
  edge := ![(1,0), (2,3), (1,0), (2,4), (2,4), (3,4), (3,4), (1,4), (0,3), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 2, 0, 0, 1, 0, 0, 1, 1, 0, 1, 1, 0, 0]
  weight := ![4, 4, 4, 3, 5, 5, 3, 4, 4, 6, 2, 3, 5, 3, 1]
  coeff := ![
    scores 4 (-4) 6 (-6) (-8) 8 (-2) 2 (-20) 20 (-6) 6 (-8) 8 2 (-2),
    scores 24 8 (-2) (-2) 12 (-4) (-2) (-2) (-8) (-24) 2 2 4 (-12) 2 2,
    scores (-4) 0 4 0 (-4) 0 4 0 28 4 4 (-12) (-4) 12 (-28) (-4),
    scores (-4) 0 (-4) 8 (-12) 0 4 8 12 (-4) (-4) (-4) (-12) (-12) 20 4,
    scores (-20) (-4) (-4) 0 12 (-4) (-4) (-8) (-12) 4 4 8 20 4 4 0]

def entry21 : Verified where
  hats := 5
  orientation := 640
  stars := [21765, 10885, 7706, 24930, 248]
  model := model21
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `139-1016-7189-26214-30976-143`. -/
private def model22 : Model 5 where
  edge := ![(0,1), (3,2), (4,2), (3,4), (0,3), (4,2), (0,2), (1,4), (0,4), (1,2), (0,2), (1,4), (0,3), (1,2), (0,2)]
  normal := ![0, 0, 0, 17, 0, 5, 0, 0, 5, 0, 17, 24, 2, 0, 8]
  weight := ![32, 30, 12, 56, 68, 60, 54, 56, 24, 36, 54, 44, 32, 30, 36]
  coeff := ![
    scores 300 (-300) 12 (-12) (-80) 80 (-8) 8 8 (-8) 80 (-80) (-100) 100 44 (-44),
    scores 134 198 2 66 (-14) 50 (-26) 38 (-198) (-134) (-66) (-2) (-50) 14 (-38) 26,
    scores (-312) 0 312 0 48 0 (-48) 0 0 (-48) 0 48 96 (-24) (-96) 24,
    scores (-14) 186 (-74) 126 74 (-126) 14 (-186) 50 122 (-10) 62 10 (-62) (-50) (-122),
    scores (-108) (-84) (-252) (-180) (-28) (-4) 68 140 140 68 (-4) (-28) 44 (-28) 140 116]

def entry22 : Verified where
  hats := 5
  orientation := 400
  stars := [21841, 10881, 26214, 4122, 2476]
  model := model22
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-138-551-1364-30840-32640-3`. -/
private def model23 : Model 6 where
  edge := ![(1,0), (1,2), (1,3), (4,5), (4,5), (4,5), (4,5), (2,5), (0,5), (1,5), (0,5), (2,4), (0,4), (1,4), (0,4)]
  normal := ![1, 0, 1, 0, 0, 1, 1, 0, 1, 1, 0, 0, 0, 0, 0]
  weight := ![4, 4, 4, 2, 4, 2, 4, 2, 4, 4, 2, 4, 4, 2, 2]
  coeff := ![
    scores 8 (-8) 0 0 (-4) 4 (-4) 4 (-16) 16 (-8) 8 (-4) 4 (-4) 4,
    scores 18 2 (-10) (-10) 14 (-2) (-6) (-6) 6 (-10) 2 2 10 (-6) (-2) (-2),
    scores 2 2 10 10 (-6) (-6) 2 2 (-10) (-10) (-2) (-2) (-2) (-2) 6 6,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores 0 (-4) (-4) 0 0 4 4 0 24 (-4) 4 0 (-24) 4 (-4) 0,
    scores (-24) 4 0 4 0 (-4) 0 4 0 4 0 (-4) 24 (-4) 0 (-4)]

def entry23 : Verified where
  hats := 6
  orientation := 512
  stars := [21761, 8711, 2178, 4, 30840, 2040]
  model := model23
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

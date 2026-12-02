import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-10-84-1965-2560-8320-21760-30834-13`. -/
private def model156 : Model 8 where
  edge := ![(1,0), (2,0), (3,2), (1,2), (2,4), (1,0), (0,4), (2,5), (0,6), (0,5), (2,6), (2,7), (0,5), (0,7), (2,5)]
  normal := ![2, 0, 0, 2, 1, 0, 0, 0, 2, 0, 0, 2, 1, 0, 0]
  weight := ![6, 0, 6, 6, 8, 6, 8, 5, 5, 5, 5, 5, 5, 5, 5]
  coeff := ![
    scores 16 (-8) (-8) 0 (-8) 20 (-4) (-8) (-24) (-8) (-8) 40 (-8) 20 (-4) (-8),
    scores 18 6 6 (-6) (-6) (-18) 6 (-6) 18 6 6 (-6) (-6) (-18) 6 (-6),
    scores 16 (-8) 8 0 (-8) 20 4 8 (-24) (-8) 8 (-40) (-8) 20 4 8,
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0,
    scores (-20) 0 0 0 0 (-20) 0 0 20 0 0 0 0 20 0 0,
    scores (-10) 10 0 0 (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0,
    scores (-10) (-10) 0 0 10 10 0 0 10 10 0 0 (-10) (-10) 0 0]

def entry156 : Verified where
  hats := 8
  orientation := 912
  stars := [13155, 41, 19614, 4, 80, 21120, 1280, 10240]
  model := model156
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-85-2560-8320-11558-21240-21760-1`. -/
private def model157 : Model 8 where
  edge := ![(0,1), (1,2), (0,3), (2,4), (2,5), (1,4), (1,5), (2,4), (2,6), (1,4), (1,6), (2,7), (0,1), (1,7), (0,2)]
  normal := ![1, 0, 0, 3, 3, 0, 0, 3, 3, 0, 0, 1, 1, 0, 0]
  weight := ![8, 0, 8, 8, 8, 8, 8, 8, 8, 8, 8, 12, 8, 12, 8]
  coeff := ![
    scores 32 (-32) 0 0 0 0 0 0 0 0 0 0 32 (-32) 0 0,
    scores 28 28 (-60) 4 (-12) (-12) 12 12 (-12) (-12) 12 12 (-36) 28 4 4,
    scores 36 20 52 4 (-4) (-20) (-20) (-4) (-4) (-20) (-20) (-4) (-28) 20 (-12) 4,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores (-32) (-32) 0 0 0 0 0 0 0 0 0 0 32 32 0 0,
    scores (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0,
    scores (-24) (-24) 0 0 24 24 0 0 24 24 0 0 (-24) (-24) 0 0]

def entry157 : Verified where
  hats := 8
  orientation := 0
  stars := [20485, 13923, 18842, 4, 680, 80, 1280, 10240]
  model := model157
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-85-2560-8320-11564-21234-21760-11`. -/
private def model158 : Model 8 where
  edge := ![(0,1), (2,1), (0,3), (4,2), (2,5), (4,1), (1,5), (4,2), (2,6), (4,1), (1,6), (1,7), (0,1), (2,7), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 16 (-16) 0 0 0 0 0 0 0 0 0 0 16 (-16) 0 0,
    scores (-4) (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) 28 (-4) (-4),
    scores 0 (-8) 0 (-24) 0 (-8) 0 8 0 (-8) 0 8 0 24 0 8,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores 16 16 0 0 0 0 0 0 0 0 0 0 (-16) (-16) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores (-8) (-8) 0 0 8 8 0 0 8 8 0 0 (-8) (-8) 0 0]

def entry158 : Verified where
  hats := 8
  orientation := 346
  stars := [20485, 7779, 24986, 4, 680, 80, 1280, 10240]
  model := model158
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-84-2560-8320-11559-21240-21760-0`. -/
private def model159 : Model 8 where
  edge := ![(0,1), (0,2), (3,2), (4,2), (5,2), (0,4), (0,5), (4,2), (6,2), (0,4), (0,6), (7,2), (0,1), (0,7), (1,2)]
  normal := ![1, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 0, 1, 0, 0]
  weight := ![6, 0, 6, 5, 5, 5, 5, 5, 5, 5, 5, 8, 6, 8, 6]
  coeff := ![
    scores 40 (-4) (-16) (-20) (-8) (-8) 8 8 (-8) (-8) 8 8 0 (-4) 24 (-20),
    scores (-6) 6 (-18) 18 (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 (-18) 18,
    scores (-40) 4 (-16) (-20) 8 8 8 8 8 8 8 8 0 4 24 (-20),
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores 0 0 20 20 0 0 0 0 0 0 0 0 0 0 (-20) (-20),
    scores 0 0 10 (-10) 0 0 (-10) 10 0 0 10 (-10) 0 0 (-10) 10,
    scores 0 0 10 (-10) 0 0 10 (-10) 0 0 (-10) 10 0 0 (-10) 10,
    scores 0 0 16 16 0 0 (-16) (-16) 0 0 (-16) (-16) 0 0 16 16]

def entry159 : Verified where
  hats := 8
  orientation := 237
  stars := [13923, 20481, 18846, 4, 680, 80, 1280, 10240]
  model := model159
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-200-6574-13056-19456-26197-170`. -/
private def model160 : Model 7 where
  edge := ![(0,1), (0,2), (3,2), (4,2), (5,2), (0,4), (0,5), (4,2), (6,2), (0,4), (0,6), (3,2), (0,1), (0,3), (1,2)]
  normal := ![0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0]
  weight := ![2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 4, 2]
  coeff := ![
    scores 16 0 (-8) (-8) (-4) (-4) 4 4 (-4) (-4) 4 4 0 0 8 (-8),
    scores (-2) 2 (-6) 6 (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 (-6) 6,
    scores (-16) 0 (-8) (-8) 4 4 4 4 4 4 4 4 0 0 8 (-8),
    scores 2 (-2) 6 10 2 (-2) (-10) (-6) 2 (-2) (-10) (-6) 2 (-2) 6 10,
    scores 0 0 8 8 0 0 0 0 0 0 0 0 0 0 (-8) (-8),
    scores 0 0 4 (-4) 0 0 (-4) 4 0 0 4 (-4) 0 0 (-4) 4,
    scores 0 0 4 (-4) 0 0 4 (-4) 0 0 (-4) 4 0 0 (-4) 4]

def entry160 : Verified where
  hats := 7
  orientation := 237
  stars := [13923, 20481, 18846, 10244, 680, 80, 1280]
  model := model160
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-200-6630-13056-19456-26141-157`. -/
private def model161 : Model 7 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,5), (4,1), (1,5), (4,2), (2,6), (4,1), (1,6), (1,3), (0,1), (2,3), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0]
  weight := ![4, 0, 4, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4]
  coeff := ![
    scores 12 (-12) 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) 12 (-12) 4 (-4),
    scores (-4) 0 (-4) 24 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) 24 (-4) 0,
    scores (-4) 0 4 (-24) (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) 24 4 0,
    scores (-4) (-12) (-4) 4 12 4 (-4) 4 12 4 (-4) 4 (-4) (-12) (-4) 4,
    scores 12 12 0 0 0 0 0 0 0 0 0 0 (-12) (-12) 0 0,
    scores (-6) 6 0 0 6 (-6) 0 0 (-6) 6 0 0 6 (-6) 0 0,
    scores (-6) 6 0 0 (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0]

def entry161 : Verified where
  hats := 7
  orientation := 474
  stars := [20481, 7779, 24990, 10244, 680, 80, 1280]
  model := model161
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-934-2560-5140-9344-16705-30840-901`. -/
private def model162 : Model 8 where
  edge := ![(1,0), (0,2), (3,1), (4,0), (5,2), (6,4), (0,5), (4,2), (7,0), (0,4), (2,7), (6,0), (1,2), (2,6), (0,1)]
  normal := ![2, 13, 6, 3, 4, 0, 0, 0, 2, 0, 0, 0, 2, 1, 0]
  weight := ![16, 20, 24, 10, 14, 28, 20, 5, 13, 23, 19, 9, 13, 29, 21]
  coeff := ![
    scores 36 12 (-132) 8 (-8) 132 (-12) (-36) (-8) 0 0 4 (-4) 0 0 8,
    scores (-16) 16 74 (-74) 0 0 6 (-6) 0 0 6 (-6) (-16) 16 74 (-74),
    scores (-4) 12 (-60) 32 (-8) (-100) 52 36 (-64) (-24) 72 36 (-4) 32 16 (-24),
    scores 24 (-24) (-24) 24 24 (-24) (-24) 24 24 (-24) (-24) 24 24 (-24) (-24) 24,
    scores (-36) (-36) 66 66 0 0 (-10) (-10) 0 0 10 10 36 36 (-66) (-66),
    scores (-6) 6 34 (-34) 6 (-6) (-34) 34 (-6) 6 34 (-34) 6 (-6) (-34) 34,
    scores 8 8 10 10 (-8) (-8) (-10) (-10) 48 48 (-66) (-66) (-48) (-48) 66 66,
    scores (-6) 6 32 (-32) (-6) 6 32 (-32) 6 (-6) (-32) 32 6 (-6) (-32) 32]

def entry162 : Verified where
  hats := 8
  orientation := 765
  stars := [19275, 20485, 13458, 4, 680, 80, 10272, 1280]
  model := model162
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-328-6173-13056-19584-26214-25`. -/
private def model163 : Model 7 where
  edge := ![(1,0), (0,2), (3,1), (4,0), (5,2), (6,4), (0,5), (4,2), (3,0), (0,4), (2,3), (6,0), (1,2), (2,6), (0,1)]
  normal := ![1, 7, 3, 2, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
  weight := ![7, 10, 11, 5, 6, 15, 10, 1, 6, 11, 10, 4, 7, 14, 11]
  coeff := ![
    scores 20 4 (-64) 4 (-4) 64 (-4) (-20) (-4) 0 0 0 0 0 0 4,
    scores (-8) 8 36 (-36) 0 0 0 0 0 0 0 0 (-8) 8 36 (-36),
    scores 0 6 (-28) 18 (-2) (-48) 26 20 (-32) (-14) 36 14 (-6) 16 6 (-12),
    scores 7 (-7) 5 (-5) 7 (-7) 5 (-5) 15 (-15) (-27) 27 15 (-15) (-27) 27,
    scores (-20) (-20) 32 32 0 0 (-8) (-8) 0 0 8 8 20 20 (-32) (-32),
    scores (-4) 4 16 (-16) 4 (-4) (-16) 16 (-4) 4 16 (-16) 4 (-4) (-16) 16,
    scores 5 5 3 3 (-5) (-5) (-3) (-3) 25 25 (-33) (-33) (-25) (-25) 33 33]

def entry163 : Verified where
  hats := 7
  orientation := 765
  stars := [19275, 20485, 13458, 1284, 680, 80, 10272]
  model := model163
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-935-2560-5140-9344-16704-30840-900`. -/
private def model164 : Model 8 where
  edge := ![(1,0), (0,2), (2,3), (4,0), (5,2), (6,4), (0,5), (4,2), (7,0), (0,4), (2,7), (6,0), (1,2), (2,6), (0,1)]
  normal := ![1, 2, 2, 1, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0]
  weight := ![6, 4, 6, 4, 4, 8, 4, 1, 5, 5, 5, 3, 5, 7, 5]
  coeff := ![
    scores 0 4 (-36) 4 (-4) 36 (-4) 0 (-4) 0 0 0 0 0 0 4,
    scores 6 (-6) 16 (-16) 6 (-6) (-4) 4 6 (-6) (-4) 4 6 (-6) 16 (-16),
    scores 4 0 (-24) 16 8 (-32) 8 12 (-8) (-12) 12 12 4 4 (-4) 0,
    scores (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6),
    scores (-8) (-8) 18 18 0 0 (-6) (-6) 0 0 6 6 8 8 (-18) (-18),
    scores 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0 (-8) 8,
    scores 4 4 2 2 (-4) (-4) (-2) (-2) 12 12 (-18) (-18) (-12) (-12) 18 18,
    scores 0 0 10 (-10) 0 0 10 (-10) 0 0 (-10) 10 0 0 (-10) 10]

def entry164 : Verified where
  hats := 8
  orientation := 637
  stars := [19275, 20481, 13462, 4, 680, 80, 10272, 1280]
  model := model164
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-840-6630-12296-19456-26133-413`. -/
private def model165 : Model 7 where
  edge := ![(1,0), (0,2), (2,3), (4,0), (3,2), (5,4), (0,3), (4,2), (6,0), (0,4), (2,6), (5,0), (1,2), (2,5), (0,1)]
  normal := ![3, 7, 7, 2, 11, 0, 0, 0, 2, 0, 0, 2, 3, 0, 0]
  weight := ![26, 14, 26, 18, 16, 32, 16, 7, 23, 21, 23, 15, 15, 29, 15]
  coeff := ![
    scores (-16) 20 (-148) 12 (-12) 148 (-20) 16 (-12) (-8) 0 8 (-8) 0 8 12,
    scores 26 (-26) 56 (-56) 26 (-26) (-4) 4 26 (-26) (-4) 4 26 (-26) 56 (-56),
    scores 26 (-10) (-102) 58 30 (-130) 18 54 (-34) (-38) 46 54 26 18 (-10) (-6),
    scores (-26) 26 58 (-58) (-26) 26 (-6) 6 (-26) 26 58 (-58) (-26) 26 (-6) 6,
    scores (-28) (-28) 78 78 0 0 (-22) (-22) 0 0 22 22 28 28 (-78) (-78),
    scores 18 18 12 12 (-18) (-18) (-12) (-12) 46 46 (-76) (-76) (-46) (-46) 76 76,
    scores 0 0 46 (-46) 0 0 46 (-46) 0 0 (-46) 46 0 0 (-46) 46]

def entry165 : Verified where
  hats := 7
  orientation := 637
  stars := [19275, 20481, 13462, 84, 680, 10272, 1280]
  model := model165
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-328-10798-13440-19200-21589-298`. -/
private def model166 : Model 7 where
  edge := ![(0,1), (2,1), (0,3), (4,2), (2,5), (4,6), (1,5), (4,2), (2,3), (4,1), (1,3), (1,6), (0,1), (2,6), (0,2)]
  normal := ![1, 0, 0, 2, 2, 0, 0, 0, 0, 7, 3, 0, 1, 0, 0]
  weight := ![7, 10, 11, 5, 6, 15, 10, 11, 10, 1, 6, 14, 11, 4, 7]
  coeff := ![
    scores 36 (-36) 0 0 0 0 (-8) 8 0 0 (-8) 8 36 (-36) 0 0,
    scores 1 5 (-9) 59 (-25) (-25) 5 (-11) (-15) (-31) (-5) (-5) (-29) 39 21 25,
    scores 7 (-11) (-7) (-53) 11 (-11) (-15) (-9) 15 9 (-11) 11 7 53 (-7) 11,
    scores (-27) 27 7 (-7) (-27) 27 7 (-7) 5 (-5) 15 (-15) 5 (-5) 15 (-15),
    scores 32 32 0 0 (-8) (-8) 20 20 8 8 (-20) (-20) (-32) (-32) 0 0,
    scores (-16) 16 4 (-4) 16 (-16) (-4) 4 (-16) 16 4 (-4) 16 (-16) (-4) 4,
    scores (-33) (-33) 5 5 33 33 (-5) (-5) 3 3 25 25 (-3) (-3) (-25) (-25)]

def entry166 : Verified where
  hats := 7
  orientation := 330
  stars := [20485, 7747, 24986, 1284, 680, 80, 10272]
  model := model166
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-947-2560-5140-12416-16704-27756-2458`. -/
private def model167 : Model 8 where
  edge := ![(1,0), (0,2), (2,3), (0,4), (5,0), (4,6), (2,5), (2,4), (7,2), (4,0), (0,7), (6,0), (1,2), (2,6), (0,1)]
  normal := ![1, 1, 1, 1, 2, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
  weight := ![6, 2, 6, 4, 4, 6, 4, 2, 4, 4, 4, 4, 4, 6, 4]
  coeff := ![
    scores (-4) 0 (-16) 20 (-4) 0 0 4 (-4) 32 0 4 (-4) 0 (-16) (-12),
    scores 6 (-6) 14 (-14) 6 (-6) (-2) 2 6 (-6) (-2) 2 6 (-6) 14 (-14),
    scores 8 4 (-20) 16 (-4) (-8) 8 12 8 (-28) 4 8 4 0 (-8) (-4),
    scores (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6),
    scores 4 4 (-16) (-16) 0 0 4 4 0 0 (-4) (-4) (-4) (-4) 16 16,
    scores 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0 (-8) 8,
    scores (-8) (-8) 16 16 8 8 (-16) (-16) (-4) (-4) (-4) (-4) 4 4 4 4,
    scores 0 0 8 (-8) 0 0 8 (-8) 0 0 (-8) 8 0 0 (-8) 8]

def entry167 : Verified where
  hats := 8
  orientation := 551
  stars := [19995, 20481, 12742, 4, 680, 80, 10272, 1280]
  model := model167
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

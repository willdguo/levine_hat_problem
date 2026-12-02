import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-176-328-6318-13056-19456-26197-170`. -/
private def model168 : Model 7 where
  edge := ![(1,0), (0,2), (2,3), (0,4), (5,0), (4,6), (2,5), (2,4), (3,2), (4,0), (0,3), (6,0), (1,2), (2,6), (0,1)]
  normal := ![2, 5, 5, 5, 5, 0, 0, 0, 5, 0, 0, 0, 2, 0, 0]
  weight := ![19, 10, 19, 12, 17, 22, 17, 7, 12, 17, 12, 15, 14, 25, 14]
  coeff := ![
    scores (-20) 0 (-58) 66 (-8) 0 10 10 (-8) 116 (-10) 10 0 0 (-58) (-50),
    scores 19 (-19) 47 (-47) 19 (-19) (-9) 9 19 (-19) (-9) 9 19 (-19) 47 (-47),
    scores 32 12 (-70) 54 (-24) (-32) 42 42 20 (-104) 18 38 8 8 (-26) (-18),
    scores (-19) 19 43 (-43) (-19) 19 43 (-43) (-19) 19 (-5) 5 (-19) 19 (-5) 5,
    scores 20 20 (-58) (-58) 0 0 10 10 0 0 (-10) (-10) (-20) (-20) 58 58,
    scores 0 0 34 (-34) 0 0 (-34) 34 0 0 34 (-34) 0 0 (-34) 34,
    scores (-32) (-32) 62 62 32 32 (-62) (-62) (-12) (-12) (-18) (-18) 12 12 18 18]

def entry168 : Verified where
  hats := 7
  orientation := 551
  stars := [19995, 20481, 12742, 1284, 680, 80, 10272]
  model := model168
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-328-10853-13440-18944-21790-30`. -/
private def model169 : Model 7 where
  edge := ![(0,1), (2,1), (3,2), (2,4), (1,5), (6,4), (2,5), (2,4), (1,3), (1,4), (2,3), (1,6), (0,1), (2,6), (0,2)]
  normal := ![2, 0, 0, 5, 5, 0, 0, 0, 5, 5, 5, 0, 2, 0, 0]
  weight := ![19, 10, 19, 12, 17, 22, 17, 17, 12, 7, 12, 25, 14, 15, 14]
  coeff := ![
    scores 47 (-47) 19 (-19) (-9) 9 19 (-19) (-9) 9 19 (-19) 47 (-47) 19 (-19),
    scores 18 26 24 32 (-38) (-18) (-32) (-12) (-42) (-42) (-8) (-8) (-54) 70 (-20) 104,
    scores 50 58 8 0 (-10) 10 20 0 (-10) (-10) 0 0 (-66) 58 8 (-116),
    scores (-5) 5 (-19) 19 (-5) 5 (-19) 19 43 (-43) (-19) 19 43 (-43) (-19) 19,
    scores (-58) (-58) 0 0 10 10 (-20) (-20) (-10) (-10) 20 20 58 58 0 0,
    scores (-34) 34 0 0 34 (-34) 0 0 (-34) 34 0 0 34 (-34) 0 0,
    scores (-18) (-18) (-32) (-32) 18 18 32 32 62 62 (-12) (-12) (-62) (-62) 12 12]

def entry169 : Verified where
  hats := 7
  orientation := 400
  stars := [20481, 6931, 25806, 1284, 680, 80, 10272]
  model := model169
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-2560-5140-8324-13107-16704-19688-288`. -/
private def model170 : Model 8 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,5), (4,6), (1,5), (4,2), (2,7), (4,1), (1,7), (1,6), (0,1), (2,6), (0,2)]
  normal := ![1, 0, 0, 1, 2, 0, 0, 0, 0, 2, 2, 0, 1, 0, 0]
  weight := ![6, 4, 6, 4, 4, 8, 4, 5, 5, 1, 5, 7, 5, 3, 5]
  coeff := ![
    scores 16 (-16) 6 (-6) (-4) 4 6 (-6) (-4) 4 6 (-6) 16 (-16) 6 (-6),
    scores 0 4 (-8) 32 (-12) (-12) (-4) 0 (-12) (-8) (-4) (-4) (-16) 24 8 12,
    scores (-4) 0 4 (-36) 0 0 0 (-4) 0 4 0 0 (-4) 36 4 0,
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores 18 18 0 0 (-6) (-6) 8 8 6 6 (-8) (-8) (-18) (-18) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-18) (-18) 4 4 18 18 (-4) (-4) 2 2 12 12 (-2) (-2) (-12) (-12),
    scores (-10) 10 0 0 (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0]

def entry170 : Verified where
  hats := 8
  orientation := 458
  stars := [20481, 7747, 24990, 4, 680, 80, 10272, 1280]
  model := model170
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-840-6549-12296-19456-26214-409`. -/
private def model171 : Model 7 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,3), (4,5), (1,3), (4,2), (2,6), (4,1), (1,6), (1,5), (0,1), (2,5), (0,2)]
  normal := ![3, 0, 0, 2, 11, 0, 0, 0, 2, 7, 7, 2, 3, 0, 0]
  weight := ![26, 14, 26, 18, 16, 32, 16, 21, 23, 7, 23, 29, 15, 15, 15]
  coeff := ![
    scores 56 (-56) 26 (-26) (-4) 4 26 (-26) (-4) 4 26 (-26) 56 (-56) 26 (-26),
    scores 6 10 (-30) 130 (-54) (-46) (-26) 10 (-54) (-18) (-26) (-18) (-58) 102 34 38,
    scores (-12) (-8) 12 (-148) (-8) 0 16 (-20) (-16) 20 8 0 (-12) 148 12 8,
    scores (-6) 6 (-26) 26 58 (-58) (-26) 26 (-6) 6 (-26) 26 58 (-58) (-26) 26,
    scores 78 78 0 0 (-22) (-22) 28 28 22 22 (-28) (-28) (-78) (-78) 0 0,
    scores (-76) (-76) 18 18 76 76 (-18) (-18) 12 12 46 46 (-12) (-12) (-46) (-46),
    scores (-46) 46 0 0 (-46) 46 0 0 46 (-46) 0 0 46 (-46) 0 0]

def entry171 : Verified where
  hats := 7
  orientation := 458
  stars := [20481, 7747, 24990, 84, 680, 10272, 1280]
  model := model171
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-998-5184-6656-8320-16660-27705-2459`. -/
private def model172 : Model 8 where
  edge := ![(0,1), (2,1), (3,2), (2,4), (1,5), (1,4), (2,5), (2,4), (1,6), (1,4), (2,6), (1,7), (0,7), (2,7), (0,2)]
  normal := ![1, 0, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 1, 0, 0]
  weight := ![4, 2, 6, 4, 4, 4, 4, 4, 4, 4, 4, 6, 6, 4, 4]
  coeff := ![
    scores 14 (-14) 6 (-6) (-6) 6 2 (-2) (-6) 6 2 (-2) 14 (-14) 6 (-6),
    scores 16 8 4 (-4) (-12) (-4) (-8) 0 (-12) (-4) (-8) 0 (-16) 8 4 28,
    scores 12 16 4 0 (-4) 0 4 0 (-4) 0 4 0 (-20) 16 4 (-32),
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores (-16) (-4) (-8) 4 16 4 8 (-4) 16 4 8 (-4) (-16) (-4) (-8) 4]

def entry172 : Verified where
  hats := 8
  orientation := 384
  stars := [20481, 2867, 25806, 4, 680, 80, 1280, 14336]
  model := model172
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-2560-3308-5140-13107-16704-24704-2198`. -/
private def model173 : Model 8 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,5), (4,1), (1,5), (4,2), (2,6), (4,1), (1,6), (1,7), (0,7), (2,7), (0,2)]
  normal := ![2, 0, 0, 2, 1, 3, 0, 2, 1, 3, 0, 0, 2, 0, 0]
  weight := ![6, 6, 12, 8, 8, 8, 8, 8, 8, 8, 8, 12, 14, 6, 8]
  coeff := ![
    scores 28 (-28) 12 (-12) (-16) 16 0 0 (-16) 16 0 0 28 (-28) 12 (-12),
    scores 0 (-20) 12 56 (-24) (-12) (-12) 0 (-24) (-12) (-12) 0 0 44 12 (-8),
    scores (-8) 0 8 (-64) (-4) 4 4 (-4) (-4) 4 4 (-4) (-8) 64 8 0,
    scores 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12,
    scores 32 32 0 0 0 0 0 0 0 0 0 0 (-32) (-32) 0 0,
    scores (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0,
    scores (-32) (-4) (-20) 8 32 4 20 (-8) 32 4 20 (-8) (-32) (-4) (-20) 8]

def entry173 : Verified where
  hats := 8
  orientation := 474
  stars := [20481, 3683, 24990, 4, 680, 80, 1280, 14336]
  model := model173
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-2248-5733-13056-19456-24990-30`. -/
private def model174 : Model 7 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,5), (4,1), (1,5), (4,2), (2,6), (4,1), (1,6), (1,3), (0,3), (2,3), (0,2)]
  normal := ![0, 0, 0, 2, 0, 3, 0, 2, 0, 3, 0, 0, 2, 0, 0]
  weight := ![2, 6, 8, 7, 5, 7, 5, 7, 5, 7, 5, 10, 12, 4, 6]
  coeff := ![
    scores 20 (-20) 8 (-8) (-16) 16 (-4) 4 (-16) 16 (-4) 4 20 (-20) 8 (-8),
    scores (-2) (-18) 18 42 (-18) (-14) (-6) (-2) (-18) (-14) (-6) (-2) 6 30 10 (-6),
    scores (-8) 0 0 (-48) 0 4 0 (-4) 0 4 0 (-4) 0 48 8 0,
    scores (-18) (-10) (-26) 14 34 (-6) 10 2 34 (-6) 10 2 (-18) (-10) (-26) 14,
    scores 28 28 0 0 0 0 0 0 0 0 0 0 (-28) (-28) 0 0,
    scores (-10) 10 0 0 10 (-10) 0 0 (-10) 10 0 0 10 (-10) 0 0,
    scores (-10) 10 0 0 (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0]

def entry174 : Verified where
  hats := 7
  orientation := 474
  stars := [20481, 3683, 24990, 14340, 680, 80, 1280]
  model := model174
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-193-2560-5140-10022-16768-30840-257`. -/
private def model175 : Model 8 where
  edge := ![(0,1), (0,2), (3,1), (2,4), (0,5), (0,4), (2,5), (2,4), (0,6), (0,4), (2,6), (7,1), (0,7), (0,2), (2,7)]
  normal := ![0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
  weight := ![4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 8, 4, 4, 4]
  coeff := ![
    scores 32 0 0 (-32) 0 0 0 0 0 0 0 0 0 0 0 0,
    scores (-16) 0 (-8) (-8) 0 16 8 8 0 16 8 8 (-16) 0 (-8) (-8),
    scores 12 (-12) 4 28 (-4) 4 4 (-4) (-4) 4 4 (-4) (-20) (-12) 4 (-4),
    scores 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores 0 16 8 8 0 (-16) (-8) (-8) 0 (-16) (-8) (-8) 0 16 8 8]

def entry175 : Verified where
  hats := 8
  orientation := 129
  stars := [13107, 2053, 25802, 4, 680, 80, 1280, 22528]
  model := model175
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-784-7437-12416-18504-26214-401`. -/
private def model176 : Model 7 where
  edge := ![(0,1), (0,2), (3,1), (2,4), (0,3), (0,4), (2,3), (2,4), (0,5), (0,4), (2,5), (6,1), (0,6), (0,2), (2,6)]
  normal := ![0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
  weight := ![4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 8, 4, 4, 4]
  coeff := ![
    scores 32 0 0 (-32) 0 0 0 0 0 0 0 0 0 0 0 0,
    scores (-16) 0 (-8) (-8) 0 16 8 8 0 16 8 8 (-16) 0 (-8) (-8),
    scores 12 (-12) 4 28 (-4) 4 4 (-4) (-4) 4 4 (-4) (-20) (-12) 4 (-4),
    scores (-4) 4 (-4) 4 12 (-12) (-4) 4 (-4) 4 (-4) 4 12 (-12) (-4) 4,
    scores (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores 0 16 8 8 0 (-16) (-8) (-8) 0 (-16) (-8) (-8) 0 16 8 8]

def entry176 : Verified where
  hats := 7
  orientation := 129
  stars := [13107, 2053, 25802, 84, 680, 1280, 22528]
  model := model176
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-38-2005-2304-9216-21120-30840-5`. -/
private def model177 : Model 8 where
  edge := ![(0,1), (0,2), (2,3), (2,4), (0,5), (0,4), (2,5), (2,4), (0,6), (0,4), (2,6), (1,7), (0,7), (0,2), (2,7)]
  normal := ![0, 0, 0, 1, 3, 3, 1, 1, 3, 3, 1, 0, 0, 0, 0]
  weight := ![8, 8, 12, 8, 8, 8, 8, 8, 8, 8, 8, 16, 8, 8, 4]
  coeff := ![
    scores 64 0 0 (-64) 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 8 24 8 24 (-24) (-8) (-24) (-8) (-24) (-8) (-24) (-8) 8 24 8 24,
    scores 32 (-32) 0 64 8 (-8) (-8) 8 8 (-8) (-8) 8 (-32) (-32) 0 0,
    scores (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12),
    scores (-32) (-32) 0 0 0 0 0 0 0 0 0 0 32 32 0 0,
    scores (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0,
    scores (-28) (-4) (-20) (-12) 28 4 20 12 28 4 20 12 (-28) (-4) (-20) (-12)]

def entry177 : Verified where
  hats := 8
  orientation := 0
  stars := [13107, 2049, 25806, 4, 680, 80, 1280, 22528]
  model := model177
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-38-2005-2304-9216-21120-30840-7`. -/
private def model178 : Model 8 where
  edge := ![(0,1), (0,2), (2,3), (2,4), (0,5), (0,4), (2,5), (2,4), (0,6), (0,4), (2,6), (7,1), (0,7), (0,2), (2,7)]
  normal := ![0, 0, 0, 1, 2, 0, 1, 1, 2, 0, 1, 0, 0, 0, 0]
  weight := ![6, 2, 4, 4, 4, 4, 4, 4, 4, 4, 4, 8, 2, 6, 4]
  coeff := ![
    scores 32 0 0 (-32) 0 (-8) 8 0 0 (-8) 8 0 0 0 0 0,
    scores (-14) (-2) (-14) (-2) 2 14 2 14 2 14 2 14 (-14) (-2) (-14) (-2),
    scores 16 (-16) 0 32 4 4 (-4) (-4) 4 4 (-4) (-4) (-16) (-16) 0 0,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores 2 14 10 6 (-2) (-14) (-10) (-6) (-2) (-14) (-10) (-6) 2 14 10 6]

def entry178 : Verified where
  hats := 8
  orientation := 1
  stars := [13107, 2049, 25806, 4, 680, 80, 1280, 22528]
  model := model178
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-13-3072-4624-6630-24960-26232-415`. -/
private def model179 : Model 7 where
  edge := ![(0,1), (0,2), (2,3), (2,4), (0,3), (0,4), (2,3), (2,4), (0,5), (0,4), (2,5), (6,1), (0,6), (0,2), (2,6)]
  normal := ![0, 0, 0, 1, 2, 1, 0, 1, 2, 1, 0, 0, 0, 0, 0]
  weight := ![4, 2, 6, 4, 4, 4, 4, 4, 4, 4, 4, 8, 4, 6, 2]
  coeff := ![
    scores 32 0 0 (-32) (-4) (-4) 4 4 (-4) (-4) 4 4 0 0 0 0,
    scores (-12) (-4) (-12) (-4) 4 12 4 12 4 12 4 12 (-12) (-4) (-12) (-4),
    scores 16 (-16) 0 32 8 0 (-8) 0 8 0 (-8) 0 (-16) (-16) 0 0,
    scores (-14) 14 6 (-6) 2 (-2) 6 (-6) (-14) 14 6 (-6) 2 (-2) 6 (-6),
    scores (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores 2 14 6 10 (-2) (-14) (-6) (-10) (-2) (-14) (-6) (-10) 2 14 6 10]

def entry179 : Verified where
  hats := 7
  orientation := 1
  stars := [13107, 2049, 25806, 84, 680, 1280, 22528]
  model := model179
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

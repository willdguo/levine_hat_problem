import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-176-4864-11565-22600-26326-2232`. -/
private def model48 : Model 6 where
  edge := ![(0,1), (0,1), (1,2), (4,3), (0,1), (0,2), (1,2), (1,4), (0,4), (0,5), (1,5), (1,3), (0,3), (0,3), (1,3)]
  normal := ![0, 7, 0, 2, 0, 13, 0, 0, 0, 1, 0, 2, 2, 19, 16]
  weight := ![18, 56, 42, 54, 36, 14, 28, 40, 22, 24, 38, 16, 34, 44, 30]
  coeff := ![
    scores 248 28 (-28) (-248) (-8) 52 (-52) 8 0 4 (-4) 0 56 68 (-68) (-56),
    scores 84 (-84) (-80) 304 8 (-72) 76 84 (-164) (-60) (-56) 56 (-56) (-104) 44 20,
    scores (-84) 56 84 (-56) 0 28 0 (-28) (-84) 56 84 (-56) 0 28 0 (-28),
    scores (-178) (-50) (-30) (-22) 178 50 30 22 70 (-58) (-78) (-86) (-70) 58 78 86,
    scores (-8) 36 (-8) 36 (-116) (-72) (-116) (-72) 116 72 116 72 8 (-36) 8 (-36),
    scores (-62) 14 62 (-14) (-62) 14 62 (-14) 62 (-14) (-62) 14 62 (-14) (-62) 14]

def entry48 : Verified where
  hats := 6
  orientation := 64
  stars := [13107, 19671, 100, 30728, 392, 1536]
  model := model48
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-157-2120-4400-26214-32640-1`. -/
private def model49 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,2), (4,3), (0,5), (0,4), (5,3), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 2, 1, 0, 0, 0]
  weight := ![4, 4, 2, 2, 4, 4, 4, 4, 4, 2, 4, 4, 2, 0, 4]
  coeff := ![
    scores 24 (-4) 8 4 0 4 0 (-4) 4 (-24) (-4) (-8) (-4) 0 4 0,
    scores 6 (-6) (-10) 10 (-6) 6 (-6) 6 (-14) 14 2 (-2) (-2) 2 (-2) 2,
    scores (-24) 0 0 0 0 0 24 0 0 0 0 8 0 (-8) 0 0,
    scores (-8) 8 0 0 8 8 (-16) 0 8 (-8) 0 0 8 8 0 (-16),
    scores 2 2 (-6) (-6) (-10) (-10) (-2) (-2) 10 10 2 2 (-2) (-2) 6 6,
    scores 0 0 8 (-8) 8 (-8) 0 0 (-8) 8 0 0 0 0 (-8) 8]

def entry49 : Verified where
  hats := 6
  orientation := 340
  stars := [10965, 21505, 7710, 24866, 168, 320]
  model := model49
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-157-2120-4400-26214-32640-24`. -/
private def model50 : Model 6 where
  edge := ![(0,1), (3,2), (2,0), (4,2), (2,0), (4,3), (0,5), (0,4), (5,3), (2,0), (1,2), (2,0), (1,2), (0,3), (1,3)]
  normal := ![21, 51, 0, 23, 17, 0, 0, 29, 0, 5, 0, 22, 2, 4, 0]
  weight := ![40, 60, 100, 68, 70, 120, 122, 62, 98, 104, 140, 74, 80, 124, 130]
  coeff := ![
    scores 0 16 (-84) 20 (-204) 20 696 32 (-16) 0 (-20) 84 (-20) 204 (-32) (-696),
    scores 310 (-310) (-230) 230 (-110) 110 (-130) 130 (-390) 390 150 (-150) 30 (-30) 50 (-50),
    scores 0 100 (-8) (-68) 8 68 0 (-100) 84 (-696) (-68) 112 68 (-112) (-84) 696,
    scores (-412) 44 216 152 336 272 (-532) (-76) 292 (-164) (-96) (-32) 24 88 172 (-284),
    scores 126 126 (-114) (-114) (-250) (-250) (-10) (-10) 250 250 10 10 (-126) (-126) 114 114,
    scores (-24) 24 220 (-220) 220 (-220) (-24) 24 (-220) 220 24 (-24) 24 (-24) (-220) 220]

def entry50 : Verified where
  hats := 6
  orientation := 503
  stars := [10965, 21505, 7710, 24866, 168, 320]
  model := model50
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2376-15744-21021-26214-2432`. -/
private def model51 : Model 6 where
  edge := ![(0,1), (3,2), (3,0), (4,2), (3,0), (4,3), (0,5), (0,4), (5,3), (2,0), (1,2), (2,0), (1,2), (0,3), (1,3)]
  normal := ![2, 4, 0, 4, 1, 0, 0, 1, 0, 0, 0, 2, 1, 0, 0]
  weight := ![4, 4, 8, 8, 8, 12, 12, 4, 6, 8, 10, 6, 8, 10, 12]
  coeff := ![
    scores 0 0 (-12) 4 (-16) 0 60 (-4) 0 0 (-4) 12 0 16 4 (-60),
    scores 26 (-26) (-18) 18 (-14) 14 (-10) 10 (-34) 34 10 (-10) 6 (-6) 2 (-2),
    scores (-16) 20 (-4) (-8) 4 8 16 (-20) (-8) (-44) (-4) 0 4 0 8 44,
    scores (-20) (-16) 24 12 32 20 (-60) 8 36 (-32) (-8) 4 0 12 (-4) (-8),
    scores 16 16 (-8) (-8) (-24) (-24) 0 0 24 24 0 0 (-16) (-16) 8 8,
    scores (-6) 6 18 (-18) 18 (-18) (-6) 6 (-18) 18 6 (-6) 6 (-6) (-18) 18]

def entry51 : Verified where
  hats := 6
  orientation := 503
  stars := [10965, 21505, 7690, 24886, 168, 320]
  model := model51
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2376-9318-21021-32640-29`. -/
private def model52 : Model 6 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (3,2), (4,3), (0,5), (0,4), (5,3), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![2, 1, 1, 0, 0, 0, 0, 0, 0, 2, 4, 3, 1, 0, 0]
  weight := ![8, 8, 6, 4, 10, 12, 8, 10, 8, 6, 10, 6, 6, 2, 8]
  coeff := ![
    scores 40 8 8 8 8 8 16 (-16) (-8) (-40) (-8) (-8) (-8) (-8) 16 (-16),
    scores 16 (-16) (-20) 20 (-12) 12 (-16) 16 (-32) 32 4 (-4) (-4) 4 0 0,
    scores (-56) 8 4 4 (-4) (-4) 56 (-8) 0 0 (-4) 12 4 (-12) 0 0,
    scores (-6) (-6) 10 2 18 26 (-54) 10 30 (-34) 6 (-2) 14 22 (-18) (-18),
    scores 6 6 (-18) (-18) (-26) (-26) (-2) (-2) 26 26 2 2 (-6) (-6) 18 18,
    scores 0 0 16 (-16) 16 (-16) 0 0 (-16) 16 0 0 0 0 (-16) 16]

def entry52 : Verified where
  hats := 6
  orientation := 500
  stars := [10945, 21505, 7710, 24886, 168, 320]
  model := model52
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-29-2022-2560-5120-24960-30840-7`. -/
private def model53 : Model 7 where
  edge := ![(1,0), (2,0), (4,3), (4,2), (3,0), (4,0), (4,5), (0,1), (5,1), (6,4), (0,2), (0,6), (2,4), (1,4), (0,4)]
  normal := ![3, 0, 3, 0, 3, 0, 3, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![12, 8, 8, 8, 8, 8, 8, 4, 16, 8, 8, 8, 8, 8, 8]
  coeff := ![
    scores (-8) 0 (-8) 64 (-8) 0 (-8) 0 (-64) 8 0 8 0 8 0 8,
    scores 0 8 (-16) (-8) (-16) (-8) 0 8 24 (-32) 40 (-16) 40 (-16) 24 (-32),
    scores 0 0 0 (-32) 0 32 0 0 0 0 (-32) 0 32 0 0 0,
    scores 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0,
    scores 0 0 0 32 0 (-32) 0 0 64 0 (-32) 0 (-32) 0 0 0,
    scores 8 (-8) 24 (-24) 24 (-24) 8 (-8) (-24) 24 (-8) 8 (-8) 8 (-24) 24,
    scores 0 0 (-16) (-16) 16 16 0 0 0 0 16 16 (-16) (-16) 0 0]

def entry53 : Verified where
  hats := 7
  orientation := 1014
  stars := [19635, 8577, 5130, 20, 29292, 320, 2560]
  model := model53
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-29-2560-5120-6630-24960-26232-414`. -/
private def model54 : Model 7 where
  edge := ![(1,0), (2,0), (3,0), (4,2), (4,3), (4,0), (4,5), (0,1), (5,1), (0,6), (0,2), (6,4), (2,4), (1,4), (0,4)]
  normal := ![5, 0, 3, 0, 3, 0, 5, 1, 0, 3, 0, 3, 0, 1, 0]
  weight := ![16, 12, 12, 12, 12, 12, 16, 8, 24, 12, 12, 12, 12, 8, 12]
  coeff := ![
    scores (-8) 0 (-8) 48 (-8) 48 (-8) 0 (-96) 8 48 8 (-48) 8 0 8,
    scores (-8) 8 (-24) (-8) (-24) (-8) (-8) 8 40 (-40) 56 (-24) 56 (-24) 40 (-40),
    scores 0 0 0 (-48) 0 48 0 0 0 0 (-48) 0 48 0 0 0,
    scores 0 0 (-24) 24 24 (-24) 0 0 0 0 (-24) 24 24 (-24) 0 0,
    scores 8 0 (-8) 0 (-8) 0 8 0 96 (-8) 0 8 (-96) 8 0 (-8),
    scores 8 (-8) 40 (-40) 40 (-40) 8 (-8) (-40) 40 (-8) 8 (-8) 8 (-40) 40,
    scores 0 0 24 24 (-24) (-24) 0 0 0 0 (-24) (-24) 24 24 0 0]

def entry54 : Verified where
  hats := 7
  orientation := 1013
  stars := [18087, 8577, 5130, 20, 30840, 320, 2560]
  model := model54
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-184-6630-13056-19464-26197-170`. -/
private def model55 : Model 6 where
  edge := ![(1,0), (2,0), (3,0), (4,2), (4,3), (4,0), (4,5), (0,1), (5,1), (0,5), (0,2), (5,4), (2,4), (1,4), (0,4)]
  normal := ![1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![2, 2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 0, 2]
  coeff := ![
    scores 0 0 0 8 0 8 0 0 (-16) 0 8 0 (-8) 0 0 0,
    scores (-4) 0 (-4) 0 (-4) 0 (-4) 0 8 (-4) 8 (-4) 8 (-4) 8 (-4),
    scores 0 0 0 (-8) 0 8 0 0 0 0 (-8) 0 8 0 0 0,
    scores 0 0 (-4) 4 4 (-4) 0 0 0 0 (-4) 4 4 (-4) 0 0,
    scores 4 0 (-4) 0 (-4) 0 4 0 16 (-4) 0 4 (-16) 4 0 (-4),
    scores 0 0 12 (-4) 4 (-12) 0 0 (-8) 8 (-4) (-4) 4 4 (-8) 8]

def entry55 : Verified where
  hats := 6
  orientation := 1013
  stars := [18087, 8577, 5130, 20, 30840, 2880]
  model := model55
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-952-7249-12416-18692-26214-401`. -/
private def model56 : Model 6 where
  edge := ![(0,1), (2,3), (0,3), (4,3), (0,3), (5,3), (0,1), (1,3), (0,5), (1,2), (0,2), (1,4), (0,4), (1,5), (0,5)]
  normal := ![0, 0, 4, 0, 4, 0, 4, 0, 0, 5, 3, 5, 3, 0, 0]
  weight := ![18, 16, 12, 16, 12, 24, 14, 16, 22, 16, 12, 16, 12, 8, 10]
  coeff := ![
    scores 112 (-112) 16 (-16) 16 (-16) 16 (-16) 0 0 (-8) 8 (-8) 8 0 0,
    scores 24 88 4 12 4 12 (-40) 24 (-88) (-24) (-12) (-4) (-12) (-4) (-24) 40,
    scores (-12) 12 12 (-12) (-12) 12 12 (-12) 44 20 (-44) (-20) 44 20 (-44) (-20),
    scores (-96) (-48) 8 8 8 8 16 (-32) (-64) (-16) 40 40 40 40 48 0,
    scores (-12) 12 (-12) 12 12 (-12) 12 (-12) 44 20 44 20 (-44) (-20) (-44) (-20),
    scores (-16) 48 (-28) (-4) (-28) (-4) (-16) 48 64 0 (-20) (-44) (-20) (-44) 64 0]

def entry56 : Verified where
  hats := 6
  orientation := 80
  stars := [21845, 10945, 1538, 190, 6152, 24864]
  model := model56
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-816-6336-11272-20893-26214-0`. -/
private def model57 : Model 6 where
  edge := ![(1,2), (0,3), (0,4), (1,5), (1,4), (0,1), (0,2), (3,5), (1,2), (0,5), (0,3), (1,3), (1,5), (0,1), (0,2)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0]
  weight := ![2, 2, 2, 0, 2, 2, 2, 4, 2, 2, 2, 4, 2, 2, 2]
  coeff := ![
    scores 16 0 (-16) 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 8 (-8) 16 0 0 0 (-8) (-8) (-4) (-4) (-4) (-4) 4 4 4 4,
    scores (-8) 8 0 0 0 0 (-8) 8 0 0 0 0 0 0 0 0,
    scores (-4) 0 4 0 4 8 12 8 0 (-4) 0 4 (-8) (-12) (-8) (-4),
    scores (-4) 4 0 0 0 0 4 (-4) (-4) 4 0 0 0 0 4 (-4),
    scores (-8) (-4) (-4) 0 (-4) (-8) 0 (-4) 8 4 4 0 4 8 0 4]

def entry57 : Verified where
  hats := 6
  orientation := 0
  stars := [26214, 14649, 16705, 3202, 20, 4744]
  model := model57
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2368-15752-21021-26214-2432`. -/
private def model58 : Model 6 where
  edge := ![(0,1), (0,2), (3,2), (1,4), (0,3), (0,2), (1,2), (0,1), (5,2), (1,2), (0,2), (0,4), (1,4), (1,5), (0,5)]
  normal := ![0, 0, 2, 0, 2, 1, 0, 2, 0, 1, 0, 1, 0, 0, 0]
  weight := ![4, 4, 4, 4, 4, 6, 2, 4, 8, 6, 6, 6, 6, 6, 2]
  coeff := ![
    scores 36 4 0 0 0 (-8) (-4) 4 0 0 (-4) (-36) (-4) 4 8 0,
    scores 16 8 (-12) (-12) (-20) 4 (-16) 0 (-12) 4 8 32 0 0 4 (-4),
    scores (-36) 4 20 12 (-20) 12 4 4 4 (-12) 12 (-4) 20 (-4) (-4) (-12),
    scores 0 0 (-8) 8 8 (-8) 0 0 0 0 (-8) 8 8 (-8) 0 0,
    scores (-16) (-4) (-16) (-4) 16 4 16 4 8 (-4) 8 (-4) (-8) 4 (-8) 4,
    scores 0 (-12) 16 (-4) 16 (-4) 0 (-12) 0 12 (-16) 4 (-16) 4 0 12]

def entry58 : Verified where
  hats := 6
  orientation := 132
  stars := [19635, 13001, 1894, 20, 6152, 24832]
  model := model58
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `30-941-11904-21825-30834-12`. -/
private def model59 : Model 5 where
  edge := ![(0,1), (1,2), (3,2), (1,4), (3,4), (4,2), (0,2), (1,4), (0,4), (4,3), (0,2), (2,3), (0,4), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 0, 1, 3, 2, 0, 0, 0, 0, 0, 0, 0]
  weight := ![4, 4, 2, 4, 2, 0, 4, 2, 6, 6, 4, 6, 4, 2, 6]
  coeff := ![
    scores 28 (-28) 0 0 0 0 12 (-12) (-12) 12 0 0 0 0 4 (-4),
    scores 8 16 (-4) 4 (-4) 4 (-8) 0 0 8 (-4) 4 (-4) 4 (-16) (-8),
    scores (-16) 16 28 (-4) (-4) (-12) (-8) 0 (-4) (-12) (-8) 0 0 0 12 12,
    scores (-8) (-16) 0 0 0 0 8 16 16 8 0 0 0 0 (-16) (-8),
    scores (-12) 12 (-24) 0 8 8 (-4) (-4) 0 (-16) 12 (-4) 4 (-4) 16 8]

def entry59 : Verified where
  hats := 5
  orientation := 146
  stars := [21825, 8331, 27750, 2580, 5048]
  model := model59
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

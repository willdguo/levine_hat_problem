import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-138-1364-10360-21031-32640-39`. -/
private def model24 : Model 6 where
  edge := ![(1,0), (1,2), (1,3), (5,4), (1,4), (5,4), (1,4), (2,4), (0,4), (1,4), (0,4), (2,5), (0,5), (1,5), (0,5)]
  normal := ![7, 5, 15, 0, 0, 19, 39, 0, 0, 33, 23, 0, 2, 0, 0]
  weight := ![86, 134, 66, 60, 64, 78, 84, 58, 94, 80, 54, 114, 76, 20, 76]
  coeff := ![
    scores 214 (-214) (-46) 46 (-90) 90 (-46) 46 (-386) 386 (-126) 126 (-82) 82 (-126) 126,
    scores 534 (-66) (-234) (-234) 198 190 (-154) (-234) 334 (-266) (-34) (-34) 78 70 (-34) (-114),
    scores 38 38 306 306 (-190) (-190) 78 78 (-306) (-306) (-38) (-38) (-78) (-78) 190 190,
    scores (-66) 66 66 (-66) (-66) 66 66 (-66) (-66) 66 66 (-66) (-66) 66 66 (-66),
    scores (-572) 20 20 60 0 0 (-56) 64 0 0 56 (-64) 572 (-20) (-20) (-60),
    scores (-148) 156 (-112) (-112) 148 (-156) 112 112 424 120 76 76 (-424) (-120) (-76) (-76)]

def entry24 : Verified where
  hats := 6
  orientation := 592
  stars := [21761, 8791, 2178, 4, 2040, 30760]
  model := model24
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `139-1364-4647-26744-32640-7`. -/
private def model25 : Model 5 where
  edge := ![(0,1), (3,2), (1,2), (2,3), (2,3), (1,4), (1,4), (3,0), (3,4), (0,2), (1,2), (2,0), (2,4), (0,3), (1,3)]
  normal := ![0, 0, 10, 0, 1, 0, 0, 0, 4, 7, 30, 16, 0, 0, 25]
  weight := ![70, 72, 12, 42, 60, 64, 52, 82, 34, 30, 72, 42, 42, 40, 30]
  coeff := ![
    scores 16 (-124) (-124) (-264) 20 (-120) 40 (-100) 124 (-16) 264 124 120 (-20) 100 (-40),
    scores 160 (-32) (-300) 172 (-132) 4 (-8) 136 (-44) 172 (-96) (-32) (-216) 88 76 52,
    scores 0 (-36) 372 0 (-372) 0 0 36 36 (-120) 0 84 0 (-84) (-36) 120,
    scores 16 128 12 4 360 112 76 (-52) (-76) 52 (-360) (-112) (-12) (-4) (-16) (-128),
    scores (-192) 64 40 88 124 4 (-108) (-20) (-40) (-88) 192 (-64) 108 20 (-124) (-4)]

def entry25 : Verified where
  hats := 5
  orientation := 265
  stars := [10881, 17509, 7710, 24986, 4448]
  model := model25
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `30-139-1893-7680-24960-30832-6`. -/
private def model26 : Model 6 where
  edge := ![(0,1), (3,2), (4,5), (0,1), (2,4), (0,5), (3,4), (0,3), (5,4), (0,2), (1,2), (5,2), (0,3), (1,2), (0,2)]
  normal := ![3, 0, 1, 1, 0, 3, 0, 0, 1, 0, 3, 3, 0, 1, 0]
  weight := ![8, 8, 8, 8, 16, 8, 8, 8, 8, 8, 12, 8, 8, 4, 8]
  coeff := ![
    scores 56 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) (-56) 8 (-8),
    scores 0 (-8) (-32) 8 8 0 (-8) 32 (-32) 8 0 (-8) (-8) 32 8 0,
    scores (-32) (-24) 48 (-24) (-24) 16 8 32 48 (-24) 0 8 (-24) 0 (-24) 16,
    scores 0 0 (-32) 0 0 0 0 (-32) 32 0 0 0 0 32 0 0,
    scores (-24) 24 (-24) 24 24 (-24) (-8) 8 (-8) 8 (-8) 8 40 (-40) 8 (-8),
    scores 0 0 32 0 0 0 0 (-32) (-32) 0 0 0 0 32 0 0]

def entry26 : Verified where
  hats := 6
  orientation := 261
  stars := [21161, 9225, 28178, 4290, 340, 2340]
  model := model26
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-172-4626-11648-18247-30840-128`. -/
private def model27 : Model 6 where
  edge := ![(0,1), (0,2), (3,2), (2,4), (5,0), (4,0), (2,5), (2,4), (2,0), (4,0), (1,4), (5,2), (0,1), (0,5), (1,2)]
  normal := ![8, 8, 0, 0, 5, 0, 0, 5, 1, 0, 10, 0, 1, 0, 0]
  weight := ![25, 18, 23, 6, 19, 24, 17, 17, 18, 15, 36, 21, 14, 19, 32]
  coeff := ![
    scores 0 (-4) 4 0 20 (-4) 4 (-20) 0 (-20) 20 0 152 0 0 (-152),
    scores 29 (-29) (-107) 107 (-7) 7 (-15) 15 (-79) 79 57 (-57) (-43) 43 (-35) 35,
    scores (-36) 4 76 (-36) 24 4 76 24 0 (-16) (-16) 72 (-152) 28 28 (-80),
    scores 23 (-23) (-23) 23 23 (-23) (-23) 23 23 (-23) (-23) 23 23 (-23) (-23) 23,
    scores (-20) 52 (-26) (-98) (-56) 16 34 (-38) 56 (-16) (-34) 38 20 (-52) 26 98,
    scores 4 0 76 4 (-4) 0 (-76) (-4) 0 (-4) (-4) (-76) 0 4 4 76]

def entry27 : Verified where
  hats := 6
  orientation := 183
  stars := [13107, 21505, 18894, 4, 1704, 10320]
  model := model27
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-172-4626-11648-18247-30840-0`. -/
private def model28 : Model 6 where
  edge := ![(1,0), (2,0), (2,3), (2,4), (5,0), (4,0), (2,5), (4,2), (0,2), (0,4), (1,4), (5,2), (0,1), (0,5), (1,2)]
  normal := ![5, 0, 0, 0, 9, 0, 0, 9, 0, 0, 2, 5, 0, 0, 10]
  weight := ![26, 12, 14, 24, 12, 16, 20, 26, 28, 14, 40, 20, 24, 28, 16]
  coeff := ![
    scores 28 0 0 (-28) (-20) 0 0 20 (-160) 20 (-20) 160 0 36 (-36) 0,
    scores 58 (-58) (-54) 54 74 (-74) 26 (-26) (-6) 6 106 (-106) (-22) 22 26 (-26),
    scores (-20) 0 (-80) 12 (-36) 0 (-80) (-4) 160 4 36 80 0 (-12) 20 (-80),
    scores (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14),
    scores (-36) 44 40 (-40) (-20) 60 120 40 20 (-60) (-120) (-40) 36 (-44) (-40) 40,
    scores (-16) 0 80 16 16 0 (-80) (-16) 0 16 (-16) (-80) 0 (-16) 16 80]

def entry28 : Verified where
  hats := 6
  orientation := 825
  stars := [13107, 21505, 18894, 4, 1704, 10320]
  model := model28
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-149-1894-7680-24960-30840-7`. -/
private def model29 : Model 6 where
  edge := ![(0,1), (0,2), (3,1), (2,4), (0,3), (0,4), (2,3), (0,1), (3,5), (2,1), (0,2), (0,5), (2,4), (2,5), (0,4)]
  normal := ![2, 0, 0, 0, 2, 0, 2, 2, 0, 5, 0, 2, 0, 2, 0]
  weight := ![6, 9, 11, 8, 6, 9, 11, 11, 17, 6, 8, 11, 9, 6, 8]
  coeff := ![
    scores 68 12 0 8 0 0 0 0 (-8) 0 (-12) (-68) 0 0 0 0,
    scores (-34) 0 0 (-10) (-34) 0 0 (-10) 0 34 10 0 0 34 10 0,
    scores 23 (-1) 11 (-1) (-45) 11 11 (-9) (-3) (-23) 1 57 (-11) (-23) 13 (-11),
    scores 11 (-11) 11 (-11) 45 (-45) 1 (-1) (-23) 23 (-23) 23 11 (-11) (-33) 33,
    scores (-34) 0 0 2 34 0 0 (-2) 0 (-34) 2 0 0 34 (-2) 0,
    scores (-34) 0 (-22) 12 0 34 (-12) 22 34 0 22 (-12) 0 (-34) 12 (-22)]

def entry29 : Verified where
  hats := 6
  orientation := 130
  stars := [19635, 645, 13898, 340, 20520, 10496]
  model := model29
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- The listed orientation is 2. Equal weights on normals 1, 5, 7 and 10
give 819/256 for this orientation. The catalogue key is
`1-44-656-6603-11520-20496-26214-137`. -/
private def model30 : Model 7 where
  edge := ![(0,1), (0,2), (2,3), (2,4), (0,5), (0,4), (2,5), (0,1), (5,6), (2,1), (0,2), (0,6), (2,4), (2,6), (0,4)]
  normal := ![1, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0]
  weight := ![3, 2, 3, 2, 1, 2, 3, 1, 4, 1, 2, 3, 2, 1, 2]
  coeff := ![
    scores 16 0 0 0 0 (-4) 0 (-4) 0 0 0 (-16) 4 0 4 0,
    scores (-5) 1 (-3) 3 (-5) 1 (-3) 3 (-1) 5 (-3) 3 (-1) 5 (-3) 3,
    scores 8 (-4) 0 4 (-8) 0 0 0 4 (-8) (-4) 16 0 (-8) 0 0,
    scores (-3) 3 3 (-3) (-3) 3 3 (-3) (-3) 3 3 (-3) (-3) 3 3 (-3),
    scores (-8) 0 0 0 8 0 0 0 0 (-8) 0 0 0 8 0 0,
    scores 0 0 6 (-6) 8 (-8) 2 (-2) (-8) 8 (-2) 2 0 0 (-6) 6,
    scores (-8) 0 (-6) 2 0 8 (-2) 6 8 0 6 (-2) 0 (-8) 2 (-6)]

def entry30 : Verified where
  hats := 7
  orientation := 2
  stars := [19635, 641, 13902, 4, 20520, 336, 10496]
  model := model30
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-149-2022-7680-24832-30840-134`. -/
private def model31 : Model 6 where
  edge := ![(0,1), (0,2), (2,3), (2,4), (0,3), (0,4), (2,3), (0,1), (5,3), (2,1), (0,2), (0,5), (2,4), (2,5), (0,4)]
  normal := ![1, 0, 2, 0, 2, 0, 0, 1, 0, 0, 0, 0, 0, 3, 0]
  weight := ![5, 5, 6, 5, 6, 4, 1, 4, 9, 3, 4, 3, 4, 8, 5]
  coeff := ![
    scores 36 (-4) 0 (-4) 0 4 0 0 4 0 4 (-36) 0 0 (-4) 0,
    scores (-12) (-2) (-6) 4 (-12) (-2) (-6) 4 2 12 (-4) 6 2 12 (-4) 6,
    scores 18 4 0 (-2) (-18) (-12) 0 10 (-4) (-18) 6 36 8 (-18) (-10) 0,
    scores (-22) 22 (-8) 8 (-8) 8 2 (-2) (-4) 4 10 (-10) 10 (-10) 20 (-20),
    scores (-18) 0 0 (-2) 18 0 0 2 0 (-18) (-2) 0 0 18 2 0,
    scores (-2) (-20) 14 (-4) 20 2 4 (-14) 2 20 (-14) 4 (-20) (-2) (-4) 14]

def entry31 : Verified where
  hats := 6
  orientation := 6
  stars := [19635, 641, 13902, 340, 20520, 10496]
  model := model31
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-172-4626-11648-19275-29812-2955`. -/
private def model32 : Model 6 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,5), (4,1), (1,5), (4,2), (2,1), (4,1), (0,4), (1,5), (0,1), (2,5), (0,2)]
  normal := ![12, 0, 0, 0, 10, 0, 0, 3, 0, 0, 1, 1, 0, 0, 13]
  weight := ![36, 14, 22, 24, 14, 12, 26, 18, 26, 4, 40, 14, 28, 26, 16]
  coeff := ![
    scores 120 (-120) 8 (-8) 32 (-32) (-16) 16 (-48) 48 64 (-64) 40 (-40) 88 (-88),
    scores (-80) 48 (-72) 160 (-80) 40 (-16) 0 8 (-80) 0 16 (-48) 80 0 24,
    scores 0 (-4) (-4) (-160) 0 (-12) 36 0 (-36) 0 0 12 4 160 0 4,
    scores 22 (-22) (-22) 22 22 (-22) (-22) 22 22 (-22) (-22) 22 22 (-22) (-22) 22,
    scores 18 98 66 (-14) (-54) 26 42 (-38) 54 (-26) (-42) 38 (-18) (-98) (-66) 14,
    scores (-80) 0 24 0 80 0 (-24) 0 0 80 0 (-24) 0 (-80) 0 24]

def entry32 : Verified where
  hats := 6
  orientation := 478
  stars := [21505, 7011, 24990, 4, 1704, 10320]
  model := model32
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-44-656-11520-13515-19302-20496-640`. -/
private def model33 : Model 7 where
  edge := ![(1,0), (0,2), (3,2), (2,4), (2,5), (0,4), (0,5), (1,0), (5,6), (1,2), (0,2), (2,6), (2,4), (0,6), (0,4)]
  normal := ![0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0]
  weight := ![2, 2, 2, 2, 2, 2, 0, 2, 4, 2, 2, 2, 2, 4, 2]
  coeff := ![
    scores 8 4 (-16) (-4) (-8) (-4) 0 4 (-4) 8 4 0 4 8 (-4) 0,
    scores 6 2 2 (-2) 6 2 2 (-2) (-2) (-6) 2 (-2) (-2) (-6) 2 (-2),
    scores 0 0 16 0 (-16) 0 0 0 0 0 0 0 0 0 0 0,
    scores 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2,
    scores (-8) 0 0 0 8 0 0 0 0 (-8) 0 0 0 8 0 0,
    scores 2 (-2) 2 (-2) 6 (-6) 6 (-6) (-6) 6 (-6) 6 (-2) 2 (-2) 2,
    scores (-10) (-2) (-2) 6 2 10 (-6) 2 10 2 2 (-6) (-2) (-10) 6 (-2)]

def entry33 : Verified where
  hats := 7
  orientation := 648
  stars := [25827, 641, 7710, 4, 20520, 336, 10496]
  model := model33
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-149-2040-7680-24832-30822-152`. -/
private def model34 : Model 6 where
  edge := ![(1,0), (0,2), (3,2), (2,4), (2,3), (0,4), (0,3), (1,0), (5,3), (1,2), (0,2), (2,5), (2,4), (0,5), (0,4)]
  normal := ![1, 0, 0, 0, 1, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0]
  weight := ![3, 3, 4, 2, 1, 3, 4, 2, 5, 1, 2, 4, 3, 1, 2]
  coeff := ![
    scores 10 0 (-20) 2 (-10) 4 0 (-2) 4 10 (-6) 0 (-4) 10 2 0,
    scores 6 0 4 (-2) 6 0 4 (-2) 0 (-6) 2 (-4) 0 (-6) 2 (-4),
    scores 0 4 20 0 (-20) 0 0 (-4) (-8) 0 0 0 0 0 8 0,
    scores (-6) 6 (-6) 6 4 (-4) (-12) 12 4 (-4) 4 (-4) 14 (-14) (-2) 2,
    scores (-10) 0 0 2 10 0 0 (-2) 0 (-10) 2 0 0 10 (-2) 0,
    scores 0 (-10) 2 (-8) 10 0 8 (-2) 0 10 (-2) 8 (-10) 0 (-8) 2]

def entry34 : Verified where
  hats := 6
  orientation := 652
  stars := [25827, 641, 7710, 340, 20520, 10496]
  model := model34
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-44-146-1863-11520-21120-30840-7`. -/
private def model35 : Model 7 where
  edge := ![(0,1), (0,2), (2,3), (2,1), (0,4), (0,1), (2,4), (0,5), (4,6), (2,5), (0,6), (0,6), (2,5), (2,6), (0,5)]
  normal := ![1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![2, 2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 0, 2]
  coeff := ![
    scores 16 0 0 0 0 0 0 0 0 0 0 (-16) 0 0 0 0,
    scores (-6) (-2) (-2) 2 2 6 (-2) 2 (-6) (-2) (-2) 2 2 6 (-2) 2,
    scores 10 (-6) (-2) 6 (-6) 2 (-2) (-2) 2 (-6) (-2) 14 (-6) (-6) 6 (-2),
    scores (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2),
    scores (-2) 2 6 (-6) 10 (-10) 2 (-2) (-10) 10 (-2) 2 2 (-2) (-6) 6,
    scores (-8) 0 0 0 0 (-8) 0 0 8 0 0 0 0 8 0 0,
    scores (-8) 4 (-4) 0 (-4) 8 0 4 8 (-4) 4 0 4 (-8) 0 (-4)]

def entry35 : Verified where
  hats := 7
  orientation := 64
  stars := [19635, 41, 12878, 4, 336, 21120, 11520]
  model := model35
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

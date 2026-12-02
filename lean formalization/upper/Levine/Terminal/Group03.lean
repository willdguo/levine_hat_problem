import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-44-146-1898-11520-21120-30805-42`. -/
private def model36 : Model 7 where
  edge := ![(1,0), (2,0), (3,2), (1,2), (2,4), (1,0), (0,4), (2,5), (4,6), (0,5), (2,6), (2,6), (0,5), (0,6), (2,5)]
  normal := ![16, 0, 0, 2, 2, 0, 18, 0, 5, 3, 0, 13, 2, 0, 3]
  weight := ![46, 24, 28, 40, 36, 22, 60, 26, 52, 38, 34, 30, 26, 12, 38]
  coeff := ![
    scores 44 (-36) (-84) 76 (-108) 156 (-36) (-12) (-108) (-84) (-36) 228 (-108) 52 68 (-12),
    scores 108 16 64 (-28) (-16) (-108) 28 (-64) 108 16 64 (-28) (-16) (-108) 28 (-64),
    scores 120 (-40) (-16) 0 (-8) 128 8 16 (-136) (-8) 16 (-256) 8 128 8 32,
    scores 28 (-28) (-28) 28 28 (-28) (-28) 28 28 (-28) (-28) 28 28 (-28) (-28) 28,
    scores (-44) 44 76 (-76) 148 (-148) 28 (-28) (-148) 148 (-28) 28 44 (-44) (-76) 76,
    scores (-128) 0 24 0 0 (-128) 0 24 128 0 (-24) 0 0 128 0 (-24),
    scores (-128) 44 (-36) 0 (-44) 128 0 36 128 (-44) 36 0 44 (-128) 0 (-36)]

def entry36 : Verified where
  hats := 7
  orientation := 912
  stars := [12899, 41, 19614, 4, 336, 21120, 11520]
  model := model36
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-212-11622-13440-19200-21049-185`. -/
private def model37 : Model 6 where
  edge := ![(1,0), (2,0), (3,2), (1,2), (2,3), (1,0), (0,3), (2,4), (3,5), (0,4), (2,5), (2,5), (0,4), (0,5), (2,4)]
  normal := ![4, 1, 0, 2, 1, 0, 5, 0, 3, 0, 0, 4, 1, 0, 0]
  weight := ![14, 6, 10, 13, 13, 9, 19, 8, 14, 14, 10, 11, 7, 7, 13]
  coeff := ![
    scores 18 (-6) (-32) 20 (-30) 50 (-12) (-8) (-38) (-34) (-4) 76 (-30) 22 16 (-8),
    scores 36 8 18 (-10) (-8) (-36) 10 (-18) 36 8 18 (-10) (-8) (-36) 10 (-18),
    scores 38 (-14) 0 0 (-10) 42 4 4 (-46) (-6) 8 (-84) 2 42 4 16,
    scores (-8) 8 10 (-10) 56 (-56) (-2) 2 (-36) 36 (-18) 18 28 (-28) (-30) 30,
    scores (-42) (-2) 12 0 (-2) (-42) 0 12 42 2 (-12) 0 2 42 0 (-12),
    scores (-42) 6 (-8) 0 (-6) 42 0 8 42 (-6) 8 0 6 (-42) 0 (-8)]

def entry37 : Verified where
  hats := 6
  orientation := 912
  stars := [12899, 41, 19614, 340, 21120, 11520]
  model := model37
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-44-146-10858-11520-21120-21845-42`. -/
private def model38 : Model 7 where
  edge := ![(0,1), (2,0), (2,3), (2,1), (2,4), (0,1), (0,4), (0,5), (4,6), (2,5), (2,6), (2,6), (2,5), (0,6), (0,5)]
  normal := ![1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![2, 2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 0, 2]
  coeff := ![
    scores 10 (-6) (-2) 6 (-6) 2 14 (-2) 2 (-6) (-2) (-2) (-6) (-6) 6 (-2),
    scores (-6) (-2) (-2) 2 2 6 (-2) 2 (-6) (-2) (-2) 2 2 6 (-2) 2,
    scores 16 0 0 0 0 0 (-16) 0 0 0 0 0 0 0 0 0,
    scores (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2),
    scores (-2) 2 6 (-6) 10 (-10) 2 (-2) (-10) 10 (-2) 2 2 (-2) (-6) 6,
    scores (-8) 0 0 0 0 (-8) 0 0 8 0 0 0 0 8 0 0,
    scores (-8) 4 (-4) 0 (-4) 8 0 4 8 (-4) 4 0 4 (-8) 0 (-4)]

def entry38 : Verified where
  hats := 7
  orientation := 320
  stars := [24803, 41, 7710, 4, 336, 21120, 11520]
  model := model38
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-44-146-10823-11520-21120-21880-7`. -/
private def model39 : Model 7 where
  edge := ![(1,0), (0,2), (3,2), (1,2), (0,4), (1,0), (2,4), (2,5), (4,6), (0,5), (0,6), (0,6), (0,5), (2,6), (2,5)]
  normal := ![16, 0, 0, 2, 2, 0, 18, 0, 5, 3, 0, 13, 2, 0, 3]
  weight := ![46, 24, 28, 40, 36, 22, 60, 26, 52, 38, 34, 30, 26, 12, 38]
  coeff := ![
    scores 120 20 (-28) 8 (-20) 128 (-256) 28 (-136) 4 4 8 (-52) 128 0 44,
    scores 108 16 64 (-28) (-16) (-108) 28 (-64) 108 16 64 (-28) (-16) (-108) 28 (-64),
    scores 44 (-96) (-72) 68 (-96) 156 228 (-24) (-108) (-96) (-24) (-36) (-48) 52 76 (-24),
    scores 28 (-28) (-28) 28 28 (-28) (-28) 28 28 (-28) (-28) 28 28 (-28) (-28) 28,
    scores (-44) 44 76 (-76) 148 (-148) 28 (-28) (-148) 148 (-28) 28 44 (-44) (-76) 76,
    scores (-128) 0 24 0 0 (-128) 0 24 128 0 (-24) 0 0 128 0 (-24),
    scores (-128) 44 (-36) 0 (-44) 128 0 36 128 (-44) 36 0 44 (-128) 0 (-36)]

def entry39 : Verified where
  hats := 7
  orientation := 656
  stars := [7731, 41, 24782, 4, 336, 21120, 11520]
  model := model39
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-212-1900-13440-19200-30771-51`. -/
private def model40 : Model 6 where
  edge := ![(1,0), (0,2), (3,2), (1,2), (0,3), (1,0), (2,3), (2,4), (3,5), (0,4), (0,5), (0,5), (0,4), (2,5), (2,4)]
  normal := ![17, 0, 0, 0, 2, 0, 17, 0, 6, 3, 0, 17, 2, 0, 6]
  weight := ![50, 26, 30, 44, 40, 24, 66, 34, 56, 42, 42, 28, 28, 14, 36]
  coeff := ![
    scores 132 12 (-40) 8 (-12) 140 (-280) 40 (-148) 12 16 8 (-68) 140 0 40,
    scores 118 18 70 (-30) (-18) (-118) 30 (-70) 118 18 70 (-30) (-18) (-118) 30 (-70),
    scores 50 (-94) (-70) 74 (-94) 170 250 (-14) (-118) (-118) (-38) (-38) (-62) 58 82 (-38),
    scores (-20) 20 52 (-52) 192 (-192) 0 0 (-132) 132 (-60) 60 80 (-80) (-112) 112,
    scores (-140) (-12) 16 0 (-12) (-140) 0 16 140 12 (-16) 0 12 140 0 (-16),
    scores (-140) 56 (-28) 0 (-56) 140 0 28 140 (-56) 28 0 56 (-140) 0 (-28)]

def entry40 : Verified where
  hats := 6
  orientation := 656
  stars := [7731, 41, 24782, 340, 21120, 11520]
  model := model40
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `414-742-13385-19505-31488-7`. -/
private def model41 : Model 5 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (3,2), (4,3), (0,1), (1,4), (0,4), (1,4), (0,4), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 4, 1, 0, 0, 1]
  weight := ![6, 8, 2, 2, 6, 8, 4, 6, 2, 4, 8, 4, 2, 4, 6]
  coeff := ![
    scores 28 (-28) (-8) 8 4 (-4) 8 (-8) (-8) 8 12 (-12) 0 0 12 (-12),
    scores 8 28 0 4 0 4 (-8) 12 (-28) (-8) (-4) 0 (-4) 0 (-12) 8,
    scores (-24) (-4) (-4) 8 4 (-8) 24 4 (-12) 0 8 12 (-8) (-12) 12 0,
    scores (-2) (-6) 14 (-6) 22 18 (-34) (-6) 18 (-10) (-6) (-2) 2 22 (-14) (-10),
    scores (-10) 10 (-2) (-14) (-30) (-10) 10 (-2) 30 10 (-10) 2 10 (-10) 2 14]

def entry41 : Verified where
  hats := 5
  orientation := 496
  stars := [21825, 10945, 6174, 24630, 1960]
  model := model41
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-405-2816-5248-26214-30840-1`. -/
private def model42 : Model 6 where
  edge := ![(0,1), (2,3), (0,1), (2,4), (0,1), (2,5), (0,1), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0]
  weight := ![3, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 3, 0, 1, 2]
  coeff := ![
    scores 12 (-12) 0 0 4 (-4) 4 (-4) 0 0 4 (-4) 0 0 0 0,
    scores 0 12 0 4 (-4) 0 (-4) 0 (-12) 0 (-4) 0 0 4 0 4,
    scores 3 3 (-5) (-5) 1 1 1 1 9 9 1 1 (-5) (-5) (-5) (-5),
    scores (-5) (-1) 5 1 1 (-3) (-1) 3 1 (-3) (-1) 3 (-5) (-1) 5 1,
    scores (-5) (-1) (-5) (-1) (-1) 3 (-1) 3 1 (-3) 1 (-3) 5 1 5 1,
    scores (-5) (-1) 5 1 (-1) 3 1 (-3) 1 (-3) (-1) 3 5 1 (-5) (-1)]

def entry42 : Verified where
  hats := 6
  orientation := 0
  stars := [21845, 10965, 6186, 24578, 392, 1568]
  model := model42
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-486-7701-9344-17152-30840-389`. -/
private def model43 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,2), (5,2), (0,1), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 2]
  weight := ![12, 8, 6, 8, 6, 10, 2, 8, 6, 10, 2, 0, 12, 8, 6]
  coeff := ![
    scores 52 (-52) 20 (-20) 0 0 0 0 0 0 0 0 20 (-20) 4 (-4),
    scores 12 40 (-20) 0 0 20 (-8) 20 (-40) (-12) 0 20 (-20) 0 (-20) 8,
    scores (-50) (-2) (-2) 22 22 (-2) 30 (-18) (-26) (-26) 22 (-2) (-2) 22 6 6,
    scores (-6) 6 6 (-6) 22 10 (-22) (-10) 22 10 (-22) (-10) (-6) 6 6 (-6),
    scores (-6) 6 (-6) 6 (-22) (-10) (-22) (-10) 22 10 22 10 6 (-6) 6 (-6),
    scores (-2) 2 2 (-2) (-22) (-18) 22 18 22 18 (-22) (-18) 2 (-2) (-2) 2]

def entry43 : Verified where
  hats := 6
  orientation := 336
  stars := [21845, 10945, 6206, 24578, 392, 1568]
  model := model43
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-328-7709-26214-31104-391`. -/
private def model44 : Model 6 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (0,1), (1,5), (0,5), (1,4), (0,4), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 3, 2, 1, 0, 2, 0, 0, 0, 1, 0, 3, 2, 0, 0]
  weight := ![4, 8, 8, 8, 8, 12, 8, 6, 6, 12, 8, 4, 8, 6, 6]
  coeff := ![
    scores 56 (-56) (-4) 4 (-4) 4 (-8) 8 0 0 (-4) 4 (-4) 4 0 0,
    scores 20 60 (-24) (-16) (-8) 0 20 (-4) (-36) 4 (-8) 0 (-24) (-16) 28 4,
    scores (-48) (-16) 8 8 (-8) (-8) 48 16 16 (-16) (-8) (-8) 8 8 (-16) 16,
    scores (-4) 8 4 (-8) 20 8 (-20) (-8) 20 8 (-20) (-8) (-4) 8 4 (-8),
    scores (-4) 8 (-4) 8 (-20) (-8) (-20) (-8) 20 8 20 8 4 (-8) 4 (-8),
    scores (-20) (-4) 20 4 20 4 (-20) (-4) (-20) (-4) 20 4 20 4 (-20) (-4)]

def entry44 : Verified where
  hats := 6
  orientation := 320
  stars := [21845, 10933, 7690, 24578, 392, 96]
  model := model44
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-328-6173-26214-32640-0`. -/
private def model45 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,2), (1,5), (0,5), (1,4), (0,4), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 2, 2, 1, 0, 0, 0, 0, 0, 1, 0, 2, 2, 0, 1]
  weight := ![5, 6, 5, 6, 5, 10, 7, 6, 5, 8, 5, 2, 7, 6, 5]
  coeff := ![
    scores 44 (-44) 0 0 (-4) 4 0 0 0 0 (-4) 4 0 0 4 (-4),
    scores 27 37 (-21) (-11) (-9) 1 7 17 (-17) (-7) (-9) 1 (-21) (-11) 3 13,
    scores (-44) 0 4 8 (-4) (-8) 44 0 0 (-4) (-4) (-8) 4 8 0 4,
    scores (-5) 5 5 (-5) 17 7 (-17) (-7) 17 7 (-17) (-7) (-5) 5 5 (-5),
    scores (-5) 5 (-5) 5 (-17) (-7) (-17) (-7) 17 7 17 7 5 (-5) 5 (-5),
    scores (-17) (-3) 17 3 17 3 (-17) (-3) (-17) (-3) 17 3 17 3 (-17) (-3)]

def entry45 : Verified where
  hats := 6
  orientation := 320
  stars := [21845, 10913, 7710, 24578, 392, 96]
  model := model45
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-776-6485-26214-31880-776`. -/
private def model46 : Model 6 where
  edge := ![(0,1), (2,3), (0,3), (4,3), (0,1), (1,3), (0,3), (1,4), (0,4), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 2, 3, 0, 2]
  weight := ![5, 4, 5, 9, 4, 7, 6, 7, 2, 7, 6, 2, 7, 4, 5]
  coeff := ![
    scores 40 (-40) (-4) 4 (-4) 4 (-4) 4 0 0 0 0 4 (-4) 8 (-8),
    scores 18 36 (-18) 0 0 2 8 10 (-22) (-4) (-14) 4 (-16) (-14) 4 6,
    scores (-5) 5 5 (-5) 13 3 (-13) (-3) 13 3 (-13) (-3) (-5) 5 5 (-5),
    scores (-40) (-4) 4 (-4) 22 6 14 2 (-22) (-14) 22 (-14) 4 16 (-4) 12,
    scores 0 4 0 4 (-18) (-14) (-18) (-14) 18 14 18 14 0 (-4) 0 (-4),
    scores (-13) (-1) 13 1 (-13) (-1) 13 1 13 1 (-13) (-1) 13 1 (-13) (-1)]

def entry46 : Verified where
  hats := 6
  orientation := 64
  stars := [21845, 10929, 24578, 6254, 392, 1536]
  model := model46
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-4864-11565-22600-26326-289`. -/
private def model47 : Model 6 where
  edge := ![(0,1), (0,1), (1,2), (3,4), (0,1), (0,2), (1,2), (1,4), (0,4), (0,5), (1,5), (1,3), (0,3), (0,3), (1,3)]
  normal := ![0, 1, 0, 2, 0, 5, 4, 0, 0, 1, 0, 0, 0, 5, 0]
  weight := ![4, 16, 12, 16, 12, 4, 8, 6, 10, 10, 6, 12, 8, 8, 12]
  coeff := ![
    scores 72 4 (-4) (-72) 8 20 (-20) (-8) 0 4 (-4) 0 0 20 (-20) 0,
    scores 24 (-20) (-20) 88 (-16) (-28) 20 0 (-48) (-20) (-20) 16 8 (-28) 20 24,
    scores (-24) 16 24 (-16) 0 8 0 (-8) (-24) 16 24 (-16) 0 8 0 (-8),
    scores (-24) 16 16 8 24 (-16) (-16) (-8) 56 16 16 24 (-56) (-16) (-16) (-24),
    scores (-32) (-12) (-32) (-12) 0 20 0 20 0 (-20) 0 (-20) 32 12 32 12,
    scores (-16) (-4) 16 4 (-16) (-4) 16 4 16 4 (-16) (-4) 16 4 (-16) (-4)]

def entry47 : Verified where
  hats := 6
  orientation := 0
  stars := [13107, 19671, 100, 30728, 392, 1536]
  model := model47
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-2-48-200-6429-13056-19584-26214-25`. -/
private def model132 : Model 8 where
  edge := ![(1,0), (2,3), (2,4), (3,5), (6,5), (5,2), (0,2), (5,0), (5,1), (2,7), (2,3), (7,5), (3,5), (0,2), (1,2)]
  normal := ![14, 0, 9, 0, 9, 5, 3, 0, 5, 0, 0, 0, 0, 3, 0]
  weight := ![40, 20, 36, 20, 36, 18, 22, 8, 38, 22, 28, 22, 28, 26, 20]
  coeff := ![
    scores 0 36 (-96) 28 (-96) 28 0 36 (-36) 0 (-28) 96 (-28) 96 (-36) 0,
    scores 22 (-22) (-18) 18 (-18) 18 22 (-22) 58 (-58) 98 (-98) 98 (-98) 58 (-58),
    scores 20 (-24) (-20) 24 192 (-20) (-192) 20 12 0 (-12) 0 0 (-20) 0 20,
    scores 0 0 96 (-16) (-96) 16 0 0 0 0 (-16) 96 16 (-96) 0 0,
    scores (-36) 36 36 (-36) (-36) 36 36 (-36) (-36) 36 36 (-36) (-36) 36 36 (-36),
    scores (-42) 10 (-78) (-26) 134 (-70) 170 (-34) (-34) 58 (-70) 22 (-58) 2 (-22) 38,
    scores 36 (-36) 36 (-36) (-36) 36 (-36) 36 36 (-36) 36 (-36) (-36) 36 (-36) 36,
    scores 0 0 44 44 (-44) (-44) 0 0 0 0 (-44) (-44) 44 44 0 0]

def entry132 : Verified where
  hats := 8
  orientation := 573
  stars := [8385, 16641, 26214, 5130, 4, 6584, 16, 2560]
  model := model132
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-2-48-200-6446-13056-19584-26197-42`. -/
private def model133 : Model 8 where
  edge := ![(1,0), (2,3), (4,5), (3,5), (2,6), (5,2), (0,2), (5,0), (5,1), (7,5), (2,3), (2,7), (3,5), (0,2), (1,2)]
  normal := ![2, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0, 0, 1, 0]
  weight := ![6, 4, 6, 4, 6, 2, 4, 2, 6, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 0 4 (-16) 4 (-16) 4 0 4 (-4) 0 (-4) 16 (-4) 16 (-4) 0,
    scores 4 (-4) (-4) 4 (-4) 4 4 (-4) 8 (-8) 16 (-16) 16 (-16) 8 (-8),
    scores 4 0 16 (-4) 12 0 (-32) 4 4 0 0 (-20) (-4) 16 0 4,
    scores 0 0 16 0 (-16) 0 0 0 0 0 0 16 0 (-16) 0 0,
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores (-8) 0 8 (-8) 4 (-4) 28 (-4) (-8) 8 (-8) (-16) (-12) 20 (-4) 4,
    scores (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6),
    scores 0 0 (-8) (-8) 8 8 0 0 0 0 8 8 (-8) (-8) 0 0]

def entry133 : Verified where
  hats := 8
  orientation := 542
  stars := [8385, 16641, 27762, 5130, 4, 5036, 16, 2560]
  model := model133
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-432-6685-12360-19840-26214-17`. -/
private def model134 : Model 6 where
  edge := ![(1,2), (0,3), (0,3), (1,3), (4,3), (0,1), (0,2), (1,2), (4,3), (0,5), (0,4), (1,5), (1,4), (0,2), (0,1)]
  normal := ![0, 0, 16, 0, 4, 0, 11, 16, 7, 40, 0, 0, 0, 13, 0]
  weight := ![38, 80, 64, 28, 36, 60, 58, 76, 100, 50, 20, 78, 72, 56, 40]
  coeff := ![
    scores 428 64 (-428) (-64) 0 28 0 (-28) 96 (-28) (-96) 28 52 0 (-52) 0,
    scores 192 52 392 92 36 24 (-164) (-16) (-180) (-192) (-140) 8 104 (-36) 64 (-236),
    scores (-228) (-36) 0 (-40) 0 (-40) (-228) (-36) 36 228 40 0 40 0 36 228,
    scores (-308) 92 (-20) 124 (-180) 76 108 108 (-108) (-108) 180 (-76) 20 (-124) 308 (-92),
    scores 44 (-44) 84 (-84) 116 (-116) 156 (-156) 28 (-28) (-12) 12 (-188) 188 (-228) 228,
    scores (-128) (-128) (-28) (-28) 28 28 128 128 128 128 28 28 (-28) (-28) (-128) (-128)]

def entry134 : Verified where
  hats := 6
  orientation := 36
  stars := [26214, 22697, 8385, 286, 5392, 2560]
  model := model134
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-776-6597-12312-19584-26214-281`. -/
private def model135 : Model 7 where
  edge := ![(1,2), (0,3), (0,4), (1,3), (5,4), (0,1), (0,2), (1,2), (5,3), (0,6), (0,5), (1,6), (1,5), (0,2), (0,1)]
  normal := ![7, 0, 19, 0, 0, 1, 1, 6, 1, 9, 0, 2, 0, 4, 0]
  weight := ![28, 34, 22, 8, 34, 30, 20, 22, 48, 30, 16, 18, 42, 30, 18]
  coeff := ![
    scores 200 48 (-200) (-48) 4 4 (-4) (-4) 12 (-4) (-12) 4 8 0 (-8) 0,
    scores 70 (-34) 166 (-10) 30 22 (-66) (-2) (-58) (-66) (-34) 30 70 (-34) 46 (-130),
    scores (-100) (-4) 0 16 0 16 (-100) (-4) 4 100 (-16) 0 (-16) 0 4 100,
    scores (-90) 6 (-22) 74 (-74) 22 (-6) 90 6 (-90) 74 (-22) 22 (-74) 90 (-6),
    scores (-56) 56 (-12) 12 12 (-12) 56 (-56) (-56) 56 (-12) 12 12 (-12) 56 (-56),
    scores 24 (-24) 56 (-56) 40 (-40) 72 (-72) 44 (-44) 12 (-12) (-108) 108 (-140) 140,
    scores (-48) (-48) 12 12 (-12) (-12) 48 48 48 48 (-12) (-12) 12 12 (-48) (-48)]

def entry135 : Verified where
  hats := 7
  orientation := 36
  stars := [26214, 22697, 8385, 266, 20, 5392, 2560]
  model := model135
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-777-6612-26214-31880-776`. -/
private def model136 : Model 6 where
  edge := ![(1,2), (0,2), (0,3), (1,2), (4,3), (0,1), (0,2), (1,2), (4,2), (0,5), (0,4), (1,5), (1,4), (0,2), (0,1)]
  normal := ![11, 0, 7, 0, 0, 4, 0, 1, 4, 11, 0, 0, 0, 2, 0]
  weight := ![22, 24, 32, 6, 28, 18, 26, 18, 32, 16, 16, 20, 34, 14, 14]
  coeff := ![
    scores 160 (-16) (-160) 16 16 0 (-16) 0 40 (-16) (-40) 16 8 0 (-8) 0,
    scores 68 (-16) 132 (-8) 12 8 (-52) 0 (-48) (-52) (-40) 12 56 (-28) 48 (-92),
    scores (-142) 18 (-14) 42 (-50) 6 (-82) 78 (-14) 18 58 (-14) 22 (-50) 46 78,
    scores (-60) 60 4 (-4) (-4) 4 60 (-60) (-60) 60 4 (-4) (-4) 4 60 (-60),
    scores 10 (-10) 42 (-42) 22 (-22) 54 (-54) 46 (-46) 14 (-14) (-78) 78 (-110) 110,
    scores (-36) (-36) (-4) (-4) 4 4 36 36 36 36 4 4 (-4) (-4) (-36) (-36)]

def entry136 : Verified where
  hats := 6
  orientation := 36
  stars := [26214, 22697, 8651, 20, 5392, 2560]
  model := model136
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-2564-13107-13440-16708-19704-519`. -/
private def model137 : Model 7 where
  edge := ![(1,2), (0,3), (0,4), (1,3), (1,3), (0,1), (0,2), (1,2), (5,3), (0,6), (0,5), (1,6), (1,5), (0,2), (0,1)]
  normal := ![5, 0, 6, 0, 0, 0, 1, 3, 0, 6, 0, 0, 0, 3, 0]
  weight := ![12, 16, 14, 4, 14, 12, 12, 12, 24, 10, 8, 10, 20, 12, 12]
  coeff := ![
    scores 96 4 (-96) (-4) 0 4 0 (-4) 12 0 (-12) 0 12 0 (-12) 0,
    scores 48 (-20) 96 (-20) 0 20 (-48) 20 (-12) (-48) (-12) 0 12 0 12 (-48),
    scores (-48) 0 0 0 0 0 (-48) 0 0 48 0 0 0 0 0 48,
    scores (-58) 18 (-26) 50 (-22) (-2) 10 30 (-10) (-30) 22 2 26 (-50) 58 (-18),
    scores (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14),
    scores (-4) 4 12 (-12) 36 (-36) 52 (-52) 4 (-4) (-12) 12 (-36) 36 (-52) 52,
    scores (-20) (-20) 0 0 0 0 20 20 20 20 0 0 0 0 (-20) (-20)]

def entry137 : Verified where
  hats := 7
  orientation := 4
  stars := [26214, 22713, 8385, 282, 4, 5376, 2560]
  model := model137
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-2-48-776-6613-12296-19584-26214-273`. -/
private def model138 : Model 8 where
  edge := ![(1,2), (0,3), (0,4), (1,3), (1,5), (0,1), (0,2), (1,2), (3,6), (0,7), (0,6), (1,7), (1,6), (0,2), (0,1)]
  normal := ![3, 0, 0, 0, 6, 0, 3, 1, 0, 0, 0, 6, 0, 5, 0]
  weight := ![12, 8, 14, 20, 14, 12, 12, 12, 24, 10, 16, 10, 4, 12, 12]
  coeff := ![
    scores 96 (-12) (-96) 12 0 (-12) 0 12 (-4) 0 4 0 (-4) 0 4 0,
    scores 48 12 96 12 0 (-12) (-48) (-12) 20 (-48) 20 0 (-20) 0 (-20) (-48),
    scores (-48) 0 0 0 0 0 (-48) 0 0 48 0 0 0 0 0 48,
    scores (-4) (-52) 12 (-36) 36 (-12) 52 4 (-52) (-4) (-36) 12 (-12) 36 4 52,
    scores (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14),
    scores (-14) 14 (-14) 14 14 (-14) 14 (-14) (-14) 14 (-14) 14 14 (-14) 14 (-14),
    scores (-44) 44 (-12) 12 (-36) 36 (-4) 4 44 (-44) 12 (-12) 36 (-36) 4 (-4),
    scores (-20) (-20) 0 0 0 0 20 20 20 20 0 0 0 0 (-20) (-20)]

def entry138 : Verified where
  hats := 8
  orientation := 0
  stars := [26214, 22713, 8385, 266, 4, 16, 5376, 2560]
  model := model138
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-816-2533-3614-28744-29824-816`. -/
private def model139 : Model 6 where
  edge := ![(1,2), (0,3), (3,4), (1,3), (3,4), (0,1), (0,2), (1,2), (3,4), (0,5), (0,4), (1,5), (1,4), (0,2), (0,1)]
  normal := ![4, 0, 0, 0, 7, 0, 5, 3, 2, 1, 0, 0, 0, 0, 0]
  weight := ![18, 6, 14, 12, 6, 8, 12, 6, 20, 10, 14, 18, 8, 12, 12]
  coeff := ![
    scores 74 (-2) (-74) 2 (-14) 6 14 (-6) (-22) 6 22 (-6) (-14) 14 14 (-14),
    scores 42 14 82 6 6 (-38) (-34) (-30) 2 (-42) (-6) (-2) 22 (-6) 30 (-46),
    scores (-48) 12 0 12 0 12 (-48) 12 (-12) 48 (-12) 0 (-12) 0 (-12) 48,
    scores 22 (-58) 6 (-18) 34 (-22) 18 18 (-18) (-18) (-34) 22 (-6) 18 (-22) 58,
    scores (-62) 62 (-6) 6 (-34) 34 22 (-22) 22 (-22) 22 (-22) 18 (-18) 18 (-18),
    scores (-28) (-28) (-8) (-8) 8 8 28 28 28 28 8 8 (-8) (-8) (-28) (-28)]

def entry139 : Verified where
  hats := 6
  orientation := 0
  stars := [26210, 22697, 8385, 286, 5396, 2560]
  model := model139
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-486-7701-9344-17152-30840-389`. -/
private def model140 : Model 7 where
  edge := ![(1,2), (3,1), (0,1), (5,4), (1,4), (4,1), (4,5), (4,3), (4,6), (1,4), (2,4), (5,3), (5,6), (1,5), (2,5)]
  normal := ![3, 2, 0, 0, 0, 5, 2, 0, 2, 3, 0, 0, 5, 0, 0]
  weight := ![12, 12, 20, 12, 10, 10, 12, 10, 8, 16, 10, 12, 16, 4, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 (-4) 44 (-40) (-8) 28 12 (-32) (-40) (-44) 84 0 (-32) 4 36 (-8),
    scores 10 (-10) (-34) 34 (-14) 14 (-10) 10 (-34) 34 10 (-10) (-10) 10 (-14) 14,
    scores (-10) (-10) (-34) (-34) 14 14 (-10) (-10) 34 34 10 10 10 10 (-14) (-14),
    scores (-8) (-8) 0 8 (-8) 0 88 8 8 0 (-88) (-8) 8 8 0 (-8),
    scores 12 28 68 (-12) (-12) (-28) (-68) 12 (-12) 20 (-20) 12 12 (-20) 20 (-12),
    scores (-24) 24 (-24) 24 8 (-8) 8 (-8) 24 (-24) 24 (-24) (-8) 8 (-8) 8]

def entry140 : Verified where
  hats := 7
  orientation := 345
  stars := [4, 8759, 17409, 2178, 2040, 30792, 4352]
  model := model140
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-405-2816-5248-26214-30840-1`. -/
private def model141 : Model 7 where
  edge := ![(2,1), (1,3), (1,0), (5,4), (5,4), (4,5), (4,5), (5,3), (5,6), (1,5), (2,5), (4,3), (4,6), (1,4), (2,4)]
  normal := ![2, 1, 0, 0, 0, 3, 2, 0, 1, 2, 0, 0, 3, 0, 0]
  weight := ![8, 8, 12, 8, 6, 6, 8, 6, 6, 10, 6, 8, 10, 2, 8]
  coeff := ![
    scores (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12) (-12) 12 12 (-12),
    scores 24 16 (-40) 0 20 12 (-36) 4 0 (-8) (-16) 24 4 (-4) (-20) 20,
    scores 22 (-22) (-6) 6 6 (-6) 10 (-10) (-6) 6 22 (-22) 10 (-10) 6 (-6),
    scores (-22) (-22) (-6) (-6) (-6) (-6) 10 10 6 6 22 22 (-10) (-10) 6 6,
    scores 8 0 0 (-8) (-8) 0 0 8 (-8) (-8) (-56) 8 8 8 56 (-8),
    scores (-4) 0 56 4 (-4) (-8) 0 4 4 8 0 (-4) 4 0 (-56) (-4),
    scores (-16) 16 (-16) 16 4 (-4) 4 (-4) 16 (-16) 16 (-16) (-4) 4 (-4) 4]

def entry141 : Verified where
  hats := 7
  orientation := 745
  stars := [4, 8711, 17409, 2178, 30840, 2040, 4352]
  model := model141
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-952-7253-12416-18688-26214-401`. -/
private def model142 : Model 7 where
  edge := ![(2,1), (1,3), (1,0), (4,5), (4,5), (1,4), (1,4), (5,3), (5,6), (1,5), (2,5), (4,3), (4,6), (1,4), (2,4)]
  normal := ![8, 0, 2, 0, 15, 0, 0, 0, 8, 9, 0, 0, 0, 4, 11]
  weight := ![44, 26, 44, 30, 22, 26, 36, 32, 38, 10, 34, 32, 30, 40, 12]
  coeff := ![
    scores (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44),
    scores 138 66 (-226) 22 (-66) 6 (-22) 82 38 (-34) (-126) 122 (-6) 66 (-82) 22,
    scores 90 (-90) (-2) 2 66 (-66) 22 (-22) (-2) 2 90 (-90) 22 (-22) 66 (-66),
    scores (-90) (-90) (-38) (-38) (-26) (-26) 26 26 38 38 90 90 (-26) (-26) 26 26,
    scores 0 (-8) 228 28 0 8 (-228) (-28) (-20) 44 0 (-32) 20 (-44) 0 32,
    scores (-26) 10 62 (-38) 78 26 166 (-22) (-78) (-26) (-166) 22 26 (-10) (-62) 38,
    scores (-68) 68 (-68) 68 (-8) 8 (-8) 8 68 (-68) 68 (-68) 8 (-8) 8 (-8)]

def entry142 : Verified where
  hats := 7
  orientation := 649
  stars := [4, 8807, 17409, 2178, 30840, 1944, 4352]
  model := model142
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-678-2816-9344-21845-30840-2`. -/
private def model143 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (4,5), (0,4), (4,6), (0,4), (4,2), (0,4), (4,1), (0,4), (1,6), (0,6), (1,5), (0,5)]
  normal := ![1, 5, 0, 0, 0, 5, 0, 3, 2, 3, 0, 0, 0, 3, 0]
  weight := ![3, 16, 19, 8, 11, 8, 11, 11, 10, 15, 14, 13, 12, 13, 12]
  coeff := ![
    scores 92 (-92) (-20) 20 0 0 (-20) 20 (-4) 4 (-12) 12 0 0 (-12) 12,
    scores 24 30 (-4) 2 (-28) (-22) (-4) 2 2 8 (-34) (-28) 54 60 (-34) (-28),
    scores (-27) (-27) 5 5 (-27) (-27) 5 5 (-5) (-5) 27 27 (-5) (-5) 27 27,
    scores (-19) 19 19 (-19) (-19) 19 19 (-19) (-19) 19 19 (-19) (-19) 19 19 (-19),
    scores (-4) 88 0 (-8) 8 12 0 (-8) (-8) (-12) 0 8 4 (-88) 0 8,
    scores (-33) (-9) 17 (-7) 33 9 (-17) 7 17 (-7) (-33) (-9) (-17) 7 33 9,
    scores (-33) (-9) (-17) 7 33 9 17 (-7) 17 (-7) 33 9 (-17) 7 (-33) (-9)]

def entry143 : Verified where
  hats := 7
  orientation := 10
  stars := [21845, 10755, 130, 4, 2040, 24584, 6176]
  model := model143
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

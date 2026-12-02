import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `1-10-20-192-2560-5120-10023-16768-30840-384`. -/
private def model312 : Model 9 where
  edge := ![(2,3), (0,4), (0,3), (5,3), (6,3), (0,1), (0,7), (1,3), (7,3), (0,5), (0,8), (4,3), (1,8), (0,3), (0,2)]
  normal := ![3, 0, 3, 3, 0, 3, 0, 1, 0, 1, 0, 0, 1, 0, 1]
  weight := ![8, 8, 8, 8, 12, 8, 8, 4, 8, 8, 8, 8, 16, 8, 8]
  coeff := ![
    scores 64 0 (-64) 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 12 (-20) 28 (-4) (-4) 28 (-20) 12 (-28) 4 (-12) 20 20 (-12) 4 (-28),
    scores 0 0 16 (-16) 16 (-16) 0 0 16 (-16) 0 0 0 0 16 (-16),
    scores (-64) 8 (-32) 8 8 32 8 0 (-8) 32 (-8) 0 0 (-8) 32 (-8),
    scores 0 0 16 16 (-16) (-16) 0 0 (-16) (-16) 0 0 0 0 16 16,
    scores 0 0 16 16 (-16) (-16) 0 0 16 16 0 0 0 0 (-16) (-16),
    scores 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12,
    scores 0 0 16 (-16) 16 (-16) 0 0 (-16) 16 0 0 0 0 (-16) 16,
    scores (-24) 24 (-8) 8 8 (-8) 24 (-24) 24 (-24) 8 (-8) (-8) 8 (-24) 24]

def entry312 : Verified where
  hats := 9
  orientation := 101
  stars := [26214, 4256, 16385, 10653, 2050, 520, 16, 320, 5120]
  model := model312
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-20-192-2560-5120-10023-16768-30840-256`. -/
private def model313 : Model 9 where
  edge := ![(3,2), (0,4), (0,3), (3,5), (3,6), (0,1), (0,7), (3,1), (3,7), (0,5), (0,8), (3,4), (1,8), (0,3), (0,2)]
  normal := ![3, 0, 0, 0, 0, 3, 0, 2, 0, 3, 0, 0, 3, 0, 2]
  weight := ![8, 8, 12, 8, 6, 6, 8, 10, 8, 8, 10, 8, 16, 4, 8]
  coeff := ![
    scores 64 (-12) (-64) 12 12 0 (-12) 0 4 0 (-4) 0 0 (-4) 0 4,
    scores 0 (-32) 12 (-20) (-20) 12 (-32) 0 (-12) 20 0 32 32 0 20 (-12),
    scores (-16) 16 0 0 0 0 (-16) 16 0 0 (-16) 16 (-16) 16 0 0,
    scores 32 12 64 (-4) (-4) 0 12 (-32) (-12) 0 4 (-32) (-32) 4 0 (-12),
    scores (-16) (-16) 0 0 0 0 16 16 0 0 16 16 (-16) (-16) 0 0,
    scores (-16) (-16) 0 0 0 0 16 16 0 0 (-16) (-16) 16 16 0 0,
    scores (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6),
    scores (-16) 16 0 0 0 0 (-16) 16 0 0 16 (-16) 16 (-16) 0 0,
    scores (-26) 26 (-6) 6 6 (-6) 26 (-26) 26 (-26) 6 (-6) (-6) 6 (-26) 26]

def entry313 : Verified where
  hats := 9
  orientation := 520
  stars := [26214, 4256, 16385, 10653, 2050, 520, 16, 320, 5120]
  model := model313
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-20-192-7680-10023-16768-30840-384`. -/
private def model314 : Model 8 where
  edge := ![(2,3), (0,4), (0,3), (5,3), (6,3), (0,1), (0,4), (1,3), (4,3), (0,5), (0,7), (4,3), (1,7), (0,3), (0,2)]
  normal := ![1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![2, 2, 2, 2, 4, 2, 2, 0, 2, 2, 2, 2, 4, 2, 2]
  coeff := ![
    scores 16 0 (-16) 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 2 (-6) 6 (-2) (-2) 6 (-6) 2 (-6) 2 (-2) 6 6 (-2) 2 (-6),
    scores 0 0 4 (-4) 4 (-4) 0 0 4 (-4) 0 0 0 0 4 (-4),
    scores (-16) 4 (-8) 4 4 8 4 0 (-4) 8 (-4) 0 0 (-4) 8 (-4),
    scores 0 0 8 0 0 (-8) 0 0 (-8) 0 0 0 0 0 0 8,
    scores 0 0 4 4 (-4) (-4) 0 0 4 4 0 0 0 0 (-4) (-4),
    scores 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4,
    scores (-6) 6 (-2) 2 2 (-2) 6 (-6) 6 (-6) 2 (-2) (-2) 2 (-6) 6]

def entry314 : Verified where
  hats := 8
  orientation := 101
  stars := [26214, 4256, 16385, 10653, 2370, 520, 16, 5120]
  model := model314
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-20-935-3584-5184-8320-16640-30840-7`. -/
private def model315 : Model 9 where
  edge := ![(3,2), (0,4), (0,5), (3,6), (3,7), (0,1), (0,8), (3,1), (3,8), (0,6), (0,5), (3,4), (1,5), (0,3), (0,2)]
  normal := ![4, 0, 0, 0, 0, 4, 0, 1, 0, 2, 1, 1, 2, 0, 1]
  weight := ![8, 8, 12, 8, 10, 6, 8, 8, 8, 8, 12, 8, 14, 2, 8]
  coeff := ![
    scores 64 (-16) (-64) 16 16 0 (-16) 0 4 4 (-4) (-4) (-4) (-4) 4 4,
    scores 0 (-28) 12 (-16) (-16) 12 (-28) 0 (-12) 16 0 28 28 0 16 (-12),
    scores (-16) 16 0 0 0 0 (-16) 16 0 0 (-16) 16 (-16) 16 0 0,
    scores 48 (-4) 52 0 0 (-12) (-4) (-16) 4 (-16) 0 (-20) (-20) 0 (-16) 4,
    scores (-16) (-16) 0 0 0 0 16 16 0 0 16 16 (-16) (-16) 0 0,
    scores (-38) 38 10 (-10) (-10) 10 38 (-38) 14 (-14) 14 (-14) (-14) 14 (-14) 14,
    scores (-16) (-16) 0 0 0 0 16 16 0 0 (-16) (-16) 16 16 0 0,
    scores (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10),
    scores (-16) 16 0 0 0 0 (-16) 16 0 0 16 (-16) 16 (-16) 0 0]

def entry315 : Verified where
  hats := 9
  orientation := 520
  stars := [26214, 4256, 16385, 10649, 2050, 5124, 520, 16, 320]
  model := model315
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-20-192-1831-2560-5120-24960-30840-7`. -/
private def model316 : Model 9 where
  edge := ![(2,3), (0,4), (0,1), (5,3), (6,3), (0,1), (0,7), (1,3), (7,3), (0,5), (0,8), (4,3), (1,8), (0,3), (0,2)]
  normal := ![3, 0, 2, 2, 0, 3, 0, 0, 0, 1, 1, 1, 1, 0, 0]
  weight := ![7, 7, 8, 7, 12, 8, 7, 4, 7, 7, 8, 7, 12, 4, 7]
  coeff := ![
    scores 56 (-4) (-56) 4 4 0 (-4) 0 4 4 (-4) (-4) (-4) (-4) 4 4,
    scores 0 (-8) 32 (-8) (-8) 32 (-8) 0 (-32) 8 0 8 8 0 8 (-32),
    scores 0 0 14 (-14) 14 (-14) 0 0 14 (-14) 0 0 0 0 14 (-14),
    scores (-48) 4 (-40) 12 12 16 4 8 (-4) 20 (-12) 12 12 (-12) 20 (-4),
    scores 0 0 14 14 (-14) (-14) 0 0 (-14) (-14) 0 0 0 0 14 14,
    scores 0 0 14 14 (-14) (-14) 0 0 14 14 0 0 0 0 (-14) (-14),
    scores 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12,
    scores 0 0 14 (-14) 14 (-14) 0 0 (-14) 14 0 0 0 0 (-14) 14,
    scores (-20) 20 (-4) 4 4 (-4) 20 (-20) 20 (-20) 4 (-4) (-4) 4 (-20) 20]

def entry316 : Verified where
  hats := 9
  orientation := 101
  stars := [26214, 4260, 16385, 10649, 2050, 520, 16, 320, 5120]
  model := model316
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-38-2304-10965-13440-16896-21880-2053`. -/
private def model317 : Model 8 where
  edge := ![(1,2), (4,3), (1,3), (5,3), (6,3), (1,0), (1,2), (0,3), (2,3), (1,5), (1,7), (1,4), (0,7), (1,3), (2,3)]
  normal := ![1, 0, 2, 2, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0]
  weight := ![4, 4, 4, 4, 6, 6, 4, 2, 4, 4, 2, 4, 8, 4, 4]
  coeff := ![
    scores 4 (-12) 16 0 0 16 (-12) 4 (-16) 0 (-4) 12 12 (-4) 0 (-16),
    scores 32 4 (-16) (-4) (-4) (-16) 4 0 4 (-16) (-4) 0 0 (-4) 16 4,
    scores 0 0 0 0 0 0 0 0 (-16) 16 0 0 0 0 (-16) 16,
    scores (-32) 4 0 4 4 0 4 0 (-4) 0 (-4) 0 0 (-4) 32 (-4),
    scores 0 0 (-8) (-8) 8 8 0 0 8 8 0 0 0 0 (-8) (-8),
    scores 0 0 8 8 (-8) (-8) 0 0 8 8 0 0 0 0 (-8) (-8),
    scores 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6,
    scores (-10) 10 (-6) 6 6 (-6) 10 (-10) 10 (-10) 6 (-6) (-6) 6 (-10) 10]

def entry317 : Verified where
  hats := 8
  orientation := 368
  stars := [4256, 11877, 16705, 24990, 2050, 520, 16, 5120]
  model := model317
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-13-2022-3072-4608-8448-16528-30840-7`. -/
private def model318 : Model 8 where
  edge := ![(1,2), (4,3), (1,3), (5,3), (2,3), (1,0), (1,6), (0,3), (6,3), (1,5), (1,7), (1,4), (0,7), (1,3), (2,3)]
  normal := ![3, 0, 4, 4, 0, 3, 0, 0, 0, 3, 0, 0, 3, 0, 0]
  weight := ![10, 10, 12, 10, 14, 14, 10, 6, 10, 10, 6, 10, 20, 8, 10]
  coeff := ![
    scores 12 (-28) 40 0 0 40 (-28) 12 (-40) 0 (-12) 28 28 (-12) 0 (-40),
    scores 80 4 (-40) (-4) (-4) (-40) 4 0 12 (-40) (-12) 0 0 (-12) 40 12,
    scores 14 (-14) (-6) 6 (-34) 34 (-14) 14 (-6) 6 14 (-14) (-14) 14 (-34) 34,
    scores (-80) 12 0 4 4 0 12 0 (-12) 0 (-4) 0 0 (-4) 80 (-12),
    scores 0 0 (-20) (-20) 20 20 0 0 20 20 0 0 0 0 (-20) (-20),
    scores 0 0 20 20 (-20) (-20) 0 0 20 20 0 0 0 0 (-20) (-20),
    scores 0 0 20 (-20) 20 (-20) 0 0 (-20) 20 0 0 0 0 (-20) 20,
    scores (-26) 26 (-14) 14 14 (-14) 26 (-26) 26 (-26) 14 (-14) (-14) 14 (-26) 26]

def entry318 : Verified where
  hats := 8
  orientation := 340
  stars := [4256, 11877, 16401, 24990, 2050, 520, 320, 5120]
  model := model318
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-20-192-2560-5120-11565-16768-29298-2954`. -/
private def model319 : Model 9 where
  edge := ![(1,2), (4,3), (1,3), (5,3), (6,3), (1,0), (1,7), (0,3), (7,3), (1,5), (1,8), (1,4), (0,8), (1,3), (2,3)]
  normal := ![3, 0, 4, 4, 0, 3, 0, 0, 0, 3, 0, 0, 3, 0, 0]
  weight := ![10, 10, 12, 10, 14, 14, 10, 6, 10, 10, 6, 10, 20, 8, 10]
  coeff := ![
    scores 12 (-28) 40 0 0 40 (-28) 12 (-40) 0 (-12) 28 28 (-12) 0 (-40),
    scores 80 4 (-40) (-4) (-4) (-40) 4 0 12 (-40) (-12) 0 0 (-12) 40 12,
    scores 0 0 (-20) 20 (-20) 20 0 0 (-20) 20 0 0 0 0 (-20) 20,
    scores (-80) 12 0 4 4 0 12 0 (-12) 0 (-4) 0 0 (-4) 80 (-12),
    scores 0 0 (-20) (-20) 20 20 0 0 20 20 0 0 0 0 (-20) (-20),
    scores 0 0 20 20 (-20) (-20) 0 0 20 20 0 0 0 0 (-20) (-20),
    scores 14 (-14) 14 (-14) (-14) 14 (-14) 14 14 (-14) 14 (-14) (-14) 14 (-14) 14,
    scores 0 0 20 (-20) 20 (-20) 0 0 (-20) 20 0 0 0 0 (-20) 20,
    scores (-26) 26 (-14) 14 14 (-14) 26 (-26) 26 (-26) 14 (-14) (-14) 14 (-26) 26]

def entry319 : Verified where
  hats := 9
  orientation := 372
  stars := [4256, 11877, 16385, 24990, 2050, 520, 16, 320, 5120]
  model := model319
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-200-768-3200-6429-26214-28672-2183`. -/
private def model320 : Model 8 where
  edge := ![(1,2), (4,3), (5,3), (6,3), (2,3), (1,0), (1,7), (0,3), (7,3), (1,6), (1,5), (1,4), (0,5), (1,3), (2,3)]
  normal := ![16, 1, 13, 7, 0, 16, 0, 1, 0, 5, 5, 5, 6, 0, 0]
  weight := ![40, 40, 44, 34, 62, 42, 34, 22, 40, 42, 44, 34, 64, 22, 36]
  coeff := ![
    scores 44 (-84) 128 0 0 128 (-84) 44 (-128) 0 (-44) 84 84 (-44) 0 (-128),
    scores 258 22 (-110) (-34) (-6) (-106) 18 (-42) (-26) (-86) 38 (-62) (-66) 10 214 (-22),
    scores 58 (-58) (-14) 14 (-138) 138 (-66) 66 (-14) 14 58 (-58) (-66) 66 (-138) 138,
    scores (-300) 64 (-16) 28 8 (-20) 60 0 (-60) 0 (-8) 20 16 (-28) 300 (-64),
    scores 6 6 (-74) (-74) 74 74 (-6) (-6) 74 74 (-6) (-6) 6 6 (-74) (-74),
    scores (-64) 64 (-64) 64 64 (-64) 64 (-64) 152 (-152) (-24) 24 24 (-24) (-152) 152,
    scores (-8) (-8) 76 76 (-76) (-76) 8 8 76 76 (-8) (-8) 8 8 (-76) (-76),
    scores 6 (-6) 74 (-74) 74 (-74) 6 (-6) (-74) 74 (-6) 6 (-6) 6 (-74) 74]

def entry320 : Verified where
  hats := 8
  orientation := 468
  stars := [4256, 11873, 16401, 24990, 2050, 5124, 520, 320]
  model := model320
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-20-2560-3308-5120-13107-16704-24704-2194`. -/
private def model321 : Model 9 where
  edge := ![(1,2), (4,3), (5,3), (6,3), (7,3), (1,0), (1,8), (0,3), (8,3), (1,6), (1,5), (1,4), (0,5), (1,3), (2,3)]
  normal := ![5, 0, 3, 3, 0, 5, 0, 0, 0, 2, 2, 2, 2, 0, 0]
  weight := ![12, 12, 14, 12, 20, 14, 12, 8, 12, 12, 14, 12, 20, 6, 12]
  coeff := ![
    scores 14 (-26) 42 2 2 42 (-26) 14 (-42) (-2) (-14) 26 26 (-14) (-2) (-42),
    scores 82 6 (-34) (-6) (-6) (-34) 6 (-14) (-6) (-26) 6 (-22) (-22) 6 70 (-6),
    scores 0 0 (-24) 24 (-24) 24 0 0 (-24) 24 0 0 0 0 (-24) 24,
    scores (-96) 20 (-8) 4 4 (-8) 20 0 (-20) 0 (-4) 8 8 (-4) 96 (-20),
    scores 0 0 (-24) (-24) 24 24 0 0 24 24 0 0 0 0 (-24) (-24),
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) 48 (-48) (-8) 8 8 (-8) (-48) 48,
    scores 0 0 24 24 (-24) (-24) 0 0 24 24 0 0 0 0 (-24) (-24),
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 0 24 (-24) 24 (-24) 0 0 (-24) 24 0 0 0 0 (-24) 24]

def entry321 : Verified where
  hats := 9
  orientation := 500
  stars := [4256, 11873, 16385, 24990, 2050, 5124, 520, 16, 320]
  model := model321
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-200-768-6549-12288-19464-26214-409`. -/
private def model322 : Model 8 where
  edge := ![(1,2), (4,3), (5,3), (6,3), (0,3), (1,0), (1,7), (0,3), (7,3), (1,6), (1,5), (1,4), (0,5), (1,3), (2,3)]
  normal := ![5, 0, 3, 3, 0, 5, 0, 0, 1, 2, 1, 1, 2, 1, 0]
  weight := ![12, 12, 16, 12, 20, 12, 12, 8, 12, 12, 12, 12, 20, 8, 12]
  coeff := ![
    scores 36 (-44) 60 (-20) (-20) 60 (-44) 36 (-20) (-20) 4 4 4 4 (-20) (-20),
    scores 80 8 (-32) (-8) (-8) (-32) 8 (-16) (-8) (-32) 8 (-16) (-16) 8 64 (-8),
    scores 0 0 (-24) 24 (-24) 24 0 0 (-24) 24 0 0 0 0 (-24) 24,
    scores (-100) 20 (-4) 4 4 (-4) 20 (-4) (-20) 4 (-4) 4 4 (-4) 100 (-20),
    scores 0 0 (-24) (-24) 24 24 0 0 24 24 0 0 0 0 (-24) (-24),
    scores (-16) 16 (-24) 24 24 (-24) 16 (-16) 48 (-48) (-8) 8 8 (-8) (-48) 48,
    scores 0 0 24 24 (-24) (-24) 0 0 24 24 0 0 0 0 (-24) (-24),
    scores 0 0 24 (-24) 24 (-24) 0 0 (-24) 24 0 0 0 0 (-24) 24]

def entry322 : Verified where
  hats := 8
  orientation := 468
  stars := [4272, 11873, 16385, 24990, 2050, 5124, 520, 320]
  model := model322
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-136-768-1088-6630-26141-30720-3`. -/
private def model323 : Model 8 where
  edge := ![(1,2), (0,1), (0,3), (1,4), (1,3), (0,4), (0,2), (1,4), (1,5), (0,4), (0,5), (1,6), (1,7), (0,6), (0,7)]
  normal := ![4, 0, 0, 3, 3, 1, 1, 0, 4, 0, 0, 3, 3, 1, 1]
  weight := ![16, 4, 16, 16, 16, 12, 16, 12, 12, 12, 12, 12, 12, 12, 12]
  coeff := ![
    scores 96 (-16) (-96) 16 (-8) (-8) 8 8 0 (-16) 0 16 (-8) (-8) 8 8,
    scores 92 (-20) 100 (-12) (-20) (-20) (-12) (-12) (-4) (-20) 4 (-12) (-20) (-20) (-12) (-12),
    scores (-32) 32 0 0 0 0 (-32) 32 (-32) 32 0 0 0 0 (-32) 32,
    scores (-32) 32 0 0 0 0 32 (-32) (-32) 32 0 0 0 0 32 (-32),
    scores (-52) (-52) (-4) (-4) 4 4 4 4 (-4) (-4) (-4) (-4) 52 52 4 4,
    scores (-24) 24 0 0 (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0,
    scores (-24) (-24) 0 0 24 24 0 0 24 24 0 0 (-24) (-24) 0 0,
    scores (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0 (-24) 24 0 0]

def entry323 : Verified where
  hats := 8
  orientation := 0
  stars := [26214, 6555, 65, 20, 680, 1280, 10240, 20480]
  model := model323
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

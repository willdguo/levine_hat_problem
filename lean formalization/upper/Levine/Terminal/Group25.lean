import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `3-12-1991-3072-4624-8480-16512-30840-7`. -/
private def model300 : Model 8 where
  edge := ![(0,1), (0,2), (1,3), (0,4), (1,3), (1,5), (0,5), (1,4), (0,4), (0,6), (1,6), (0,7), (1,7), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores 24 4 (-4) 4 (-4) 4 (-4) (-24) 0 4 (-4) 4 (-4) 4 (-4) 0,
    scores 24 (-4) (-4) (-4) (-4) (-4) (-4) 24 0 (-4) (-4) (-4) (-4) (-4) (-4) 0,
    scores (-10) (-4) 10 4 2 (-4) (-2) 4 2 (-4) (-2) 4 (-10) (-4) 10 4,
    scores (-8) 8 0 0 0 0 8 (-8) (-8) 8 0 0 0 0 8 (-8),
    scores (-10) (-4) (-10) (-4) (-2) 4 (-2) 4 2 (-4) 2 (-4) 10 4 10 4,
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-6) 0 6 0 (-6) 0 6 0 6 0 (-6) 0 6 0 (-6) 0,
    scores (-6) 0 (-6) 0 6 0 6 0 6 0 6 0 (-6) 0 (-6) 0]

def entry300 : Verified where
  hats := 8
  orientation := 0
  stars := [19275, 13493, 24578, 20, 392, 96, 1536, 6144]
  model := model300
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-456-6557-12800-19456-26214-409`. -/
private def model301 : Model 7 where
  edge := ![(0,1), (0,2), (1,3), (0,4), (1,3), (1,5), (0,5), (1,4), (0,4), (0,6), (1,6), (0,3), (1,3), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) 4 (-4) 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) (-4) (-4) (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-16) 8 (-8) 0 8 0 16 (-8) 0 8 8 0 (-8) 0 0 (-8),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry301 : Verified where
  hats := 7
  orientation := 0
  stars := [19275, 13493, 24578, 6164, 392, 96, 1536]
  model := model301
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-48-1991-3072-13056-16512-30840-7`. -/
private def model302 : Model 9 where
  edge := ![(0,1), (0,2), (1,3), (0,2), (1,4), (1,5), (0,5), (1,6), (0,6), (0,7), (1,7), (0,8), (1,8), (1,6), (0,6)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores 24 4 (-4) 4 (-4) 4 (-4) (-24) 0 4 (-4) 4 (-4) 4 (-4) 0,
    scores 24 (-4) (-4) (-4) (-4) (-4) (-4) 24 0 (-4) (-4) (-4) (-4) (-4) (-4) 0,
    scores (-8) (-8) 0 0 0 0 8 8 (-8) (-8) 0 0 0 0 8 8,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-12) 0 0 0 0 0 (-12) 0 12 0 0 0 0 0 12 0,
    scores (-6) 0 6 0 (-6) 0 6 0 6 0 (-6) 0 6 0 (-6) 0,
    scores (-6) 0 (-6) 0 6 0 6 0 6 0 6 0 (-6) 0 (-6) 0]

def entry302 : Verified where
  hats := 9
  orientation := 0
  stars := [19275, 13493, 10, 4, 16, 96, 24960, 1536, 6144]
  model := model302
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-48-3072-13056-13511-16512-19320-179`. -/
private def model303 : Model 9 where
  edge := ![(1,0), (2,1), (3,0), (2,1), (4,0), (0,5), (1,5), (1,6), (0,6), (1,7), (0,7), (1,8), (0,8), (1,6), (0,6)]
  normal := ![0, 2, 0, 2, 0, 1, 0, 0, 0, 2, 0, 2, 0, 1, 0]
  weight := ![0, 6, 6, 6, 6, 8, 8, 5, 5, 5, 5, 5, 5, 5, 5]
  coeff := ![
    scores 16 0 (-8) (-8) (-8) (-8) 20 (-4) (-24) 40 (-8) (-8) (-8) (-8) 20 (-4),
    scores 16 0 (-8) 8 (-8) 8 20 4 (-24) (-40) (-8) 8 (-8) 8 20 4,
    scores 12 12 0 0 0 0 (-12) (-12) 12 12 0 0 0 0 (-12) (-12),
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6,
    scores (-16) 0 16 0 16 0 (-16) 0 (-16) 0 16 0 16 0 (-16) 0,
    scores (-20) 0 0 0 0 0 (-20) 0 20 0 0 0 0 0 20 0,
    scores (-10) 0 10 0 (-10) 0 10 0 10 0 (-10) 0 10 0 (-10) 0,
    scores (-10) 0 (-10) 0 10 0 10 0 10 0 10 0 (-10) 0 (-10) 0]

def entry303 : Verified where
  hats := 9
  orientation := 992
  stars := [21813, 10955, 10, 4, 16, 96, 24960, 1536, 6144]
  model := model303
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-48-3072-6613-13056-16512-26218-2069`. -/
private def model304 : Model 9 where
  edge := ![(1,0), (2,0), (3,1), (2,1), (4,0), (1,5), (0,5), (1,6), (0,6), (0,7), (1,7), (1,8), (0,8), (0,6), (1,6)]
  normal := ![1, 12, 0, 12, 0, 10, 1, 0, 1, 12, 0, 12, 0, 4, 1]
  weight := ![4, 40, 40, 40, 40, 48, 52, 30, 30, 36, 36, 36, 36, 30, 30]
  coeff := ![
    scores 100 (-48) (-56) 4 (-56) (-12) 116 (-48) (-164) (-48) (-56) 268 (-56) (-36) 140 (-48),
    scores 104 44 (-44) 0 (-44) 16 120 44 (-160) 44 (-44) (-264) (-44) 40 144 44,
    scores 80 80 0 0 0 0 (-80) (-80) 80 80 0 0 0 0 (-80) (-80),
    scores 40 (-40) (-40) 40 40 (-40) (-40) 40 40 (-40) (-40) 40 40 (-40) (-40) 40,
    scores 40 (-40) 40 (-40) (-40) 40 (-40) 40 40 (-40) 40 (-40) (-40) 40 (-40) 40,
    scores (-100) 4 100 (-4) 100 (-4) (-100) 4 (-100) 4 100 (-4) 100 (-4) (-100) 4,
    scores (-120) 0 0 0 0 0 (-120) 0 120 0 0 0 0 0 120 0,
    scores (-72) 0 72 0 (-72) 0 72 0 72 0 (-72) 0 72 0 (-72) 0,
    scores (-72) 0 (-72) 0 72 0 72 0 72 0 72 0 (-72) 0 (-72) 0]

def entry304 : Verified where
  hats := 9
  orientation := 992
  stars := [13139, 19629, 10, 4, 16, 96, 24960, 1536, 6144]
  model := model304
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-48-1995-3072-13056-16512-30836-11`. -/
private def model305 : Model 9 where
  edge := ![(1,0), (2,0), (3,1), (2,0), (4,1), (0,5), (1,5), (1,6), (0,6), (0,7), (1,7), (0,8), (1,8), (1,6), (0,6)]
  normal := ![0, 2, 0, 2, 0, 1, 0, 0, 0, 2, 0, 2, 0, 1, 0]
  weight := ![0, 6, 6, 6, 6, 8, 8, 5, 5, 5, 5, 5, 5, 5, 5]
  coeff := ![
    scores 16 (-4) (-8) (-8) (-8) (-8) 20 0 (-24) (-4) (-8) (-8) (-8) (-8) 20 40,
    scores 16 4 (-8) 8 (-8) 8 20 0 (-24) 4 (-8) 8 (-8) 8 20 (-40),
    scores 12 12 0 0 0 0 (-12) (-12) 12 12 0 0 0 0 (-12) (-12),
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6,
    scores (-16) 0 16 0 16 0 (-16) 0 (-16) 0 16 0 16 0 (-16) 0,
    scores (-20) 0 0 0 0 0 (-20) 0 20 0 0 0 0 0 20 0,
    scores (-10) 0 10 0 (-10) 0 10 0 10 0 (-10) 0 10 0 (-10) 0,
    scores (-10) 0 (-10) 0 10 0 10 0 10 0 10 0 (-10) 0 (-10) 0]

def entry305 : Verified where
  hats := 9
  orientation := 992
  stars := [19243, 13525, 10, 4, 16, 96, 24960, 1536, 6144]
  model := model305
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-3029-3088-4608-8448-16544-29802-5`. -/
private def model306 : Model 9 where
  edge := ![(1,0), (2,0), (3,1), (1,4), (0,5), (0,6), (1,6), (2,1), (2,0), (1,7), (0,7), (1,8), (0,8), (0,4), (1,4)]
  normal := ![0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 3, 0, 1, 0]
  weight := ![0, 8, 8, 8, 8, 8, 8, 8, 8, 12, 12, 8, 8, 8, 8]
  coeff := ![
    scores 28 (-12) (-12) (-4) (-36) (-12) (-12) 60 (-12) (-4) 28 (-12) (-12) (-4) 28 (-12),
    scores 28 12 (-12) 4 (-36) 12 (-12) (-60) (-12) 4 28 12 (-12) 4 28 12,
    scores 24 8 8 (-8) 24 8 8 (-8) (-8) 8 (-24) (-8) (-8) 8 (-24) (-8),
    scores 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores (-24) (-8) 8 (-8) 24 8 (-8) 8 8 (-8) (-24) (-8) (-8) 8 24 8,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores (-16) 0 16 0 16 0 (-16) 0 (-16) 0 16 0 16 0 (-16) 0,
    scores (-24) 0 24 0 (-24) 0 24 0 24 0 (-24) 0 24 0 (-24) 0,
    scores (-16) 0 (-16) 0 16 0 16 0 16 0 16 0 (-16) 0 (-16) 0]

def entry306 : Verified where
  hats := 9
  orientation := 908
  stars := [13619, 19149, 386, 4, 24584, 16, 96, 1536, 6144]
  model := model306
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-3015-3072-4640-8464-16512-29816-7`. -/
private def model307 : Model 9 where
  edge := ![(1,0), (2,0), (3,1), (0,4), (1,5), (1,6), (0,6), (2,1), (2,0), (1,7), (0,7), (0,8), (1,8), (1,4), (0,4)]
  normal := ![0, 3, 0, 1, 0, 3, 0, 3, 0, 1, 0, 3, 0, 1, 0]
  weight := ![0, 8, 8, 8, 8, 8, 8, 8, 8, 12, 12, 8, 8, 8, 8]
  coeff := ![
    scores 28 (-12) (-12) 60 (-36) (-12) (-12) (-4) (-12) (-4) 28 (-12) (-12) (-4) 28 (-12),
    scores 28 12 (-12) (-60) (-36) 12 (-12) 4 (-12) 4 28 12 (-12) 4 28 12,
    scores 24 8 8 (-8) 24 8 8 (-8) (-8) 8 (-24) (-8) (-8) 8 (-24) (-8),
    scores 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores (-24) (-8) 8 (-8) 24 8 (-8) 8 8 (-8) (-24) (-8) (-8) 8 24 8,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores (-16) 0 16 0 16 0 (-16) 0 (-16) 0 16 0 16 0 (-16) 0,
    scores (-24) 0 24 0 (-24) 0 24 0 24 0 (-24) 0 24 0 (-24) 0,
    scores (-16) 0 (-16) 0 16 0 16 0 16 0 16 0 (-16) 0 (-16) 0]

def entry307 : Verified where
  hats := 9
  orientation := 908
  stars := [19787, 12981, 386, 4, 24584, 16, 96, 1536, 6144]
  model := model307
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-38-2005-2304-9344-20992-30840-7`. -/
private def model308 : Model 8 where
  edge := ![(1,0), (0,2), (1,3), (4,0), (5,1), (1,6), (0,6), (7,1), (7,0), (0,3), (1,3), (1,0), (4,7), (1,2), (0,2)]
  normal := ![4, 0, 0, 4, 0, 7, 0, 0, 0, 6, 0, 0, 5, 0, 1]
  weight := ![10, 14, 22, 17, 15, 15, 15, 12, 10, 12, 12, 17, 27, 5, 13]
  coeff := ![
    scores 0 (-16) (-108) (-12) 12 108 16 0 4 0 (-4) 0 0 4 0 (-4),
    scores 54 (-4) (-54) 24 10 (-108) (-18) 0 10 0 (-30) 0 54 (-16) 54 24,
    scores (-32) (-6) 32 6 4 (-22) (-4) 22 4 (-22) (-4) 22 (-32) (-6) 32 6,
    scores (-46) 22 46 (-22) (-46) 22 46 (-22) 2 22 (-2) (-22) 2 22 (-2) (-22),
    scores 44 (-10) 44 (-10) (-44) 10 (-44) 10 (-10) 44 (-10) 44 10 (-44) 10 (-44),
    scores 15 (-15) 15 (-15) (-15) 15 (-15) 15 15 (-15) 15 (-15) (-15) 15 (-15) 15,
    scores (-30) 0 30 0 30 0 (-30) 0 (-30) 0 30 0 30 0 (-30) 0,
    scores (-5) 29 (-5) 29 49 (-25) 49 (-25) 5 (-29) 5 (-29) (-49) 25 (-49) 25]

def entry308 : Verified where
  hats := 8
  orientation := 621
  stars := [19275, 11445, 24578, 1540, 4104, 16, 96, 4480]
  model := model308
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-38-2304-9344-11000-20992-21845-512`. -/
private def model309 : Model 8 where
  edge := ![(1,0), (0,2), (1,3), (4,1), (5,0), (0,6), (1,6), (7,0), (7,1), (1,3), (0,3), (1,0), (4,7), (1,2), (0,2)]
  normal := ![10, 0, 6, 3, 0, 7, 0, 1, 0, 7, 0, 0, 2, 0, 0]
  weight := ![18, 20, 26, 12, 26, 18, 20, 10, 24, 16, 18, 18, 36, 10, 16]
  coeff := ![
    scores 0 20 (-144) 12 20 0 12 0 (-12) 144 (-20) 0 0 (-12) 0 (-20),
    scores 72 (-8) (-72) 32 0 0 (-24) 0 32 (-144) (-8) 0 72 (-24) 72 0,
    scores (-46) (-14) 46 14 6 (-26) (-6) 26 6 (-26) (-6) 26 (-46) (-14) 46 14,
    scores (-60) 28 60 (-28) (-60) 28 60 (-28) 8 24 (-8) (-24) 8 24 (-8) (-24),
    scores 48 (-24) 48 (-24) (-48) 24 (-48) 24 (-24) 48 (-24) 48 24 (-48) 24 (-48),
    scores 26 (-26) 26 (-26) (-26) 26 (-26) 26 26 (-26) 26 (-26) (-26) 26 (-26) 26,
    scores (-38) 2 38 (-2) 38 (-2) (-38) 2 (-38) 2 38 (-2) 38 (-2) (-38) 2,
    scores (-2) 22 (-2) 22 70 (-50) 70 (-50) 2 (-22) 2 (-22) (-70) 50 (-70) 50]

def entry309 : Verified where
  hats := 8
  orientation := 621
  stars := [19635, 11085, 24578, 1540, 4104, 16, 96, 4480]
  model := model309
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-38-2005-2304-13440-16896-30840-7`. -/
private def model310 : Model 8 where
  edge := ![(3,2), (0,4), (0,3), (3,5), (3,6), (0,1), (0,2), (3,1), (3,2), (0,5), (0,7), (3,4), (1,7), (0,3), (0,2)]
  normal := ![12, 0, 0, 0, 0, 12, 0, 5, 3, 9, 3, 3, 9, 3, 5]
  weight := ![32, 32, 48, 32, 36, 24, 32, 40, 32, 32, 40, 32, 52, 16, 32]
  coeff := ![
    scores 256 (-48) (-256) 48 48 0 (-48) 0 16 0 (-16) 0 0 (-16) 0 16,
    scores (-12) (-116) 36 (-68) (-68) 36 (-116) (-12) (-36) 68 12 116 116 12 68 (-36),
    scores (-128) 128 0 0 0 0 (-128) 128 0 0 0 0 0 0 0 0,
    scores 140 36 268 (-28) (-28) 12 36 (-116) (-36) (-12) 28 (-140) (-140) 28 (-12) (-36),
    scores (-64) (-64) 0 0 0 0 64 64 0 0 64 64 (-64) (-64) 0 0,
    scores (-64) (-64) 0 0 0 0 64 64 0 0 (-64) (-64) 64 64 0 0,
    scores (-36) 36 (-36) 36 36 (-36) 36 (-36) (-36) 36 (-36) 36 36 (-36) 36 (-36),
    scores (-92) 92 (-12) 12 12 (-12) 92 (-92) 92 (-92) 12 (-12) (-12) 12 (-92) 92]

def entry310 : Verified where
  hats := 8
  orientation := 524
  stars := [26214, 4256, 16705, 10653, 2050, 520, 16, 5120]
  model := model310
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-200-768-3200-7710-24933-28672-2179`. -/
private def model311 : Model 8 where
  edge := ![(3,2), (0,4), (0,5), (3,6), (3,2), (0,1), (0,7), (3,1), (3,7), (0,6), (0,5), (3,4), (1,5), (0,3), (0,2)]
  normal := ![10, 0, 0, 0, 0, 10, 0, 1, 0, 4, 3, 3, 4, 0, 1]
  weight := ![18, 18, 28, 18, 26, 14, 18, 16, 18, 18, 28, 18, 30, 2, 18]
  coeff := ![
    scores 144 (-40) (-144) 40 40 0 (-40) 0 12 12 (-12) (-12) (-12) (-12) 12 12,
    scores 0 (-60) 28 (-32) (-32) 28 (-60) 0 (-28) 32 0 60 60 0 32 (-28),
    scores (-62) 62 (-26) 26 26 (-26) (-10) 10 (-26) 26 (-62) 62 (-10) 10 26 (-26),
    scores 112 (-12) 116 (-8) (-8) (-28) (-12) (-32) 12 (-40) 8 (-44) (-44) 8 (-40) 12,
    scores (-36) (-36) 0 0 0 0 36 36 0 0 36 36 (-36) (-36) 0 0,
    scores (-86) 86 26 (-26) (-26) 26 86 (-86) 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-36) (-36) 0 0 0 0 36 36 0 0 (-36) (-36) 36 36 0 0,
    scores (-36) 36 0 0 0 0 (-36) 36 0 0 36 (-36) 36 (-36) 0 0]

def entry311 : Verified where
  hats := 8
  orientation := 552
  stars := [26214, 4256, 16401, 10649, 2050, 5124, 520, 320]
  model := model311
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

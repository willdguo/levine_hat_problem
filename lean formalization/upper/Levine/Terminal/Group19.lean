import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `3-414-8805-13384-18480-24448-2729`. -/
private def model228 : Model 6 where
  edge := ![(3,2), (0,4), (0,4), (1,0), (3,2), (0,5), (2,5), (1,3), (4,2), (3,5), (2,5), (0,3), (0,2), (3,4), (2,4)]
  normal := ![1, 0, 0, 0, 1, 0, 4, 0, 0, 6, 1, 3, 1, 3, 0]
  weight := ![8, 14, 12, 12, 8, 12, 14, 14, 18, 8, 6, 12, 8, 4, 10]
  coeff := ![
    scores 46 6 (-30) (-22) 6 (-2) (-22) 18 6 (-2) (-70) (-30) 46 6 18 26,
    scores 26 26 26 26 2 2 2 2 (-2) (-2) (-2) (-2) (-26) (-26) (-26) (-26),
    scores (-12) 12 (-72) 72 (-28) 28 8 (-8) 8 (-8) 12 (-12) 0 0 20 (-20),
    scores 2 (-30) (-22) (-54) 2 2 (-6) (-6) 30 (-2) 54 22 (-2) (-2) 6 6,
    scores (-22) (-14) 58 (-22) 6 (-26) 30 (-10) (-30) 10 (-6) 26 (-58) 22 22 14,
    scores (-40) 0 40 0 12 (-4) (-12) 4 (-12) 4 12 (-4) 40 0 (-40) 0]

def entry228 : Verified where
  hats := 6
  orientation := 612
  stars := [6190, 136, 21841, 10897, 24838, 1632]
  model := model228
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-684-2890-12594-17493-31872-298`. -/
private def model229 : Model 6 where
  edge := ![(1,2), (3,4), (1,0), (5,4), (2,5), (5,3), (2,3), (3,4), (1,5), (5,2), (1,5), (2,3), (1,3), (2,4), (1,4)]
  normal := ![1, 14, 0, 0, 0, 3, 0, 8, 1, 0, 0, 0, 0, 4, 0]
  weight := ![2, 21, 23, 7, 9, 14, 16, 13, 13, 26, 26, 12, 12, 27, 27]
  coeff := ![
    scores (-23) 23 23 (-23) (-23) 23 23 (-23) (-23) 23 23 (-23) (-23) 23 23 (-23),
    scores 103 (-103) (-49) 49 25 (-25) (-19) 19 (-53) 53 7 (-7) 25 (-25) (-23) 23,
    scores 36 (-10) 2 20 (-92) (-38) 46 36 10 (-36) (-20) (-2) 38 92 (-36) (-46),
    scores (-20) 36 (-2) (-10) 88 32 (-14) (-6) 2 10 20 (-36) 14 6 (-88) (-32),
    scores (-95) (-41) 55 1 27 (-27) (-39) 15 39 (-15) (-27) 27 (-55) (-1) 95 41,
    scores (-1) 95 (-29) (-37) (-25) 35 3 (-41) 25 (-35) (-3) 41 1 (-95) 29 37]

def entry229 : Verified where
  hats := 6
  orientation := 210
  stars := [4, 21765, 10833, 6370, 24714, 1848]
  model := model229
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-64-132-2040-13316-19200-30771-183`. -/
private def model230 : Model 9 where
  edge := ![(2,3), (4,2), (4,5), (4,2), (4,6), (0,1), (2,7), (4,8), (0,2), (2,8), (1,4), (2,8), (1,4), (4,8), (1,2)]
  normal := ![0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![2, 2, 2, 2, 2, 4, 2, 2, 4, 2, 2, 2, 2, 2, 0]
  coeff := ![
    scores 8 0 0 (-8) 0 (-8) 8 0 0 8 (-8) 0 (-8) 0 0 8,
    scores 0 (-8) 4 4 4 4 (-8) 0 (-8) 0 4 4 4 4 0 (-8),
    scores 0 0 (-4) 4 (-4) 4 0 0 0 (-16) 4 (-4) 4 (-4) 16 0,
    scores (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2,
    scores 8 8 0 0 0 0 0 0 8 (-8) 0 0 0 0 (-16) 0,
    scores (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2),
    scores (-2) 2 (-2) 2 2 (-2) 2 (-2) (-2) 2 (-2) 2 2 (-2) 2 (-2),
    scores (-2) 2 2 (-2) 2 (-2) (-2) 2 (-2) 2 2 (-2) 2 (-2) (-2) 2,
    scores (-8) (-8) 0 0 0 0 0 0 8 8 0 0 0 0 0 0]

def entry230 : Verified where
  hats := 9
  orientation := 320
  stars := [288, 21536, 19275, 1, 13470, 4, 16, 64, 10880]
  model := model230
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-64-132-2040-13316-19200-30771-179`. -/
private def model231 : Model 9 where
  edge := ![(2,3), (4,2), (4,5), (4,2), (4,6), (1,0), (2,7), (4,8), (0,2), (2,8), (1,4), (2,8), (1,4), (4,8), (1,2)]
  normal := ![0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![2, 2, 2, 2, 2, 4, 2, 2, 4, 2, 2, 2, 2, 2, 0]
  coeff := ![
    scores 0 (-8) 8 0 8 0 0 (-8) (-8) 0 0 8 0 8 (-8) 0,
    scores 8 0 (-4) (-4) (-4) (-4) 0 8 0 8 (-4) (-4) (-4) (-4) 8 0,
    scores 0 0 (-4) 4 (-4) 4 0 0 0 (-16) 4 (-4) 4 (-4) 16 0,
    scores (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2 (-2) 2,
    scores 8 8 0 0 0 0 0 0 8 (-8) 0 0 0 0 (-16) 0,
    scores (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2),
    scores (-2) 2 (-2) 2 2 (-2) 2 (-2) (-2) 2 (-2) 2 2 (-2) 2 (-2),
    scores (-2) 2 2 (-2) 2 (-2) (-2) 2 (-2) 2 2 (-2) 2 (-2) (-2) 2,
    scores (-8) (-8) 0 0 0 0 0 0 8 8 0 0 0 0 0 0]

def entry231 : Verified where
  hats := 9
  orientation := 336
  stars := [288, 21536, 19275, 1, 13470, 4, 16, 64, 10880]
  model := model231
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-64-132-1971-13316-19200-30840-135`. -/
private def model232 : Model 9 where
  edge := ![(2,3), (4,2), (4,5), (4,2), (4,6), (0,1), (2,7), (2,8), (0,4), (4,8), (1,2), (4,8), (1,2), (2,8), (1,4)]
  normal := ![0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
  weight := ![4, 4, 4, 4, 4, 8, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 12 4 (-4) (-12) (-4) (-12) 12 4 4 12 (-12) (-4) (-12) (-4) 4 12,
    scores 4 (-20) 4 12 4 12 (-12) (-4) (-20) 4 12 4 12 4 (-4) (-12),
    scores 0 0 0 0 0 0 32 0 0 (-32) 0 0 0 0 0 0,
    scores (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 16 16 0 0 0 0 (-32) 0 16 (-16) 0 0 0 0 0 0,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4,
    scores (-16) (-16) 0 0 0 0 0 0 16 16 0 0 0 0 0 0]

def entry232 : Verified where
  hats := 9
  orientation := 320
  stars := [288, 21536, 13515, 1, 19230, 4, 16, 64, 10880]
  model := model232
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-172-3090-13202-18245-30824-146`. -/
private def model233 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (4,1), (0,4), (0,5), (3,2), (4,2), (1,4), (0,4), (3,4), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 4, 56, 0, 21, 2, 10, 8, 17, 4, 0, 3, 0, 0]
  weight := ![22, 48, 50, 82, 94, 84, 84, 42, 34, 48, 36, 118, 112, 78, 76]
  coeff := ![
    scores 464 (-296) (-196) 28 (-248) 80 68 100 16 152 (-196) 28 56 (-224) 212 (-44),
    scores 10 242 (-242) (-10) 42 (-102) 102 (-42) (-242) (-10) 10 242 102 (-42) 42 (-102),
    scores (-410) (-90) 94 (-90) 62 78 (-50) 70 50 (-70) (-62) (-78) (-94) 90 410 90,
    scores 96 320 0 224 84 (-140) (-12) (-236) 0 (-224) (-96) (-320) 12 236 (-84) 140,
    scores (-76) (-260) 260 (-68) (-24) 168 (-24) 24 260 68 260 212 (-160) 24 (-496) (-168),
    scores (-84) 84 84 (-84) 84 (-84) (-84) 84 (-84) 84 84 (-84) 84 (-84) (-84) 84]

def entry233 : Verified where
  hats := 6
  orientation := 364
  stars := [21605, 8721, 24974, 6274, 3896, 64]
  model := model233
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-136-4368-9280-10965-16932-23850-2564`. -/
private def model234 : Model 8 where
  edge := ![(0,1), (0,2), (3,2), (2,4), (5,0), (4,0), (2,6), (2,4), (7,0), (4,0), (2,7), (6,2), (0,1), (0,6), (1,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 28 (-4) 4 (-28),
    scores (-4) 4 (-12) 12 (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) 12,
    scores 4 4 4 4 4 4 4 4 4 4 4 4 (-28) 4 4 (-28),
    scores 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores 0 0 (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16,
    scores 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4,
    scores (-4) 4 12 4 4 (-4) (-12) (-4) (-4) 4 (-4) (-12) 4 (-4) 4 12,
    scores 0 0 8 (-8) 0 0 8 (-8) 0 0 (-8) 8 0 0 (-8) 8]

def entry234 : Verified where
  hats := 8
  orientation := 183
  stars := [13107, 20481, 19662, 4, 680, 16, 10304, 1280]
  model := model234
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-136-4368-9280-15180-16932-19635-516`. -/
private def model235 : Model 8 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,5), (4,1), (1,6), (4,2), (2,7), (4,1), (1,7), (1,6), (0,1), (2,6), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 12 (-12) 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) 12 (-12) 4 (-4),
    scores (-4) (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) 28 (-4) (-4),
    scores (-4) (-4) 4 (-28) (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) 28 4 4,
    scores 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores 16 16 0 0 0 0 0 0 0 0 0 0 (-16) (-16) 0 0,
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-12) (-4) 4 (-4) 12 4 (-4) 4 4 12 4 (-4) (-4) (-12) (-4) 4,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry235 : Verified where
  hats := 8
  orientation := 474
  stars := [20481, 7779, 24990, 4, 680, 16, 10304, 1280]
  model := model235
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-56-192-6630-13312-19200-26141-157`. -/
private def model236 : Model 7 where
  edge := ![(0,1), (2,1), (3,2), (4,2), (2,3), (4,1), (1,5), (4,2), (2,6), (4,1), (1,6), (1,5), (0,1), (2,5), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 12 (-12) 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) 12 (-12) 4 (-4),
    scores (-4) (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) 28 (-4) (-4),
    scores (-4) (-4) 4 (-28) (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) 28 4 4,
    scores 0 0 (-8) 8 8 (-8) 0 0 0 0 (-8) 8 8 (-8) 0 0,
    scores 16 16 0 0 0 0 0 0 0 0 0 0 (-16) (-16) 0 0,
    scores (-12) (-4) 4 (-4) 12 4 (-4) 4 4 12 4 (-4) (-4) (-12) (-4) 4,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry236 : Verified where
  hats := 7
  orientation := 474
  stars := [20481, 7779, 24990, 20, 680, 10304, 1280]
  model := model236
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-148-2560-5248-10023-16704-30840-256`. -/
private def model237 : Model 9 where
  edge := ![(1,0), (2,0), (2,3), (0,4), (5,2), (4,2), (0,6), (2,7), (8,0), (7,0), (2,8), (0,2), (1,2), (4,7), (0,1)]
  normal := ![17, 9, 0, 10, 11, 0, 0, 3, 38, 0, 0, 0, 0, 33, 24]
  weight := ![90, 66, 108, 78, 98, 30, 98, 98, 64, 50, 64, 62, 54, 128, 72]
  coeff := ![
    scores 40 8 (-68) 580 (-580) 68 (-8) (-40) 0 0 (-20) 84 (-84) 20 0 0,
    scores 72 (-72) 216 (-216) 108 (-108) (-36) 36 108 (-108) (-36) 36 72 (-72) 216 (-216),
    scores 92 52 (-324) 324 580 (-68) 44 84 0 0 (-160) 16 24 (-152) (-256) (-256),
    scores (-108) 108 108 (-108) (-108) 108 108 (-108) (-108) 108 108 (-108) (-108) 108 108 (-108),
    scores 80 80 (-236) (-236) (-80) (-80) 236 236 (-176) (-176) 20 20 176 176 (-20) (-20),
    scores 98 (-98) 98 (-98) (-98) 98 (-98) 98 98 (-98) 98 (-98) (-98) 98 (-98) 98,
    scores (-98) 98 98 (-98) 98 (-98) (-98) 98 (-98) 98 98 (-98) 98 (-98) (-98) 98,
    scores (-176) (-176) (-20) (-20) 80 80 (-276) (-276) 176 176 20 20 (-80) (-80) 276 276,
    scores 0 0 128 (-128) 0 0 128 (-128) 0 0 (-128) 128 0 0 (-128) 128]

def entry237 : Verified where
  hats := 9
  orientation := 822
  stars := [19275, 20481, 7350, 4, 8232, 16, 64, 8832, 1280]
  model := model237
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-164-2304-9344-14906-16960-21845-640`. -/
private def model238 : Model 8 where
  edge := ![(1,0), (0,2), (2,3), (4,0), (3,2), (2,4), (0,5), (6,2), (7,0), (0,6), (2,7), (2,0), (1,2), (4,6), (0,1)]
  normal := ![4, 13, 5, 5, 7, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0]
  weight := ![22, 18, 30, 12, 20, 30, 28, 6, 16, 24, 24, 18, 14, 36, 22]
  coeff := ![
    scores 24 0 (-160) 16 (-16) 160 0 (-24) 0 0 0 24 (-24) 0 0 0,
    scores 14 (-14) 58 (-58) 30 (-30) (-14) 14 30 (-30) (-14) 14 14 (-14) 58 (-58),
    scores 44 4 (-88) 88 16 (-160) 4 44 0 0 (-36) (-12) (-12) (-36) 72 72,
    scores (-10) 10 50 (-50) (-50) 50 10 (-10) (-10) 10 50 (-50) (-50) 50 10 (-10),
    scores 18 18 6 6 (-18) (-18) (-6) (-6) (-54) (-54) 78 78 54 54 (-78) (-78),
    scores (-28) 28 28 (-28) 28 (-28) (-28) 28 (-28) 28 28 (-28) 28 (-28) (-28) 28,
    scores (-54) (-54) 66 66 18 18 (-6) (-6) 54 54 (-66) (-66) (-18) (-18) 6 6,
    scores (-8) 8 40 (-40) (-8) 8 40 (-40) 8 (-8) (-40) 40 8 (-8) (-40) 40]

def entry238 : Verified where
  hats := 8
  orientation := 621
  stars := [19275, 20481, 7350, 20, 8232, 64, 8832, 1280]
  model := model238
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-148-2560-5248-11565-16704-29298-2826`. -/
private def model239 : Model 9 where
  edge := ![(1,0), (2,0), (2,3), (4,0), (5,0), (2,4), (2,6), (7,2), (8,2), (0,7), (0,8), (0,2), (1,2), (4,7), (0,1)]
  normal := ![28, 6, 0, 61, 61, 0, 0, 5, 61, 0, 0, 0, 0, 86, 68]
  weight := ![218, 160, 242, 276, 236, 128, 224, 220, 180, 72, 168, 188, 162, 348, 186]
  coeff := ![
    scores (-276) (-76) (-808) 808 0 0 212 140 (-1504) 112 (-332) (-132) 268 196 696 696,
    scores 194 (-194) 566 (-566) 242 (-242) (-130) 130 242 (-242) (-130) 130 194 (-194) 566 (-566),
    scores 4 (-244) (-1504) 112 0 0 (-100) (-28) 1504 (-112) (-4) 244 100 28 0 0,
    scores (-242) 242 242 (-242) (-242) 242 242 (-242) (-242) 242 242 (-242) (-242) 242 242 (-242),
    scores 496 496 56 56 (-496) (-496) (-56) (-56) (-200) (-200) 752 752 200 200 (-752) (-752),
    scores 236 (-236) 236 (-236) (-236) 236 (-236) 236 236 (-236) 236 (-236) (-236) 236 (-236) 236,
    scores (-224) 224 224 (-224) 224 (-224) (-224) 224 (-224) 224 224 (-224) 224 (-224) (-224) 224,
    scores (-200) (-200) 640 640 496 496 (-56) (-56) 200 200 (-640) (-640) (-496) (-496) 56 56,
    scores 12 (-12) 348 (-348) 12 (-12) 348 (-348) (-12) 12 (-348) 348 (-12) 12 (-348) 348]

def entry239 : Verified where
  hats := 9
  orientation := 876
  stars := [19995, 20481, 6630, 4, 8232, 16, 64, 8832, 1280]
  model := model239
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

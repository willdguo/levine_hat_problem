import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `1-10-164-2304-9344-13107-16960-23644-2825`. -/
private def model240 : Model 8 where
  edge := ![(1,0), (2,0), (2,3), (4,0), (3,0), (2,4), (2,5), (6,2), (7,2), (0,6), (0,7), (0,2), (1,2), (4,6), (0,1)]
  normal := ![3, 2, 0, 4, 4, 0, 0, 1, 7, 0, 0, 0, 0, 6, 6]
  weight := ![20, 14, 22, 20, 20, 10, 22, 20, 14, 10, 16, 16, 14, 30, 16]
  coeff := ![
    scores (-16) 0 (-72) 72 0 0 8 8 (-132) 12 (-20) (-4) 12 12 60 60,
    scores 18 (-18) 50 (-50) 22 (-22) (-10) 10 22 (-22) (-10) 10 18 (-18) 50 (-50),
    scores 4 (-28) (-132) 12 0 0 (-8) (-8) 132 (-12) (-4) 28 8 8 0 0,
    scores (-2) 2 42 (-42) (-42) 42 2 (-2) (-2) 2 42 (-42) (-42) 42 2 (-2),
    scores 40 40 0 0 (-40) (-40) 0 0 (-20) (-20) 60 60 20 20 (-60) (-60),
    scores (-22) 22 22 (-22) 22 (-22) (-22) 22 (-22) 22 22 (-22) 22 (-22) (-22) 22,
    scores (-20) (-20) 60 60 40 40 0 0 20 20 (-60) (-60) (-40) (-40) 0 0,
    scores (-2) 2 30 (-30) (-2) 2 30 (-30) 2 (-2) (-30) 30 2 (-2) (-30) 30]

def entry240 : Verified where
  hats := 8
  orientation := 876
  stars := [19995, 20481, 6630, 20, 8232, 64, 8832, 1280]
  model := model240
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-446-8738-16256-18504-21589-2346`. -/
private def model241 : Model 6 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (3,2), (4,3), (0,5), (4,3), (0,3), (4,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 1, 2, 2, 0, 0, 0, 0, 1, 1, 0, 2, 0, 0, 2]
  weight := ![6, 6, 4, 6, 8, 8, 10, 6, 6, 6, 6, 4, 8, 8, 4]
  coeff := ![
    scores 44 (-44) (-4) 4 0 0 8 (-8) (-4) 4 (-12) 12 0 0 16 (-16),
    scores 2 22 (-6) (-2) (-22) (-2) 2 6 (-22) (-2) 2 6 2 22 (-6) (-2),
    scores (-44) 0 (-8) 12 8 (-12) 44 0 4 (-8) (-8) 4 8 (-4) (-4) 8,
    scores (-18) (-14) 10 (-2) 6 26 (-46) (-10) 30 (-6) 10 (-10) 6 18 2 (-2),
    scores 26 26 (-2) (-2) (-2) (-2) 2 2 2 2 (-2) (-2) (-26) (-26) 2 2,
    scores (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10]

def entry241 : Verified where
  hats := 6
  orientation := 378
  stars := [21829, 10245, 7706, 25010, 680, 64]
  model := model241
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-1955-2580-13440-16724-30824-19`. -/
private def model242 : Model 7 where
  edge := ![(1,0), (2,3), (1,0), (4,3), (5,3), (4,2), (0,2), (3,6), (3,6), (2,6), (2,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 1, 0, 0, 2, 0, 3, 0, 0, 1, 1, 0, 0]
  weight := ![7, 2, 5, 5, 6, 3, 8, 5, 4, 7, 2, 6, 3, 4, 5]
  coeff := ![
    scores 4 (-4) (-12) 12 (-28) 28 8 (-8) (-12) 12 (-8) 8 (-12) 12 4 (-4),
    scores 22 (-2) 4 0 2 (-22) 0 (-4) 2 (-22) 0 (-4) 22 (-2) 4 0,
    scores (-9) 13 9 (-13) 31 1 (-31) (-1) (-9) 1 9 (-1) (-5) (-7) 5 7,
    scores (-13) (-3) (-9) 1 27 1 31 5 (-13) 1 (-9) 5 (-9) (-7) (-5) (-3),
    scores 8 8 2 2 (-8) (-8) (-2) (-2) 8 8 2 2 (-8) (-8) (-2) (-2),
    scores 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6,
    scores (-18) (-6) 0 4 (-18) (-6) 0 4 18 6 0 (-4) 18 6 0 (-4)]

def entry242 : Verified where
  hats := 7
  orientation := 752
  stars := [20549, 10245, 26210, 6554, 40, 16, 1920]
  model := model242
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-2580-11561-13440-16724-21218-2073`. -/
private def model243 : Model 7 where
  edge := ![(1,0), (2,3), (1,0), (4,2), (5,2), (4,3), (0,3), (2,6), (2,6), (3,6), (3,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![2, 0, 0, 1, 1, 0, 0, 0, 4, 1, 1, 2, 0, 0, 0]
  weight := ![8, 2, 8, 4, 10, 6, 10, 8, 6, 6, 6, 8, 4, 6, 4]
  coeff := ![
    scores 2 (-2) (-10) 10 (-34) 34 10 (-10) (-14) 14 (-10) 10 (-18) 18 10 (-10),
    scores 30 (-2) 2 2 2 (-30) (-2) (-2) 2 (-30) (-2) (-2) 30 (-2) 2 2,
    scores (-8) 8 8 8 40 0 16 (-8) (-16) 8 (-40) 0 (-8) (-8) 8 (-8),
    scores (-18) (-2) (-6) (-6) 38 (-2) (-14) 10 (-18) 6 42 2 (-10) (-10) (-14) 2,
    scores 10 10 (-2) (-2) (-10) (-10) 2 2 10 10 (-2) (-2) (-10) (-10) 2 2,
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores (-26) (-2) (-2) (-2) (-26) (-2) (-2) (-2) 26 2 2 2 26 2 2 2]

def entry243 : Verified where
  hats := 7
  orientation := 752
  stars := [20549, 10245, 24986, 7778, 40, 16, 1920]
  model := model243
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-776-3200-6549-26214-28744-2096`. -/
private def model244 : Model 7 where
  edge := ![(1,0), (2,3), (2,0), (4,3), (4,3), (4,2), (0,2), (3,5), (3,6), (2,5), (2,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![14, 0, 0, 5, 7, 0, 8, 0, 20, 0, 4, 5, 7, 0, 0]
  weight := ![60, 12, 48, 32, 48, 28, 52, 36, 34, 40, 30, 44, 26, 32, 38]
  coeff := ![
    scores 8 (-8) (-76) 76 (-224) 224 52 (-52) (-120) 120 (-52) 52 (-96) 96 28 (-28),
    scores 136 16 72 (-48) (-16) (-136) 48 (-72) (-16) (-136) 48 (-72) 136 16 72 (-48),
    scores (-20) 4 20 (-4) 280 (-56) (-280) 56 (-20) (-28) 20 28 0 (-64) 0 64,
    scores (-92) (-12) (-68) 12 208 (-8) 232 16 (-92) 20 (-68) 44 (-72) (-48) (-48) (-24),
    scores 108 12 52 (-44) (-108) (-12) (-52) 44 108 12 52 (-44) (-108) (-12) (-52) 44,
    scores (-76) (-76) 4 4 (-76) (-76) 4 4 76 76 (-4) (-4) 76 76 (-4) (-4),
    scores (-64) 64 (-4) 4 (-64) 64 (-4) 4 64 (-64) 4 (-4) 64 (-64) 4 (-4)]

def entry244 : Verified where
  hats := 7
  orientation := 752
  stars := [20549, 10241, 26214, 6554, 56, 640, 1280]
  model := model244
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-1955-2564-13440-16724-30840-3`. -/
private def model245 : Model 7 where
  edge := ![(1,0), (2,3), (2,0), (4,3), (5,3), (4,2), (0,2), (3,6), (3,6), (2,6), (2,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![7, 0, 0, 0, 7, 0, 12, 0, 11, 0, 0, 2, 7, 0, 0]
  weight := ![44, 12, 32, 28, 20, 16, 32, 20, 28, 32, 16, 30, 14, 18, 26]
  coeff := ![
    scores (-4) 4 (-56) 56 (-148) 148 32 (-32) (-84) 84 (-32) 32 (-68) 68 8 (-8),
    scores 92 4 56 (-32) (-4) (-92) 32 (-56) (-4) (-92) 32 (-56) 92 4 56 (-32),
    scores 0 20 0 (-20) 184 (-28) (-184) 28 (-8) (-28) 8 28 0 (-44) 0 44,
    scores (-56) (-44) (-32) (-20) 128 4 152 28 (-64) 4 (-40) 28 (-56) (-12) (-32) 12,
    scores 44 44 12 12 (-44) (-44) (-12) (-12) 44 44 12 12 (-44) (-44) (-12) (-12),
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-96) (-8) 0 24 (-96) (-8) 0 24 96 8 0 (-24) 96 8 0 (-24)]

def entry245 : Verified where
  hats := 7
  orientation := 752
  stars := [20549, 10241, 26214, 6554, 40, 16, 1920]
  model := model245
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-776-3200-6630-26133-28744-2100`. -/
private def model246 : Model 7 where
  edge := ![(1,0), (2,3), (2,0), (4,2), (4,2), (4,3), (0,3), (2,5), (2,6), (3,5), (3,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 1, 0, 0, 2, 0, 3, 0, 2, 1, 0, 0, 0]
  weight := ![8, 4, 4, 4, 8, 4, 8, 6, 4, 6, 4, 8, 2, 4, 6]
  coeff := ![
    scores 4 (-4) (-16) 16 (-28) 28 8 (-8) (-12) 12 (-8) 8 (-12) 12 0 0,
    scores 20 4 12 (-4) (-4) (-20) 4 (-12) (-4) (-20) 4 (-12) 20 4 12 (-4),
    scores (-4) 8 0 4 40 (-4) 4 0 (-4) 0 (-40) 4 0 (-4) 4 (-8),
    scores (-16) (-4) (-4) (-8) 28 0 (-8) 12 (-16) 4 36 8 (-12) (-16) (-8) 4,
    scores 16 0 8 (-8) (-16) 0 (-8) 8 16 0 8 (-8) (-16) 0 (-8) 8,
    scores (-12) (-12) 0 0 (-12) (-12) 0 0 12 12 0 0 12 12 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry246 : Verified where
  hats := 7
  orientation := 752
  stars := [20549, 10241, 24990, 7778, 56, 640, 1280]
  model := model246
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-2564-13107-13440-16724-19688-519`. -/
private def model247 : Model 7 where
  edge := ![(1,0), (2,3), (2,0), (4,2), (5,2), (4,3), (0,3), (2,6), (2,6), (3,6), (3,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![2, 0, 0, 2, 2, 0, 2, 0, 3, 0, 2, 2, 1, 0, 0]
  weight := ![12, 4, 8, 9, 11, 9, 11, 8, 8, 8, 8, 11, 5, 7, 9]
  coeff := ![
    scores 5 (-5) (-19) 19 (-45) 45 11 (-11) (-23) 23 (-11) 11 (-17) 17 3 (-3),
    scores 30 6 16 (-8) (-6) (-30) 8 (-16) (-6) (-30) 8 (-16) 30 6 16 (-8),
    scores (-8) 0 0 4 64 (-8) 8 4 (-8) (-4) (-64) 8 0 (-4) 8 0,
    scores (-24) (-8) (-8) (-4) 48 0 (-16) 12 (-24) 4 56 8 (-16) (-12) (-16) 0,
    scores 18 18 0 0 (-18) (-18) 0 0 18 18 0 0 (-18) (-18) 0 0,
    scores 11 (-11) 11 (-11) (-11) 11 (-11) 11 11 (-11) 11 (-11) (-11) 11 (-11) 11,
    scores (-32) 0 0 0 (-32) 0 0 0 32 0 0 0 32 0 0 0]

def entry247 : Verified where
  hats := 7
  orientation := 752
  stars := [20549, 10241, 24990, 7778, 40, 16, 1920]
  model := model247
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-2560-11565-13504-16640-21106-2189`. -/
private def model248 : Model 8 where
  edge := ![(1,0), (2,3), (2,0), (4,2), (5,2), (4,3), (0,3), (2,6), (2,7), (3,6), (3,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![3, 0, 0, 2, 1, 0, 2, 0, 3, 0, 2, 2, 1, 0, 0]
  weight := ![12, 4, 8, 8, 12, 8, 12, 8, 8, 8, 8, 10, 6, 6, 10]
  coeff := ![
    scores 8 (-8) (-20) 20 (-48) 48 12 (-12) (-24) 24 (-12) 12 (-16) 16 4 (-4),
    scores 28 4 16 (-8) (-4) (-28) 8 (-16) (-4) (-28) 8 (-16) 28 4 16 (-8),
    scores (-8) 4 0 4 64 (-12) 8 4 (-8) (-4) (-64) 12 0 (-4) 8 (-4),
    scores (-24) (-4) (-8) (-4) 48 (-4) (-16) 12 (-24) 4 56 4 (-16) (-12) (-16) 4,
    scores 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0,
    scores 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12,
    scores (-16) (-16) 0 0 (-16) (-16) 0 0 16 16 0 0 16 16 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0]

def entry248 : Verified where
  hats := 8
  orientation := 752
  stars := [20549, 10241, 24990, 7778, 40, 16, 640, 1280]
  model := model248
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-446-3084-16256-16962-28785-2567`. -/
private def model249 : Model 6 where
  edge := ![(0,1), (3,2), (0,1), (3,0), (4,0), (2,0), (2,3), (3,5), (3,5), (2,5), (2,5), (0,3), (1,3), (0,2), (1,2)]
  normal := ![3, 0, 0, 0, 0, 2, 0, 0, 4, 0, 0, 4, 0, 4, 5]
  weight := ![12, 11, 13, 15, 17, 4, 16, 17, 11, 10, 14, 6, 10, 13, 7]
  coeff := ![
    scores 8 (-8) (-36) 0 42 (-42) 34 2 (-30) (-46) (-22) 14 80 (-4) 20 (-12),
    scores (-8) 8 4 (-4) (-42) 42 (-2) 2 (-42) 42 (-2) 2 (-8) 8 4 (-4),
    scores 13 (-33) (-13) 33 13 3 (-13) (-3) 5 (-13) (-5) 13 (-75) (-1) 75 1,
    scores 22 52 32 (-2) 56 (-18) 2 (-8) (-2) 32 8 (-22) (-32) (-22) (-86) (-12),
    scores 17 (-17) 17 (-17) (-17) 17 (-17) 17 17 (-17) 17 (-17) (-17) 17 (-17) 17,
    scores (-52) (-2) (-4) (-10) (-52) (-2) (-4) (-10) 52 2 4 10 52 2 4 10]

def entry249 : Verified where
  hats := 6
  orientation := 368
  stars := [10301, 20485, 26210, 6602, 16, 1920]
  model := model249
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-2580-11565-13440-16720-21218-2061`. -/
private def model250 : Model 7 where
  edge := ![(0,1), (2,3), (2,1), (4,2), (5,2), (4,3), (0,3), (3,6), (3,6), (2,6), (2,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![10, 0, 0, 1, 0, 0, 8, 0, 7, 0, 0, 2, 7, 0, 0]
  weight := ![32, 8, 24, 18, 20, 10, 28, 16, 20, 24, 12, 16, 18, 8, 26]
  coeff := ![
    scores 104 (-104) (-4) 4 (-40) 40 68 (-68) 16 (-16) 12 (-12) 48 (-48) 52 (-52),
    scores (-32) 80 0 16 (-80) 32 (-16) 0 (-80) 32 (-16) 0 (-32) 80 0 16,
    scores (-4) 0 (-140) 8 140 (-8) 4 0 (-8) (-28) 0 28 0 (-28) 8 28,
    scores (-44) 24 116 (-32) 100 (-48) (-28) 40 (-48) (-4) (-24) 12 (-40) (-4) (-32) 12,
    scores 28 28 8 8 (-28) (-28) (-8) (-8) 28 28 8 8 (-28) (-28) (-8) (-8),
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-72) (-8) 0 16 (-72) (-8) 0 16 72 8 0 (-16) 72 8 0 (-16)]

def entry250 : Verified where
  hats := 7
  orientation := 240
  stars := [20545, 10245, 7710, 25058, 40, 16, 1920]
  model := model250
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-1955-2580-13440-16708-30840-7`. -/
private def model251 : Model 7 where
  edge := ![(0,1), (2,3), (2,1), (4,3), (5,3), (4,2), (0,2), (2,6), (2,6), (3,6), (3,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![2, 0, 0, 0, 0, 0, 2, 0, 1, 0, 2, 0, 1, 0, 0]
  weight := ![8, 4, 4, 3, 5, 3, 5, 4, 4, 4, 4, 5, 3, 1, 7]
  coeff := ![
    scores 23 (-23) (-1) 1 (-7) 7 17 (-17) 3 (-3) 7 (-7) 13 (-13) 9 (-9),
    scores (-6) 18 0 8 (-18) 6 (-8) 0 (-18) 6 (-8) 0 (-6) 18 0 8,
    scores 0 0 0 (-4) 32 0 0 4 0 4 0 0 0 (-4) (-32) 0,
    scores (-12) 4 (-4) 0 20 (-12) (-4) 8 (-12) (-8) (-4) 12 (-12) 0 28 (-4),
    scores 6 6 0 0 (-6) (-6) 0 0 6 6 0 0 (-6) (-6) 0 0,
    scores 5 (-5) 5 (-5) (-5) 5 (-5) 5 5 (-5) 5 (-5) (-5) 5 (-5) 5,
    scores (-16) 0 0 0 (-16) 0 0 0 16 0 0 0 16 0 0 0]

def entry251 : Verified where
  hats := 7
  orientation := 240
  stars := [20545, 10245, 6630, 26138, 40, 16, 1920]
  model := model251
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

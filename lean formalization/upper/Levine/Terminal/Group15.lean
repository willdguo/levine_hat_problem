import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-176-776-6485-12296-19584-26214-273`. -/
private def model180 : Model 7 where
  edge := ![(1,0), (0,2), (3,1), (4,0), (5,2), (2,4), (0,5), (6,2), (3,0), (0,6), (2,3), (2,0), (1,2), (4,6), (0,1)]
  normal := ![1, 8, 3, 4, 3, 0, 0, 0, 3, 0, 0, 0, 0, 1, 0]
  weight := ![10, 12, 16, 8, 12, 18, 16, 4, 8, 14, 12, 10, 8, 22, 14]
  coeff := ![
    scores 20 (-4) (-92) 4 (-4) 92 4 (-20) 0 0 0 8 (-8) 0 0 0,
    scores (-12) 12 48 (-48) 0 0 4 (-4) 0 0 4 (-4) (-12) 12 48 (-48),
    scores 4 20 (-32) 32 (-12) (-76) 24 8 (-16) 16 (-4) (-20) (-24) (-8) 60 28,
    scores 12 (-12) 4 (-4) 12 (-12) 4 (-4) 20 (-20) (-36) 36 20 (-20) (-36) 36,
    scores 12 12 4 4 (-12) (-12) (-4) (-4) (-32) (-32) 48 48 32 32 (-48) (-48),
    scores (-4) 4 28 (-28) 4 (-4) (-28) 28 (-4) 4 28 (-28) 4 (-4) (-28) 28,
    scores (-32) (-32) 40 40 12 12 (-4) (-4) 32 32 (-40) (-40) (-12) (-12) 4 4]

def entry180 : Verified where
  hats := 7
  orientation := 749
  stars := [19275, 20485, 7346, 1284, 8232, 80, 8832]
  model := model180
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `11-824-6485-12416-19584-26214-273`. -/
private def model181 : Model 6 where
  edge := ![(1,0), (0,2), (3,1), (4,0), (5,2), (2,4), (0,5), (5,2), (3,0), (0,5), (2,3), (2,0), (1,2), (4,5), (0,1)]
  normal := ![3, 14, 1, 5, 6, 3, 0, 0, 8, 0, 0, 0, 0, 0, 0]
  weight := ![18, 18, 34, 14, 20, 26, 30, 8, 10, 26, 26, 22, 12, 34, 22]
  coeff := ![
    scores 32 (-16) (-160) 0 0 160 16 (-32) 0 0 0 32 (-32) 0 0 0,
    scores (-26) 26 86 (-86) (-6) 6 18 (-18) (-6) 6 18 (-18) (-26) 26 86 (-86),
    scores 16 28 (-52) 64 (-16) (-132) 20 8 (-40) 28 (-4) (-40) (-32) 4 108 40,
    scores 18 (-18) 2 (-2) 18 (-18) 2 (-2) 50 (-50) (-70) 70 50 (-50) (-70) 70,
    scores 22 22 6 6 (-22) (-22) (-6) (-6) (-46) (-46) 74 74 46 46 (-74) (-74),
    scores (-62) (-42) 118 18 26 6 (-50) 50 42 62 (-18) (-118) (-6) (-26) (-50) 50]

def entry181 : Verified where
  hats := 6
  orientation := 749
  stars := [19275, 20485, 7346, 1284, 8232, 8912]
  model := model181
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-776-4565-14344-19584-26214-281`. -/
private def model182 : Model 7 where
  edge := ![(1,0), (0,2), (3,1), (3,0), (4,2), (2,3), (0,4), (5,2), (6,0), (0,5), (2,6), (2,0), (1,2), (3,5), (0,1)]
  normal := ![5, 30, 8, 6, 9, 0, 0, 0, 9, 0, 0, 0, 1, 8, 0]
  weight := ![32, 46, 62, 24, 36, 54, 50, 18, 30, 48, 44, 24, 20, 70, 50]
  coeff := ![
    scores 84 8 (-304) 20 (-20) 304 (-8) (-84) (-4) 0 0 4 (-4) 0 0 4,
    scores (-60) 60 164 (-164) 0 0 24 (-24) 0 0 24 (-24) (-60) 60 164 (-164),
    scores 2 26 (-102) 98 (-42) (-242) 70 46 (-58) 62 14 (-42) (-86) (-30) 202 82,
    scores 102 (-22) (-54) 70 22 (-102) (-70) 54 (-38) (-162) 86 210 162 38 (-210) (-86),
    scores (-14) 14 86 (-86) 14 (-14) (-86) 86 (-14) 14 86 (-86) 14 (-14) (-86) 86,
    scores (-100) (-100) 136 136 40 40 (-4) (-4) 100 100 (-136) (-136) (-40) (-40) 4 4,
    scores (-14) 14 74 (-74) (-14) 14 74 (-74) 14 (-14) (-74) 74 14 (-14) (-74) 74]

def entry182 : Verified where
  hats := 7
  orientation := 749
  stars := [19275, 20485, 7346, 8236, 80, 8832, 1280]
  model := model182
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-816-2376-15488-20637-26214-2048`. -/
private def model183 : Model 6 where
  edge := ![(1,0), (0,2), (3,1), (3,0), (4,2), (2,3), (0,4), (4,2), (5,0), (0,4), (2,5), (2,0), (1,2), (3,4), (0,1)]
  normal := ![1, 8, 5, 0, 2, 0, 0, 0, 2, 0, 0, 0, 1, 0, 1]
  weight := ![12, 14, 14, 4, 8, 16, 12, 4, 8, 16, 12, 4, 8, 18, 10]
  coeff := ![
    scores 24 20 (-80) 4 (-4) 80 (-20) (-24) (-4) 0 (-4) 8 (-8) 4 0 4,
    scores (-4) 4 44 (-44) 0 0 8 (-8) 0 0 8 (-8) (-4) 4 44 (-44),
    scores (-2) 6 (-30) 26 (-10) (-66) 26 18 (-10) 14 10 (-14) (-34) (-10) 50 26,
    scores 20 (-8) (-12) 16 8 (-20) (-16) 12 (-16) (-44) 24 52 44 16 (-52) (-24),
    scores (-34) (-26) 58 18 10 2 (-18) 22 26 34 (-18) (-58) (-2) (-10) (-22) 18,
    scores (-4) 4 20 (-20) (-4) 4 20 (-20) 4 (-4) (-20) 20 4 (-4) (-20) 20]

def entry183 : Verified where
  hats := 6
  orientation := 749
  stars := [19275, 20485, 7346, 8236, 8912, 1280]
  model := model183
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `1-10-148-2560-5248-10023-16704-30840-256`. -/
private def model184 : Model 8 where
  edge := ![(1,0), (0,2), (2,3), (4,0), (5,2), (2,4), (0,5), (6,2), (7,0), (0,6), (2,7), (2,0), (1,2), (4,6), (0,1)]
  normal := ![1, 7, 4, 1, 6, 0, 0, 0, 5, 0, 0, 0, 0, 1, 0]
  weight := ![16, 12, 20, 8, 12, 18, 14, 6, 12, 16, 14, 12, 6, 24, 10]
  coeff := ![
    scores 4 12 (-100) 4 (-4) 100 (-12) (-4) 0 0 0 16 (-16) 0 0 0,
    scores 12 (-12) 32 (-32) 20 (-20) 0 0 20 (-20) 0 0 12 (-12) 32 (-32),
    scores 28 (-4) (-52) 52 4 (-100) (-4) 28 0 0 (-24) 0 0 (-24) 48 48,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 14 14 2 2 (-14) (-14) (-2) (-2) (-34) (-34) 50 50 34 34 (-50) (-50),
    scores (-2) 2 26 (-26) 2 (-2) (-26) 26 (-2) 2 26 (-26) 2 (-2) (-26) 26,
    scores (-34) (-34) 46 46 14 14 (-2) (-2) 34 34 (-46) (-46) (-14) (-14) 2 2,
    scores (-2) 2 26 (-26) (-2) 2 26 (-26) 2 (-2) (-26) 26 2 (-2) (-26) 26]

def entry184 : Verified where
  hats := 8
  orientation := 621
  stars := [19275, 20481, 7350, 4, 8232, 80, 8832, 1280]
  model := model184
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `1-10-2040-2624-12416-20756-27687-2449`. -/
private def model185 : Model 7 where
  edge := ![(1,0), (0,2), (2,3), (4,0), (5,2), (2,4), (0,5), (5,2), (6,0), (0,5), (2,6), (2,0), (1,2), (4,5), (0,1)]
  normal := ![4, 14, 4, 5, 11, 0, 0, 1, 11, 0, 0, 0, 0, 0, 0]
  weight := ![30, 18, 40, 16, 24, 34, 34, 12, 20, 30, 30, 28, 14, 46, 24]
  coeff := ![
    scores 12 (-4) (-200) 16 (-16) 200 4 (-12) 0 0 4 44 (-44) (-4) 0 0,
    scores 20 (-20) 68 (-68) 40 (-40) (-8) 8 40 (-40) (-8) 8 20 (-20) 68 (-68),
    scores 64 0 (-108) 108 16 (-200) (-20) 44 0 0 (-52) (-12) 8 (-32) 92 92,
    scores (-40) 40 40 (-40) (-40) 40 40 (-40) (-40) 40 40 (-40) (-40) 40 40 (-40),
    scores 28 28 4 4 (-28) (-28) (-4) (-4) (-64) (-64) 96 96 64 64 (-96) (-96),
    scores (-74) (-54) 146 30 38 18 (-62) 54 54 74 (-30) (-146) (-18) (-38) (-54) 62,
    scores (-10) 10 50 (-50) (-10) 10 50 (-50) 10 (-10) (-50) 50 10 (-10) (-50) 50]

def entry185 : Verified where
  hats := 7
  orientation := 621
  stars := [19275, 20481, 7350, 4, 8232, 8912, 1280]
  model := model185
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-176-776-6613-12296-19456-26214-409`. -/
private def model186 : Model 7 where
  edge := ![(1,0), (0,2), (2,3), (4,0), (3,2), (2,4), (0,3), (5,2), (6,0), (0,5), (2,6), (2,0), (1,2), (4,5), (0,1)]
  normal := ![0, 8, 6, 1, 5, 0, 0, 1, 5, 0, 0, 0, 0, 0, 0]
  weight := ![16, 14, 18, 6, 12, 20, 14, 6, 12, 20, 14, 12, 8, 26, 10]
  coeff := ![
    scores 12 20 (-104) 0 0 104 (-20) (-12) 0 0 4 20 (-20) (-4) 0 0,
    scores 14 (-14) 34 (-34) 18 (-18) (-2) 2 18 (-18) (-2) 2 14 (-14) 34 (-34),
    scores 24 0 (-52) 52 0 (-104) 4 28 0 0 (-20) (-4) (-8) (-24) 52 52,
    scores (-20) 20 44 (-44) (-16) 16 (-8) 8 (-20) 20 44 (-44) (-16) 16 (-8) 8,
    scores 12 12 0 0 (-12) (-12) 0 0 (-40) (-40) 52 52 40 40 (-52) (-52),
    scores (-40) (-40) 52 52 12 12 0 0 40 40 (-52) (-52) (-12) (-12) 0 0,
    scores (-2) 2 26 (-26) (-2) 2 26 (-26) 2 (-2) (-26) 26 2 (-2) (-26) 26]

def entry186 : Verified where
  hats := 7
  orientation := 621
  stars := [19275, 20481, 7350, 84, 8232, 8832, 1280]
  model := model186
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-776-3200-6630-26197-28680-2100`. -/
private def model187 : Model 7 where
  edge := ![(1,0), (2,0), (2,3), (0,3), (4,2), (3,2), (0,4), (2,5), (6,0), (5,0), (2,6), (0,2), (1,2), (3,5), (0,1)]
  normal := ![1, 0, 0, 1, 4, 0, 0, 1, 4, 0, 0, 0, 1, 6, 4]
  weight := ![14, 10, 16, 16, 12, 6, 10, 16, 12, 6, 10, 10, 8, 20, 10]
  coeff := ![
    scores 4 16 (-4) 88 (-88) 4 (-16) (-4) 0 4 8 12 (-12) (-8) (-4) 0,
    scores 12 (-12) 32 (-32) 16 (-16) (-4) 4 16 (-16) (-4) 4 12 (-12) 32 (-32),
    scores 16 4 (-44) 48 88 (-4) 4 16 0 (-4) (-20) 0 0 (-20) (-44) (-40),
    scores (-6) 26 (-26) (-58) (-26) 6 58 26 (-46) (-14) 14 (-18) 14 46 18 (-14),
    scores 2 (-2) 22 (-22) (-2) 2 (-22) 22 2 (-2) 22 (-22) (-2) 2 (-22) 22,
    scores (-30) (-30) (-2) (-2) 10 10 (-42) (-42) 30 30 2 2 (-10) (-10) 42 42,
    scores 2 (-2) 22 (-22) 2 (-2) 22 (-22) (-2) 2 (-22) 22 (-2) 2 (-22) 22]

def entry187 : Verified where
  hats := 7
  orientation := 822
  stars := [19275, 20481, 7350, 8236, 80, 8832, 1280]
  model := model187
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-176-5192-10965-23296-25902-174`. -/
private def model188 : Model 6 where
  edge := ![(1,0), (2,0), (2,3), (0,4), (5,2), (4,2), (0,5), (2,3), (4,0), (3,0), (2,4), (0,2), (1,2), (3,4), (0,1)]
  normal := ![0, 8, 4, 1, 8, 1, 0, 1, 2, 1, 0, 0, 0, 0, 0]
  weight := ![14, 14, 20, 10, 8, 22, 12, 4, 14, 16, 18, 14, 8, 24, 10]
  coeff := ![
    scores (-12) 0 4 104 (-104) (-4) 0 12 0 (-4) (-8) (-4) 4 8 4 0,
    scores 12 (-12) 32 (-32) 16 (-16) (-4) 4 16 (-16) (-4) 4 12 (-12) 32 (-32),
    scores 4 (-40) (-56) 52 108 0 (-40) 4 4 0 16 20 20 16 (-56) (-52),
    scores 16 56 (-24) (-64) (-32) 8 24 (-16) (-56) (-16) 64 24 (-8) 32 16 (-24),
    scores (-16) (-8) 24 (-40) 8 16 40 (-24) 40 32 (-88) (-24) (-32) (-40) 24 88,
    scores (-4) 4 20 (-20) 4 (-4) (-20) 20 (-4) 4 20 (-20) 4 (-4) (-20) 20]

def entry188 : Verified where
  hats := 6
  orientation := 822
  stars := [19275, 20481, 7350, 8836, 9512, 80]
  model := model188
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-176-2120-7710-25957-29568-2052`. -/
private def model189 : Model 6 where
  edge := ![(1,0), (2,0), (2,3), (0,4), (3,2), (4,2), (0,3), (2,3), (5,0), (3,0), (2,5), (0,2), (1,2), (3,4), (0,1)]
  normal := ![2, 11, 5, 0, 6, 0, 0, 2, 6, 2, 0, 0, 0, 0, 0]
  weight := ![19, 18, 27, 6, 13, 24, 21, 10, 17, 24, 21, 16, 11, 30, 15]
  coeff := ![
    scores (-20) (-20) (-8) 136 (-136) 8 20 20 0 (-8) (-24) (-8) 8 24 8 0,
    scores 15 (-15) 45 (-45) 23 (-23) (-7) 7 23 (-23) (-7) 7 15 (-15) 45 (-45),
    scores 12 (-36) (-72) 72 140 (-4) (-40) 8 4 (-4) 4 20 24 8 (-72) (-64),
    scores 9 79 (-3) (-125) (-35) 3 (-11) 3 (-79) (-9) 125 3 (-3) 35 (-3) 11,
    scores (-12) (-12) 0 0 12 12 0 0 48 48 (-60) (-60) (-48) (-48) 60 60,
    scores (-4) 4 38 (-38) (-4) 4 38 (-38) 4 (-4) (-38) 38 4 (-4) (-38) 38]

def entry189 : Verified where
  hats := 6
  orientation := 822
  stars := [19275, 20481, 7350, 8916, 8232, 1280]
  model := model189
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `1-10-148-2560-10022-21953-30840-518`. -/
private def model190 : Model 7 where
  edge := ![(1,0), (2,0), (3,1), (0,4), (5,2), (4,2), (0,5), (2,1), (6,0), (1,0), (2,6), (0,2), (1,2), (1,4), (0,1)]
  normal := ![3, 5, 5, 2, 2, 0, 0, 2, 6, 0, 0, 0, 0, 0, 0]
  weight := ![16, 10, 16, 4, 16, 14, 16, 8, 12, 18, 12, 12, 12, 22, 12]
  coeff := ![
    scores (-12) (-12) (-12) 100 (-100) 12 12 12 0 0 (-24) (-8) 8 24 0 0,
    scores 32 32 8 (-104) (-12) (-12) 4 (-12) (-32) (-32) 56 40 12 12 60 (-52),
    scores (-24) 8 (-40) 40 84 4 12 (-20) (-16) 16 16 0 (-4) 12 (-28) (-60),
    scores 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16,
    scores (-12) (-12) 4 4 12 12 (-4) (-4) 32 32 (-40) (-40) (-32) (-32) 40 40,
    scores 0 0 32 (-32) 0 0 (-32) 32 0 0 32 (-32) 0 0 (-32) 32,
    scores 0 0 24 (-24) 0 0 24 (-24) 0 0 (-24) 24 0 0 (-24) 24]

def entry190 : Verified where
  hats := 7
  orientation := 958
  stars := [19275, 29317, 7346, 4, 8232, 80, 1280]
  model := model190
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `11-888-6310-13056-19584-25685-546`. -/
private def model191 : Model 6 where
  edge := ![(1,0), (3,2), (1,0), (4,2), (3,5), (4,3), (2,5), (0,3), (2,5), (0,2), (3,5), (0,2), (1,2), (0,4), (1,3)]
  normal := ![1, 4, 2, 0, 2, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0]
  weight := ![6, 6, 8, 2, 4, 8, 6, 2, 6, 8, 8, 4, 4, 10, 6]
  coeff := ![
    scores 10 38 (-10) (-14) (-18) 10 2 (-2) (-38) (-10) 14 10 (-10) 18 2 (-2),
    scores 24 (-24) (-4) 4 4 (-4) 0 0 4 (-4) 0 0 24 (-24) (-4) 4,
    scores (-12) (-28) 4 12 (-4) (-12) 36 4 8 0 (-8) 8 (-16) 16 (-8) 0,
    scores 2 (-10) 2 (-2) 22 2 (-34) 2 2 (-2) 10 (-2) (-2) 34 (-2) (-22),
    scores 0 0 4 4 0 0 (-4) (-4) 20 20 (-16) (-16) (-20) (-20) 16 16,
    scores (-24) 24 4 (-4) (-4) 4 0 0 4 (-4) 0 0 24 (-24) (-4) 4]

def entry191 : Verified where
  hats := 6
  orientation := 976
  stars := [10885, 20485, 6986, 17586, 8232, 1360]
  model := model191
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

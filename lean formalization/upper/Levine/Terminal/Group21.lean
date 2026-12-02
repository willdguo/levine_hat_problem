import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `1-10-1971-2580-13440-16708-30824-3`. -/
private def model252 : Model 7 where
  edge := ![(1,0), (2,3), (1,3), (4,3), (5,3), (4,2), (0,2), (3,6), (3,6), (2,6), (2,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![3, 0, 0, 1, 0, 0, 2, 0, 3, 0, 0, 1, 2, 0, 0]
  weight := ![10, 2, 8, 6, 8, 4, 10, 6, 6, 8, 4, 6, 6, 4, 8]
  coeff := ![
    scores 14 (-14) (-22) 22 (-34) 34 2 (-2) (-14) 14 (-18) 18 (-6) 6 (-2) 2,
    scores 28 (-8) 4 0 8 (-28) 0 (-4) 8 (-28) 0 (-4) 28 (-8) 4 0,
    scores (-12) 16 12 (-16) 40 (-4) (-40) 4 (-12) 0 12 0 (-8) (-4) 8 4,
    scores (-24) 8 (-4) (-4) 28 4 48 (-8) (-24) 8 (-4) (-4) (-20) 4 0 (-8),
    scores 10 10 2 2 (-10) (-10) (-2) (-2) 10 10 2 2 (-10) (-10) (-2) (-2),
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
    scores (-24) (-4) 0 4 (-24) (-4) 0 4 24 4 0 (-4) 24 4 0 (-4)]

def entry252 : Verified where
  hats := 7
  orientation := 624
  stars := [20545, 10245, 26210, 6558, 40, 16, 1920]
  model := model252
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-840-3200-6566-26197-28680-2100`. -/
private def model253 : Model 7 where
  edge := ![(1,0), (2,3), (1,3), (4,2), (4,2), (4,3), (0,3), (2,5), (2,6), (3,5), (3,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![7, 2, 0, 2, 1, 0, 2, 0, 7, 2, 0, 2, 1, 0, 0]
  weight := ![18, 6, 20, 8, 18, 10, 24, 12, 14, 14, 12, 14, 12, 12, 14]
  coeff := ![
    scores 32 (-32) (-44) 44 (-68) 68 8 (-8) (-20) 20 (-40) 40 (-16) 16 4 (-4),
    scores 64 (-12) 0 4 12 (-64) (-4) 0 12 (-64) (-4) 0 64 (-12) 0 4,
    scores (-20) 16 20 0 84 (-8) 20 (-16) (-20) 16 (-84) 8 (-20) 0 20 (-16),
    scores (-60) 28 8 (-32) 60 4 (-8) 0 (-60) 28 112 (-24) (-44) (-4) (-8) 0,
    scores 36 0 16 (-20) (-36) 0 (-16) 20 36 0 16 (-20) (-36) 0 (-16) 20,
    scores (-26) (-26) 2 2 (-26) (-26) 2 2 26 26 (-2) (-2) 26 26 (-2) (-2),
    scores (-26) 26 (-2) 2 (-26) 26 (-2) 2 26 (-26) 2 (-2) 26 (-26) 2 (-2)]

def entry253 : Verified where
  hats := 7
  orientation := 624
  stars := [20545, 10245, 24986, 7782, 56, 640, 1280]
  model := model253
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-2580-11561-13440-16720-21222-2073`. -/
private def model254 : Model 7 where
  edge := ![(1,0), (2,3), (1,3), (4,2), (5,2), (4,3), (0,3), (2,6), (2,6), (3,6), (3,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![13, 4, 0, 1, 1, 0, 0, 0, 12, 0, 4, 6, 6, 0, 0]
  weight := ![36, 8, 36, 14, 36, 22, 36, 28, 20, 28, 28, 18, 20, 18, 28]
  coeff := ![
    scores 48 (-48) (-80) 80 (-120) 120 8 (-8) (-48) 48 (-64) 64 (-24) 24 (-8) 8,
    scores 108 (-36) 0 0 36 (-108) 0 0 36 (-108) 0 0 108 (-36) 0 0,
    scores (-40) 48 36 12 152 (-16) 44 (-12) (-44) 12 (-152) 16 (-36) (-12) 40 (-48),
    scores (-84) 44 8 (-40) 108 12 (-32) (-16) (-120) 40 196 (-44) (-80) 16 4 (-12),
    scores 36 36 (-8) (-8) (-36) (-36) 8 8 36 36 (-8) (-8) (-36) (-36) 8 8,
    scores 36 (-36) 36 (-36) (-36) 36 (-36) 36 36 (-36) 36 (-36) (-36) 36 (-36) 36,
    scores (-104) (-8) 8 (-8) (-104) (-8) 8 (-8) 104 8 (-8) 8 104 8 (-8) 8]

def entry254 : Verified where
  hats := 7
  orientation := 624
  stars := [20545, 10245, 24986, 7782, 40, 16, 1920]
  model := model254
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-947-5140-12480-19200-27756-2458`. -/
private def model255 : Model 7 where
  edge := ![(1,0), (2,3), (1,3), (3,4), (5,2), (2,4), (0,3), (4,2), (3,6), (4,3), (2,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![13, 0, 9, 10, 0, 0, 0, 0, 9, 0, 0, 9, 1, 1, 12]
  weight := ![44, 22, 24, 33, 51, 29, 53, 32, 32, 28, 34, 19, 45, 41, 25]
  coeff := ![
    scores 79 (-79) (-77) 77 (-167) 167 (-11) 11 (-61) 61 (-117) 117 (-27) 27 29 (-29),
    scores 128 (-8) (-2) (-42) 8 (-128) 42 2 8 (-128) 42 2 128 (-8) (-2) (-42),
    scores (-62) 62 (-232) 28 110 (-150) 56 (-68) 62 142 28 (-28) (-22) 34 60 (-20),
    scores (-128) 12 258 (-10) 44 (-128) (-46) (-2) (-4) 164 6 (-34) (-96) (-40) (-34) 38,
    scores (-2) (-2) 0 0 122 122 8 8 (-122) (-122) (-8) (-8) 2 2 0 0,
    scores 51 (-51) 51 (-51) (-51) 51 (-51) 51 51 (-51) 51 (-51) (-51) 51 (-51) 51,
    scores (-66) 66 2 (-2) (-66) 66 2 (-2) 66 (-66) (-2) 2 66 (-66) (-2) 2]

def entry255 : Verified where
  hats := 7
  orientation := 554
  stars := [20545, 10245, 7346, 25422, 680, 16, 1280]
  model := model255
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-5312-11565-19200-29298-778`. -/
private def model256 : Model 7 where
  edge := ![(1,0), (2,3), (2,3), (4,2), (5,2), (4,3), (0,3), (3,4), (3,6), (2,4), (2,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![4, 0, 5, 2, 0, 0, 0, 0, 4, 0, 0, 2, 0, 0, 5]
  weight := ![18, 10, 8, 9, 17, 9, 17, 11, 11, 11, 11, 6, 16, 16, 6]
  coeff := ![
    scores 21 (-21) (-25) 25 (-57) 57 (-11) 11 (-23) 23 (-45) 45 (-13) 13 9 (-9),
    scores 40 4 8 (-28) (-4) (-40) 28 (-8) (-4) (-40) 28 (-8) 40 4 8 (-28),
    scores (-8) 20 (-88) 16 88 (-16) 8 (-20) (-8) 0 0 (-4) 0 4 8 0,
    scores (-44) (-4) 88 4 52 0 (-8) 0 (-44) 16 0 (-16) (-36) (-20) (-8) 20,
    scores (-4) (-4) 0 0 (-40) (-40) 0 0 40 40 0 0 4 4 0 0,
    scores 17 (-17) 17 (-17) (-17) 17 (-17) 17 17 (-17) 17 (-17) (-17) 17 (-17) 17,
    scores (-22) 22 0 0 (-22) 22 0 0 22 (-22) 0 0 22 (-22) 0 0]

def entry256 : Verified where
  hats := 7
  orientation := 624
  stars := [20545, 10241, 7710, 25062, 680, 16, 1280]
  model := model256
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-840-6549-12360-19456-26150-409`. -/
private def model257 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (3,4), (3,5), (2,4), (2,4), (3,6), (3,5), (2,6), (2,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 0, 1, 1, 0, 4, 1, 1, 1, 1, 0, 0]
  weight := ![8, 4, 8, 4, 8, 4, 8, 8, 4, 8, 4, 8, 4, 4, 4]
  coeff := ![
    scores 24 (-24) 0 0 8 (-8) 0 0 8 (-8) 0 0 24 (-24) 0 0,
    scores (-4) 28 4 4 (-28) 4 (-4) (-4) (-28) 4 (-4) (-4) (-4) 28 4 4,
    scores 12 (-4) (-12) 4 4 4 (-4) (-4) 4 (-12) (-4) 12 (-36) (-4) 36 4,
    scores 16 0 8 (-8) 16 16 8 8 16 0 8 (-8) (-32) 0 (-40) (-8),
    scores (-16) 0 8 (-8) 16 0 (-8) 8 (-16) 0 8 (-8) 16 0 (-8) 8,
    scores (-16) 16 (-8) 8 0 0 8 (-8) 0 0 (-8) 8 16 (-16) 8 (-8),
    scores (-16) (-16) 0 0 (-16) (-16) 0 0 16 16 0 0 16 16 0 0]

def entry257 : Verified where
  hats := 7
  orientation := 256
  stars := [20485, 10245, 26210, 6554, 104, 1296, 640]
  model := model257
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-840-6566-12360-19456-26133-413`. -/
private def model258 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (3,4), (3,4), (2,4), (2,5), (3,6), (3,5), (2,6), (2,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 0, 1, 1, 0, 4, 1, 1, 1, 1, 0, 0]
  weight := ![8, 4, 8, 4, 8, 4, 8, 8, 4, 8, 4, 8, 4, 4, 4]
  coeff := ![
    scores 24 (-24) 0 0 8 (-8) 0 0 8 (-8) 0 0 24 (-24) 0 0,
    scores (-4) 28 4 4 (-28) 4 (-4) (-4) (-28) 4 (-4) (-4) (-4) 28 4 4,
    scores 12 (-4) (-12) 4 4 4 (-4) (-4) 4 (-12) (-4) 12 (-36) (-4) 36 4,
    scores 16 0 8 (-8) 16 16 8 8 16 0 8 (-8) (-32) 0 (-40) (-8),
    scores (-16) 0 (-8) 8 16 0 8 (-8) (-16) 0 (-8) 8 16 0 8 (-8),
    scores (-16) 16 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 16 (-16) (-8) 8,
    scores (-16) (-16) 0 0 (-16) (-16) 0 0 16 16 0 0 16 16 0 0]

def entry258 : Verified where
  hats := 7
  orientation := 256
  stars := [20485, 10245, 26210, 6554, 56, 1344, 640]
  model := model258
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-840-6549-12360-19584-26150-281`. -/
private def model259 : Model 8 where
  edge := ![(0,1), (3,2), (0,1), (3,4), (3,5), (2,4), (2,6), (3,7), (3,7), (2,7), (2,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 1, 0, 1, 0, 2, 0, 1, 1, 0, 0, 0]
  weight := ![6, 2, 4, 3, 5, 3, 5, 4, 4, 4, 4, 5, 1, 3, 3]
  coeff := ![
    scores 14 (-14) 0 0 6 (-6) 4 (-4) 6 (-6) 4 (-4) 14 (-14) 0 0,
    scores (-2) 18 0 4 (-18) 2 (-4) 0 (-18) 2 (-4) 0 (-2) 18 0 4,
    scores 8 (-4) (-8) 4 4 0 (-4) 0 4 (-4) (-4) 4 (-24) 0 24 0,
    scores 12 (-4) 8 (-8) 8 8 4 4 8 4 4 0 (-20) 0 (-24) (-4),
    scores (-6) (-6) 0 0 6 6 0 0 (-6) (-6) 0 0 6 6 0 0,
    scores (-5) 5 (-5) 5 5 (-5) 5 (-5) (-5) 5 (-5) 5 5 (-5) 5 (-5),
    scores (-5) 5 5 (-5) 5 (-5) (-5) 5 (-5) 5 5 (-5) 5 (-5) (-5) 5,
    scores (-16) 0 0 0 (-16) 0 0 0 16 0 0 0 16 0 0 0]

def entry259 : Verified where
  hats := 8
  orientation := 256
  stars := [20485, 10245, 26210, 6554, 40, 16, 64, 1920]
  model := model259
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-840-6173-13056-19584-25702-537`. -/
private def model260 : Model 7 where
  edge := ![(1,0), (2,3), (1,0), (4,2), (5,2), (4,3), (5,6), (3,6), (3,5), (2,6), (2,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![7, 6, 2, 7, 15, 0, 0, 0, 8, 0, 0, 8, 0, 0, 18]
  weight := ![50, 26, 36, 48, 32, 38, 54, 34, 32, 24, 54, 30, 34, 56, 20]
  coeff := ![
    scores (-32) 32 0 0 (-140) 140 (-28) 28 (-140) 140 (-28) 28 (-32) 32 0 0,
    scores 172 0 (-12) (-40) 0 (-172) 40 12 0 (-172) 40 12 172 0 (-12) (-40),
    scores (-40) (-16) (-248) (-8) 248 8 40 16 (-68) 36 36 (-76) (-36) 76 68 (-36),
    scores (-74) (-98) 206 102 154 50 (-22) (-46) (-54) (-30) (-78) 26 (-130) (-26) (-2) 22,
    scores 86 86 10 10 (-86) (-86) (-10) (-10) 86 86 10 10 (-86) (-86) (-10) (-10),
    scores 0 0 0 0 (-172) 172 44 (-44) 172 (-172) (-44) 44 0 0 0 0,
    scores (-112) (-4) 44 (-64) (-4) (-112) (-64) 44 4 112 64 (-44) 112 4 (-44) 64]

def entry260 : Verified where
  hats := 7
  orientation := 752
  stars := [20485, 10245, 7706, 24994, 40, 1360, 704]
  model := model260
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-840-6246-13056-19584-25629-541`. -/
private def model261 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (2,4), (6,5), (3,4), (3,5), (3,6), (3,5), (2,6), (2,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![7, 0, 18, 7, 15, 0, 0, 0, 8, 0, 0, 8, 0, 6, 2]
  weight := ![50, 26, 36, 38, 54, 48, 32, 24, 54, 34, 32, 30, 34, 56, 20]
  coeff := ![
    scores 140 (-140) 28 (-28) 32 (-32) 0 0 32 (-32) 0 0 140 (-140) 28 (-28),
    scores 0 172 (-40) (-12) (-172) 0 12 40 (-172) 0 12 40 0 172 (-40) (-12),
    scores 14 18 (-66) 66 66 (-66) (-14) (-18) 10 6 194 62 (-194) (-62) (-10) (-6),
    scores 108 (-24) 48 (-36) 100 16 56 (-76) 104 108 (-260) (-48) (-208) 4 52 56,
    scores (-86) (-86) 10 10 86 86 (-10) (-10) (-86) (-86) 10 10 86 86 (-10) (-10),
    scores (-172) 172 (-44) 44 0 0 0 0 0 0 0 0 172 (-172) 44 (-44),
    scores (-4) (-112) 64 (-44) (-112) (-4) (-44) 64 112 4 44 (-64) 4 112 (-64) 44]

def entry261 : Verified where
  hats := 7
  orientation := 288
  stars := [20485, 10245, 7690, 25058, 40, 1360, 656]
  model := model261
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-840-6318-13056-19584-25685-554`. -/
private def model262 : Model 8 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (3,5), (4,3), (2,6), (4,3), (2,7), (4,2), (3,7), (1,2), (0,2), (1,3), (0,3)]
  normal := ![3, 0, 2, 2, 1, 0, 0, 0, 3, 0, 0, 2, 1, 0, 2]
  weight := ![12, 4, 8, 8, 12, 8, 12, 8, 8, 8, 8, 6, 10, 10, 6]
  coeff := ![
    scores 36 (-36) 8 (-8) 4 (-4) 0 0 4 (-4) 0 0 36 (-36) 8 (-8),
    scores (-4) 36 (-8) 0 (-36) 4 0 8 (-36) 4 0 8 (-4) 36 (-8) 0,
    scores (-16) (-36) (-16) 12 8 (-4) 56 (-4) 16 (-12) (-16) 4 (-24) 36 (-8) 4,
    scores (-8) (-36) 16 (-4) 16 12 (-56) (-4) 24 4 16 (-12) (-16) 36 8 4,
    scores 32 32 0 0 0 0 0 0 0 0 0 0 (-32) (-32) 0 0,
    scores (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12),
    scores (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0]

def entry262 : Verified where
  hats := 8
  orientation := 346
  stars := [20485, 10245, 6986, 25778, 680, 16, 64, 1280]
  model := model262
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-840-6357-13056-19456-25646-686`. -/
private def model263 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (3,5), (4,3), (2,6), (6,3), (2,5), (6,2), (3,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1]
  weight := ![4, 2, 2, 3, 5, 3, 5, 3, 3, 3, 3, 2, 4, 4, 2]
  coeff := ![
    scores 12 (-12) 4 (-4) 0 0 0 0 0 0 0 0 12 (-12) 4 (-4),
    scores 0 12 (-4) 0 (-12) 0 0 4 (-12) 0 0 4 0 12 (-4) 0,
    scores (-6) (-14) (-6) 6 2 (-2) 22 (-2) 6 (-6) (-6) 2 (-10) 14 (-2) 2,
    scores (-2) (-14) 6 (-2) 6 6 (-22) (-2) 10 2 6 (-6) (-6) 14 2 2,
    scores 6 6 0 0 (-6) (-6) 0 0 6 6 0 0 (-6) (-6) 0 0,
    scores (-11) 11 (-5) 5 (-1) 1 5 (-5) 1 (-1) (-5) 5 11 (-11) 5 (-5),
    scores 1 11 5 (-5) 11 1 (-5) 5 (-11) (-1) 5 (-5) (-1) (-11) (-5) 5]

def entry263 : Verified where
  hats := 7
  orientation := 346
  stars := [20485, 10245, 6986, 25778, 40, 1296, 704]
  model := model263
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-48-840-6318-13056-19584-25685-554`. -/
private def model204 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (4,2), (3,5), (4,3), (2,5), (4,3), (2,6), (4,2), (3,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
  weight := ![2, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 2, 0]
  coeff := ![
    scores 4 (-4) 4 (-4) 0 0 0 0 0 0 0 0 4 (-4) 4 (-4),
    scores 0 4 (-4) 0 (-4) 0 0 4 (-4) 0 0 4 0 4 (-4) 0,
    scores (-4) (-4) 0 4 0 (-4) 8 0 0 (-4) 0 0 (-4) 4 0 4,
    scores 0 (-4) 0 0 4 4 (-8) (-4) 4 4 0 (-4) 0 4 0 0,
    scores 4 4 0 0 0 0 0 0 0 0 0 0 (-4) (-4) 0 0,
    scores (-2) 2 0 0 2 (-2) 0 0 (-2) 2 0 0 2 (-2) 0 0,
    scores (-2) 2 0 0 (-2) 2 0 0 2 (-2) 0 0 2 (-2) 0 0]

def entry204 : Verified where
  hats := 7
  orientation := 346
  stars := [20485, 10245, 6986, 25778, 680, 80, 1280]
  model := model204
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-776-6549-12360-19584-26214-273`. -/
private def model205 : Model 7 where
  edge := ![(0,1), (3,2), (0,2), (3,4), (3,4), (2,4), (2,4), (3,5), (3,6), (2,5), (2,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
  weight := ![4, 0, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores 12 (-12) 0 0 4 (-4) 0 0 4 (-4) 0 0 12 (-12) 0 0,
    scores 0 8 (-4) 4 (-8) 0 (-4) 4 (-8) 0 (-4) 4 0 8 (-4) 4,
    scores 0 4 0 (-4) 0 4 0 (-4) 0 4 0 (-4) (-16) 4 16 (-4),
    scores 4 0 4 0 4 0 4 0 4 0 4 0 (-12) 0 (-12) 0,
    scores (-8) 0 0 0 8 0 0 0 (-8) 0 0 0 8 0 0 0,
    scores (-4) (-4) 0 0 (-4) (-4) 0 0 4 4 0 0 4 4 0 0,
    scores (-4) 4 0 0 (-4) 4 0 0 4 (-4) 0 0 4 (-4) 0 0]

def entry205 : Verified where
  hats := 7
  orientation := 256
  stars := [20485, 10241, 26214, 6554, 120, 640, 1280]
  model := model205
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-200-768-6429-12288-19584-26214-281`. -/
private def model206 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (3,4), (3,5), (2,4), (2,5), (3,6), (3,7), (2,6), (2,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0]
  weight := ![6, 2, 4, 3, 3, 3, 3, 3, 3, 3, 3, 4, 2, 2, 4]
  coeff := ![
    scores 16 (-16) 0 0 4 (-4) 4 (-4) 4 (-4) 4 (-4) 16 (-16) 0 0,
    scores 0 12 (-4) 8 (-12) 0 (-8) 4 (-12) 0 (-8) 4 0 12 (-4) 8,
    scores 0 4 0 (-4) 0 0 0 0 0 0 0 0 (-24) 4 24 (-4),
    scores 8 0 4 (-4) 8 4 4 0 8 4 4 0 (-16) 0 (-20) (-4),
    scores (-6) (-6) 0 0 6 6 0 0 (-6) (-6) 0 0 6 6 0 0,
    scores (-6) 6 0 0 6 (-6) 0 0 (-6) 6 0 0 6 (-6) 0 0,
    scores (-6) (-6) 0 0 (-6) (-6) 0 0 6 6 0 0 6 6 0 0,
    scores (-6) 6 0 0 (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0]

def entry206 : Verified where
  hats := 8
  orientation := 256
  stars := [20485, 10241, 26214, 6554, 40, 80, 640, 1280]
  model := model206
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-776-6566-12360-19584-26197-290`. -/
private def model207 : Model 7 where
  edge := ![(1,0), (3,2), (3,0), (2,4), (2,4), (3,4), (3,4), (3,5), (3,6), (2,5), (2,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0]
  weight := ![4, 0, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores (-4) 4 0 0 (-12) 12 0 0 (-12) 12 0 0 (-4) 4 0 0,
    scores 8 0 4 (-4) 0 (-8) 4 (-4) 0 (-8) 4 (-4) 8 0 4 (-4),
    scores 4 0 (-4) 0 4 0 (-4) 0 4 0 12 0 (-12) 0 (-4) 0,
    scores 8 (-4) 0 4 8 (-4) 0 4 8 (-4) (-16) 4 (-8) (-4) 0 4,
    scores (-8) 0 0 0 8 0 0 0 (-8) 0 0 0 8 0 0 0,
    scores (-4) (-4) 0 0 (-4) (-4) 0 0 4 4 0 0 4 4 0 0,
    scores (-4) 4 0 0 (-4) 4 0 0 4 (-4) 0 0 4 (-4) 0 0]

def entry207 : Verified where
  hats := 7
  orientation := 896
  stars := [20485, 10241, 7706, 25062, 120, 640, 1280]
  model := model207
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-200-768-6446-12288-19584-26197-298`. -/
private def model208 : Model 8 where
  edge := ![(0,1), (3,2), (0,2), (4,3), (2,5), (4,2), (3,5), (6,3), (2,7), (6,2), (3,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 16 (-16) 0 0 0 0 0 0 0 0 0 0 16 (-16) 0 0,
    scores 4 12 (-4) 4 (-12) (-4) (-4) 4 (-12) (-4) (-4) 4 4 12 (-4) 4,
    scores (-12) (-12) 28 (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) (-12) 20 (-4) (-4),
    scores (-8) (-16) (-24) 0 8 0 8 0 8 0 8 0 (-8) 16 8 0,
    scores 8 8 0 0 (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores 8 8 0 0 8 8 0 0 (-8) (-8) 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry208 : Verified where
  hats := 8
  orientation := 346
  stars := [20485, 10241, 25398, 7370, 40, 80, 640, 1280]
  model := model208
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-840-6357-12800-19584-25902-558`. -/
private def model209 : Model 7 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (3,5), (4,3), (2,5), (5,3), (2,6), (5,2), (3,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
  weight := ![2, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 2, 2, 0]
  coeff := ![
    scores 4 (-4) 4 (-4) 0 0 0 0 0 0 0 0 4 (-4) 4 (-4),
    scores 0 4 (-4) 0 (-4) 0 0 4 (-4) 0 0 4 0 4 (-4) 0,
    scores (-4) (-4) 0 4 0 (-4) 8 0 0 (-4) 0 0 (-4) 4 0 4,
    scores 0 (-4) 0 0 4 4 (-8) (-4) 4 4 0 (-4) 0 4 0 0,
    scores 2 2 0 0 (-2) (-2) 0 0 2 2 0 0 (-2) (-2) 0 0,
    scores 0 4 0 0 4 0 0 0 (-4) 0 0 0 0 (-4) 0 0,
    scores (-2) 2 0 0 (-2) 2 0 0 2 (-2) 0 0 2 (-2) 0 0]

def entry209 : Verified where
  hats := 7
  orientation := 346
  stars := [20485, 10241, 6990, 25778, 40, 720, 1280]
  model := model209
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-200-7453-13056-18560-26214-25`. -/
private def model210 : Model 7 where
  edge := ![(0,1), (3,2), (3,2), (2,4), (2,5), (3,4), (3,5), (3,4), (3,6), (2,4), (2,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 0, 2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 2]
  weight := ![8, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 2, 6, 6, 2]
  coeff := ![
    scores 16 (-16) 12 (-12) 0 0 4 (-4) 0 0 4 (-4) 16 (-16) 12 (-12),
    scores 0 16 (-12) 4 (-16) 0 (-4) 12 (-16) 0 (-4) 12 0 16 (-12) 4,
    scores 0 4 0 4 0 (-4) 0 (-4) 0 (-4) 32 (-4) (-32) 4 0 4,
    scores 16 (-4) 0 4 16 4 0 (-4) 16 4 (-32) (-4) (-16) (-4) 0 4,
    scores (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry210 : Verified where
  hats := 7
  orientation := 384
  stars := [20481, 10241, 7710, 25062, 680, 80, 1280]
  model := model210
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-200-7470-13056-18560-26197-42`. -/
private def model211 : Model 7 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (3,5), (4,3), (2,5), (4,3), (2,6), (4,2), (3,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 0, 2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 2]
  weight := ![8, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 2, 6, 6, 2]
  coeff := ![
    scores 16 (-16) 12 (-12) 0 0 4 (-4) 0 0 4 (-4) 16 (-16) 12 (-12),
    scores 0 16 (-12) 4 (-16) 0 (-4) 12 (-16) 0 (-4) 12 0 16 (-12) 4,
    scores (-16) (-12) 0 4 0 (-4) 32 (-4) 0 (-4) 0 (-4) (-16) 20 0 4,
    scores 0 (-20) 0 4 16 4 (-32) (-4) 16 4 0 (-4) 0 12 0 4,
    scores 16 16 0 0 0 0 0 0 0 0 0 0 (-16) (-16) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry211 : Verified where
  hats := 7
  orientation := 474
  stars := [20481, 10241, 6990, 25782, 680, 80, 1280]
  model := model211
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `11-981-5248-11558-18944-28792-1`. -/
private def model212 : Model 6 where
  edge := ![(0,1), (1,2), (0,3), (2,0), (2,3), (1,0), (1,3), (0,4), (0,5), (0,2), (1,2), (2,4), (2,5), (1,4), (1,5)]
  normal := ![11, 0, 2, 0, 11, 0, 7, 0, 9, 5, 0, 0, 0, 8, 4]
  weight := ![44, 26, 44, 30, 30, 18, 36, 26, 44, 18, 26, 32, 22, 34, 26]
  coeff := ![
    scores 128 (-136) 40 (-48) 224 (-40) 64 (-24) (-48) (-136) (-64) 24 48 (-40) (-40) 48,
    scores 122 34 (-210) 54 (-106) 54 18 34 (-50) 70 (-38) 18 (-38) 122 (-50) (-34),
    scores 44 (-8) 184 28 (-184) (-28) (-44) 8 24 (-44) (-12) 24 12 (-24) (-24) 44,
    scores (-110) 110 50 (-50) 22 (-22) 38 (-38) (-110) 110 50 (-50) 22 (-22) 38 (-38),
    scores (-92) (-92) (-24) (-24) 40 40 (-28) (-28) 92 92 24 24 (-40) (-40) 28 28,
    scores (-92) 92 (-40) 40 4 (-4) (-48) 48 92 (-92) 40 (-40) (-4) 4 48 (-48)]

def entry212 : Verified where
  hats := 6
  orientation := 80
  stars := [941, 25699, 7706, 84, 10368, 20736]
  model := model212
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-816-4236-15176-19635-25668-546`. -/
private def model213 : Model 6 where
  edge := ![(0,1), (2,3), (0,3), (1,2), (0,4), (1,3), (0,4), (1,5), (0,5), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 6, 0, 1, 0, 5, 0, 0, 0, 0, 0, 1, 0, 7, 6]
  weight := ![6, 24, 18, 20, 14, 8, 14, 14, 8, 12, 18, 6, 12, 20, 14]
  coeff := ![
    scores 104 (-104) (-24) 24 (-4) 4 (-20) 20 0 0 0 0 (-4) 4 (-4) 4,
    scores 74 86 (-6) 6 (-34) (-22) (-2) 10 (-30) (-18) 18 30 (-34) (-22) (-34) (-22),
    scores (-30) (-2) (-10) (-38) 78 50 (-38) (-10) 38 10 (-78) (-50) 10 38 30 2,
    scores (-68) (-8) 32 20 (-16) (-4) 52 (-8) (-32) (-20) 68 8 (-52) 8 16 4,
    scores (-28) 28 0 0 28 (-28) 0 0 (-28) 28 0 0 28 (-28) 0 0,
    scores (-52) 0 8 (-12) (-52) 0 8 (-12) 52 0 (-8) 12 52 0 (-8) 12]

def entry213 : Verified where
  hats := 6
  orientation := 0
  stars := [21845, 10921, 24586, 6182, 80, 1920]
  model := model213
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `158-1768-11525-21267-30816-409`. -/
private def model214 : Model 5 where
  edge := ![(2,1), (3,4), (1,3), (1,0), (4,1), (3,0), (0,2), (3,0), (4,2), (1,0), (0,2), (3,1), (2,3), (1,4), (2,4)]
  normal := ![0, 2, 0, 6, 3, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0]
  weight := ![4, 4, 6, 10, 8, 12, 8, 2, 4, 2, 6, 10, 6, 12, 10]
  coeff := ![
    scores (-12) (-40) (-12) 16 16 20 0 (-4) (-16) (-20) 0 4 12 40 12 (-16),
    scores 8 20 (-32) 4 0 (-20) 8 12 0 12 16 52 0 (-20) (-32) (-28),
    scores 2 (-2) 10 (-10) (-14) 14 2 (-2) (-10) 10 14 (-14) 38 (-38) (-10) 10,
    scores 16 40 (-4) (-4) (-16) (-16) 12 (-12) 4 4 (-16) (-40) (-12) 12 16 16,
    scores (-14) (-18) 38 (-6) 14 2 (-22) 6 22 (-6) (-14) (-2) (-38) 6 14 18]

def entry214 : Verified where
  hats := 5
  orientation := 639
  stars := [1768, 10781, 21825, 6310, 24850]
  model := model214
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `414-2635-9509-22640-30336-298`. -/
private def model215 : Model 5 where
  edge := ![(0,2), (3,1), (0,1), (3,4), (3,2), (1,4), (1,4), (2,4), (0,3), (2,4), (0,4), (2,1), (0,1), (2,3), (0,3)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0]
  weight := ![1, 0, 1, 1, 2, 1, 2, 2, 1, 2, 1, 1, 0, 1, 0]
  coeff := ![
    scores 4 (-4) 0 0 4 (-4) 0 0 0 0 0 0 0 0 0 0,
    scores 1 (-1) (-3) (-1) (-3) 3 5 (-1) 3 1 (-1) 1 (-5) 1 3 (-3),
    scores 3 9 (-3) 3 3 1 1 (-1) (-9) (-3) (-3) 3 (-1) (-3) 1 (-1),
    scores 1 (-1) 3 1 (-3) 3 (-5) 1 5 (-1) 3 (-3) (-3) (-1) (-1) 1,
    scores (-9) (-3) 3 (-3) (-1) (-3) (-1) 1 1 3 1 (-1) 9 3 (-3) 3]

def entry215 : Verified where
  hats := 5
  orientation := 289
  stars := [21765, 6246, 10897, 24858, 1768]
  model := model215
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

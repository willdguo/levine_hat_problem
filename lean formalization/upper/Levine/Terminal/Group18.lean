import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-136-320-5140-14649-19072-26214-2048`. -/
private def model216 : Model 7 where
  edge := ![(0,1), (0,2), (3,2), (4,2), (1,2), (0,4), (0,3), (4,2), (5,2), (0,4), (0,5), (1,6), (0,6), (0,2), (1,2)]
  normal := ![0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0]
  weight := ![4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 0, 2, 2]
  coeff := ![
    scores 16 0 (-8) (-8) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 0 0 8 (-8),
    scores 4 4 0 8 (-12) 4 (-8) 0 (-8) 0 (-4) (-4) 0 8 (-4) 12,
    scores (-16) 0 0 0 0 0 0 0 0 0 0 0 0 0 16 0,
    scores 0 0 0 0 4 (-4) (-4) 4 0 0 0 0 4 (-4) (-4) 4,
    scores 0 0 8 8 0 0 0 0 0 0 0 0 0 0 (-8) (-8),
    scores 0 0 4 (-4) 0 0 4 (-4) 0 0 (-4) 4 0 0 (-4) 4,
    scores (-4) (-4) (-4) (-4) 4 4 4 4 4 4 4 4 (-4) (-4) (-4) (-4)]

def entry216 : Verified where
  hats := 7
  orientation := 204
  stars := [13923, 18449, 24990, 68, 680, 1280, 6144]
  model := model216
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-12-3088-13056-13515-16544-19316-191`. -/
private def model217 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (0,3), (1,5), (0,5), (1,4), (0,4), (1,6), (0,6), (1,6), (0,6), (1,2), (0,2)]
  normal := ![0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 0, 0, 1, 0]
  weight := ![2, 4, 4, 4, 4, 4, 2, 3, 3, 1, 3, 5, 3, 3, 3]
  coeff := ![
    scores 24 (-24) 0 0 0 0 (-4) 4 0 0 0 0 0 0 (-4) 4,
    scores 22 26 (-2) 2 (-10) (-6) (-6) (-2) (-2) 2 (-10) (-6) (-2) 2 (-6) (-2),
    scores (-10) (-4) 10 4 2 (-4) (-2) 4 2 (-4) (-2) 4 (-10) (-4) 10 4,
    scores (-8) 8 0 0 0 0 8 (-8) (-8) 8 0 0 0 0 8 (-8),
    scores (-10) (-4) (-10) (-4) (-2) 4 (-2) 4 2 (-4) 2 (-4) 10 4 10 4,
    scores (-6) (-2) 6 2 6 2 (-6) (-2) (-6) (-2) 6 2 6 2 (-6) (-2),
    scores (-12) 0 (-4) (-4) 4 4 12 0 12 0 4 4 (-4) (-4) (-12) 0]

def entry217 : Verified where
  hats := 7
  orientation := 0
  stars := [21845, 10923, 24578, 20, 392, 96, 7680]
  model := model217
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-176-328-6557-12800-19456-26214-409`. -/
private def model218 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (0,5), (1,6), (0,6), (1,4), (0,4), (1,3), (0,3), (1,5), (0,5), (1,2), (0,2)]
  normal := ![0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 3, 3, 4, 4, 3, 3, 4, 4, 3, 3, 4, 4, 3, 3]
  coeff := ![
    scores 24 (-24) 0 0 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 24 24 0 0 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-9) (-3) 9 3 3 (-3) (-3) 3 3 (-3) (-3) 3 (-9) (-3) 9 3,
    scores (-9) 3 9 (-3) (-9) 3 9 (-3) 3 3 (-3) (-3) 3 3 (-3) (-3),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-12) 4 (-12) 4 12 (-4) 12 (-4) 4 4 4 4 (-4) (-4) (-4) (-4),
    scores (-6) 0 6 0 6 0 (-6) 0 (-6) 0 6 0 6 0 (-6) 0]

def entry218 : Verified where
  hats := 7
  orientation := 0
  stars := [21845, 10923, 24578, 1540, 392, 6160, 96]
  model := model218
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-12-1991-3088-13056-16544-30840-7`. -/
private def model219 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (1,2), (0,4), (1,5), (0,5), (1,6), (0,6), (1,3), (0,3), (1,4), (0,4), (1,6), (0,6)]
  normal := ![0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 1, 0]
  weight := ![2, 4, 4, 4, 4, 4, 2, 5, 3, 3, 3, 3, 3, 1, 3]
  coeff := ![
    scores 24 (-24) 0 0 0 0 (-4) 4 0 0 0 0 0 0 (-4) 4,
    scores 22 26 (-2) 2 (-2) 2 (-6) (-2) (-2) 2 (-10) (-6) (-10) (-6) (-6) (-2),
    scores (-8) (-8) 0 0 0 0 8 8 (-8) (-8) 0 0 0 0 8 8,
    scores (-10) 4 10 (-4) (-10) 4 10 (-4) 2 4 (-2) (-4) 2 4 (-2) (-4),
    scores (-10) 4 (-10) 4 10 (-4) 10 (-4) 2 4 2 4 (-2) (-4) (-2) (-4),
    scores (-6) (-2) 6 2 6 2 (-6) (-2) (-6) (-2) 6 2 6 2 (-6) (-2),
    scores (-12) 0 (-4) (-4) (-4) (-4) (-12) 0 12 0 4 4 4 4 12 0]

def entry219 : Verified where
  hats := 7
  orientation := 0
  stars := [21845, 10923, 10, 1540, 6160, 96, 24960]
  model := model219
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-12-3088-6617-13056-16544-26214-2073`. -/
private def model220 : Model 7 where
  edge := ![(0,1), (0,2), (1,3), (1,4), (0,3), (0,5), (1,5), (1,4), (0,4), (0,6), (1,6), (1,6), (0,6), (0,2), (1,2)]
  normal := ![0, 1, 0, 3, 0, 3, 2, 1, 2, 3, 0, 0, 0, 3, 0]
  weight := ![4, 12, 12, 11, 11, 7, 11, 9, 9, 9, 5, 14, 10, 10, 10]
  coeff := ![
    scores 72 4 (-4) (-72) (-4) 12 (-12) 4 (-4) 4 (-4) 4 0 12 (-12) 0,
    scores 68 0 (-8) 76 (-24) (-8) (-16) (-16) (-8) (-16) (-24) 0 (-4) (-8) (-16) 4,
    scores (-32) (-12) 32 12 8 (-12) (-8) 12 8 (-12) (-8) 12 (-32) (-12) 32 12,
    scores (-23) 23 1 (-1) (-1) 1 23 (-23) (-23) 23 1 (-1) (-1) 1 23 (-23),
    scores (-29) (-11) (-29) (-11) (-7) 11 (-7) 11 7 (-11) 7 (-11) 29 11 29 11,
    scores (-18) 4 18 (-4) 18 (-4) (-18) 4 (-18) 4 18 (-4) 18 (-4) (-18) 4,
    scores (-38) (-8) (-10) 0 10 0 38 8 38 8 10 0 (-10) 0 (-38) (-8)]

def entry220 : Verified where
  hats := 7
  orientation := 0
  stars := [13107, 19661, 24578, 20, 392, 96, 7680]
  model := model220
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-176-328-10926-12800-19456-21845-170`. -/
private def model221 : Model 7 where
  edge := ![(0,1), (0,2), (1,3), (1,4), (0,5), (0,6), (1,6), (1,4), (0,4), (0,3), (1,3), (1,5), (0,5), (0,2), (1,2)]
  normal := ![0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 3, 3, 4, 4, 3, 3, 4, 4, 3, 3, 4, 4, 3, 3]
  coeff := ![
    scores 24 0 0 (-24) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 24 0 0 24 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-9) (-3) 9 3 3 (-3) (-3) 3 3 (-3) (-3) 3 (-9) (-3) 9 3,
    scores (-9) 3 9 (-3) (-9) 3 9 (-3) 3 3 (-3) (-3) 3 3 (-3) (-3),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-12) 4 (-12) 4 12 (-4) 12 (-4) 4 4 4 4 (-4) (-4) (-4) (-4),
    scores (-6) 0 6 0 6 0 (-6) 0 (-6) 0 6 0 6 0 (-6) 0]

def entry221 : Verified where
  hats := 7
  orientation := 0
  stars := [13107, 19661, 24578, 1540, 392, 6160, 96]
  model := model221
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-12-3088-6613-13056-16544-26218-2069`. -/
private def model222 : Model 7 where
  edge := ![(1,0), (2,0), (3,1), (2,1), (4,0), (1,5), (0,5), (1,6), (0,6), (0,4), (1,4), (1,3), (0,3), (0,6), (1,6)]
  normal := ![4, 3, 0, 3, 0, 1, 0, 1, 0, 7, 0, 7, 0, 1, 0]
  weight := ![4, 12, 16, 12, 16, 20, 24, 16, 20, 12, 16, 12, 16, 8, 12]
  coeff := ![
    scores 48 (-32) (-16) 0 (-16) 0 48 (-32) (-64) 0 (-48) 112 (-32) 0 48 (-16),
    scores 52 20 (-12) 4 (-12) 4 52 20 (-60) 20 (-12) (-108) (-28) 4 52 4,
    scores 24 24 0 0 0 0 (-24) (-24) 24 24 0 0 0 0 (-24) (-24),
    scores (-12) (-12) (-44) 20 44 (-20) 12 12 44 (-20) 12 12 (-12) (-12) (-44) 20,
    scores (-12) (-12) 44 (-20) (-44) 20 12 12 44 (-20) (-12) (-12) 12 12 (-44) 20,
    scores (-44) 4 44 (-4) 44 (-4) (-44) 4 (-44) 4 44 (-4) 44 (-4) (-44) 4,
    scores (-56) 8 (-16) 0 (-16) 0 (-56) 8 56 (-8) 16 0 16 0 56 (-8)]

def entry222 : Verified where
  hats := 7
  orientation := 992
  stars := [13139, 19629, 10, 6148, 1552, 96, 24960]
  model := model222
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-680-2403-5204-24734-32512-161`. -/
private def model223 : Model 6 where
  edge := ![(3,2), (0,1), (3,1), (3,4), (3,5), (0,4), (0,1), (1,4), (1,2), (0,4), (0,2), (1,3), (1,2), (0,3), (0,2)]
  normal := ![0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0]
  weight := ![2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 0, 0, 2]
  coeff := ![
    scores 12 0 (-12) 0 0 4 0 (-4) 0 4 0 (-4) (-4) 0 4 0,
    scores 2 2 10 2 2 (-6) 2 2 (-10) (-2) (-2) (-2) (-2) (-2) (-2) 6,
    scores (-8) 8 0 0 (-4) 4 (-4) 4 4 (-4) (-4) 4 0 0 0 0,
    scores 4 (-4) 4 (-4) 0 0 0 0 8 0 8 0 (-4) (-4) (-4) (-4),
    scores (-8) (-8) 0 0 0 0 0 0 0 0 0 0 8 8 0 0,
    scores (-2) 2 (-2) 2 2 (-2) 2 (-2) (-2) 2 (-2) 2 2 (-2) 2 (-2)]

def entry223 : Verified where
  hats := 6
  orientation := 640
  stars := [26210, 6598, 21761, 10269, 680, 16]
  model := model223
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-1016-11366-13440-18944-20757-909`. -/
private def model224 : Model 7 where
  edge := ![(2,0), (3,4), (0,4), (0,1), (2,5), (3,6), (2,3), (3,1), (0,3), (0,6), (2,6), (3,0), (2,3), (0,4), (2,4)]
  normal := ![3, 0, 0, 0, 0, 6, 0, 3, 3, 0, 0, 4, 0, 4, 0]
  weight := ![6, 10, 16, 14, 20, 4, 10, 14, 14, 16, 16, 12, 12, 10, 10]
  coeff := ![
    scores 52 4 (-32) (-16) 28 (-20) (-16) 0 (-4) 4 16 88 (-36) (-28) (-56) 16,
    scores (-28) (-28) (-28) (-28) 0 0 0 0 0 0 0 0 28 28 28 28,
    scores 74 (-74) 2 (-2) (-30) 30 (-22) 22 (-2) 2 30 (-30) (-18) 18 14 (-14),
    scores 4 76 (-4) 28 16 0 (-16) 8 4 (-28) (-4) (-76) 16 (-8) (-16) 0,
    scores (-46) 6 46 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-46) 6 46 (-6),
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-36) (-4) 36 4 (-28) 4 28 (-4) 28 (-4) (-28) 4 36 4 (-36) (-4)]

def entry224 : Verified where
  hats := 7
  orientation := 521
  stars := [11021, 136, 21585, 6626, 24582, 16, 1568]
  model := model224
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-429-3216-13056-22648-26182-416`. -/
private def model225 : Model 6 where
  edge := ![(2,0), (4,3), (4,3), (0,1), (2,5), (5,3), (2,3), (1,3), (2,0), (0,5), (2,5), (0,3), (2,3), (0,4), (2,4)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1]
  weight := ![2, 2, 2, 4, 2, 2, 2, 4, 2, 2, 2, 0, 2, 2, 2]
  coeff := ![
    scores 4 12 (-4) 4 (-8) 0 (-8) 0 0 0 8 8 (-4) (-4) (-4) (-4),
    scores 0 0 0 0 8 8 8 8 (-8) (-8) (-8) (-8) 0 0 0 0,
    scores 14 (-14) 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2),
    scores (-14) (-2) 2 (-2) (-2) (-6) (-2) (-6) (-2) 2 14 2 2 6 2 6,
    scores 0 0 0 0 8 0 (-8) 0 8 0 (-8) 0 0 0 0 0,
    scores (-4) 4 0 0 (-4) (-4) 8 0 4 4 (-8) 0 4 (-4) 0 0]

def entry225 : Verified where
  hats := 6
  orientation := 916
  stars := [11017, 136, 21841, 6374, 24582, 1584]
  model := model225
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-742-2816-13440-21781-26744-2459`. -/
private def model226 : Model 7 where
  edge := ![(2,0), (3,4), (2,4), (0,1), (2,5), (3,6), (2,3), (3,1), (0,3), (0,6), (2,6), (3,0), (2,3), (0,4), (2,4)]
  normal := ![1, 0, 0, 2, 0, 3, 0, 0, 3, 0, 0, 4, 0, 3, 0]
  weight := ![4, 6, 10, 12, 16, 6, 10, 10, 8, 10, 8, 8, 6, 8, 6]
  coeff := ![
    scores 26 18 (-10) (-18) 2 (-6) (-2) (-10) (-10) 14 26 50 (-34) (-10) (-30) (-6),
    scores (-22) (-22) (-22) (-22) 2 2 2 2 (-2) (-2) (-2) (-2) 22 22 22 22,
    scores 60 (-60) (-8) 8 (-16) 16 (-20) 20 20 (-20) 8 (-8) (-8) 8 (-4) 4,
    scores 6 54 2 10 10 (-6) (-10) 14 (-2) (-10) (-6) (-54) 10 (-14) (-10) 6,
    scores (-30) 2 30 (-2) (-2) 6 2 (-6) (-2) 6 2 (-6) (-30) 2 30 (-2),
    scores (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16),
    scores (-24) (-8) 24 8 (-12) 4 12 (-4) 12 (-4) (-12) 4 24 8 (-24) (-8)]

def entry226 : Verified where
  hats := 7
  orientation := 521
  stars := [11017, 136, 21589, 6626, 24582, 16, 1568]
  model := model226
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-816-2262-9288-20653-32512-191`. -/
private def model227 : Model 6 where
  edge := ![(3,2), (0,4), (0,3), (1,0), (3,2), (0,5), (2,5), (1,3), (4,2), (3,5), (2,5), (0,3), (0,2), (3,4), (2,4)]
  normal := ![0, 0, 0, 1, 0, 0, 7, 0, 0, 5, 9, 5, 0, 7, 0]
  weight := ![16, 28, 12, 20, 22, 20, 18, 26, 24, 12, 14, 22, 6, 8, 24]
  coeff := ![
    scores 68 32 (-52) (-40) 12 0 (-28) 8 12 0 (-108) (-72) 68 32 28 40,
    scores 46 46 46 46 6 6 6 6 (-6) (-6) (-6) (-6) (-46) (-46) (-46) (-46),
    scores (-12) 12 (-124) 124 (-40) 40 16 (-16) (-28) 28 12 (-12) 16 (-16) 32 (-32),
    scores (-2) (-54) (-18) (-118) (-18) 18 (-2) (-14) 54 2 118 18 (-18) 18 14 2,
    scores (-36) (-36) 84 (-12) 28 (-68) 20 20 (-20) (-20) (-28) 68 (-84) 12 36 36,
    scores (-64) 0 64 0 12 4 (-12) (-4) (-12) (-4) 12 4 64 0 (-64) 0]

def entry227 : Verified where
  hats := 6
  orientation := 612
  stars := [6190, 136, 21841, 10901, 24834, 1632]
  model := model227
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `1-10-148-2624-11565-13312-16640-21234-2061`. -/
private def model288 : Model 8 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (0,5), (1,6), (0,6), (1,4), (0,4), (1,7), (0,7), (1,5), (0,5), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-12) 4 (-12) 4 12 (-4) 12 (-4) 4 4 4 4 (-4) (-4) (-4) (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry288 : Verified where
  hats := 8
  orientation := 0
  stars := [21845, 10923, 24578, 4, 392, 6160, 96, 1536]
  model := model288
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-12-3072-4624-8480-13515-16512-19316-191`. -/
private def model289 : Model 8 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (0,3), (1,5), (0,5), (1,4), (0,4), (1,6), (0,6), (1,7), (0,7), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores 24 (-24) (-4) 4 (-4) 4 (-4) 4 0 0 (-4) 4 (-4) 4 (-4) 4,
    scores 24 24 (-4) (-4) (-4) (-4) (-4) (-4) 0 0 (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-10) (-4) 10 4 2 (-4) (-2) 4 2 (-4) (-2) 4 (-10) (-4) 10 4,
    scores (-8) 8 0 0 0 0 8 (-8) (-8) 8 0 0 0 0 8 (-8),
    scores (-10) (-4) (-10) (-4) (-2) 4 (-2) 4 2 (-4) 2 (-4) 10 4 10 4,
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-6) 0 6 0 (-6) 0 6 0 6 0 (-6) 0 6 0 (-6) 0,
    scores (-6) 0 (-6) 0 6 0 6 0 6 0 6 0 (-6) 0 (-6) 0]

def entry289 : Verified where
  hats := 8
  orientation := 0
  stars := [21845, 10923, 24578, 20, 392, 96, 1536, 6144]
  model := model289
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-456-6630-12800-19456-26141-413`. -/
private def model290 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (0,3), (1,5), (0,5), (1,4), (0,4), (1,6), (0,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-16) 8 (-8) 0 8 0 16 (-8) 0 8 8 0 (-8) 0 0 (-8),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry290 : Verified where
  hats := 7
  orientation := 0
  stars := [21845, 10923, 24578, 6164, 392, 96, 1536]
  model := model290
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-48-3072-13056-13515-16512-19316-191`. -/
private def model291 : Model 9 where
  edge := ![(0,1), (1,2), (0,3), (1,2), (0,4), (1,5), (0,5), (1,6), (0,6), (1,7), (0,7), (1,8), (0,8), (1,6), (0,6)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores 24 (-24) (-4) 4 (-4) 4 (-4) 4 0 0 (-4) 4 (-4) 4 (-4) 4,
    scores 24 24 (-4) (-4) (-4) (-4) (-4) (-4) 0 0 (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-8) (-8) 0 0 0 0 8 8 (-8) (-8) 0 0 0 0 8 8,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-12) 0 0 0 0 0 (-12) 0 12 0 0 0 0 0 12 0,
    scores (-6) 0 6 0 (-6) 0 6 0 6 0 (-6) 0 6 0 (-6) 0,
    scores (-6) 0 (-6) 0 6 0 6 0 6 0 6 0 (-6) 0 (-6) 0]

def entry291 : Verified where
  hats := 9
  orientation := 0
  stars := [21845, 10923, 10, 4, 16, 96, 24960, 1536, 6144]
  model := model291
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-3072-4624-6617-8480-16512-26214-384`. -/
private def model292 : Model 9 where
  edge := ![(0,1), (0,2), (1,3), (1,4), (0,5), (0,6), (1,6), (1,4), (0,4), (0,7), (1,7), (1,8), (0,8), (0,2), (1,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0,
    scores (-8) 0 (-8) 0 8 0 8 0 8 0 8 0 (-8) 0 (-8) 0]

def entry292 : Verified where
  hats := 9
  orientation := 0
  stars := [13107, 19661, 24578, 4, 392, 16, 96, 1536, 6144]
  model := model292
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-1959-2624-13312-16640-30840-135`. -/
private def model293 : Model 8 where
  edge := ![(0,1), (0,2), (1,3), (1,4), (0,5), (0,6), (1,6), (1,4), (0,4), (0,7), (1,7), (1,5), (0,5), (0,2), (1,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-12) 4 (-12) 4 12 (-4) 12 (-4) 4 4 4 4 (-4) (-4) (-4) (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry293 : Verified where
  hats := 8
  orientation := 0
  stars := [13107, 19661, 24578, 4, 392, 6160, 96, 1536]
  model := model293
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-12-3072-4624-6617-8480-16512-26214-384`. -/
private def model294 : Model 8 where
  edge := ![(0,1), (0,2), (1,3), (1,4), (0,3), (0,5), (1,5), (1,4), (0,4), (0,6), (1,6), (1,7), (0,7), (0,2), (1,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-8) 8 0 0 0 0 8 (-8) (-8) 8 0 0 0 0 8 (-8),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0,
    scores (-8) 0 (-8) 0 8 0 8 0 8 0 8 0 (-8) 0 (-8) 0]

def entry294 : Verified where
  hats := 8
  orientation := 0
  stars := [13107, 19661, 24578, 20, 392, 96, 1536, 6144]
  model := model294
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-2624-11634-13312-16640-21165-2093`. -/
private def model295 : Model 8 where
  edge := ![(0,1), (0,2), (1,3), (1,4), (0,5), (0,6), (1,6), (1,4), (0,4), (0,7), (1,7), (1,3), (0,3), (0,2), (1,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-12) 4 (-4) (-4) 4 4 12 (-4) 4 4 12 (-4) (-12) 4 (-4) (-4),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry295 : Verified where
  hats := 8
  orientation := 0
  stars := [13107, 19661, 24578, 6148, 392, 16, 96, 1536]
  model := model295
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-48-456-10926-12800-19456-21845-170`. -/
private def model296 : Model 7 where
  edge := ![(0,1), (0,2), (1,3), (1,4), (0,3), (0,5), (1,5), (1,4), (0,4), (0,6), (1,6), (1,3), (0,3), (0,2), (1,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-16) 8 (-8) 0 8 0 16 (-8) 0 8 8 0 (-8) 0 0 (-8),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry296 : Verified where
  hats := 7
  orientation := 0
  stars := [13107, 19661, 24578, 6164, 392, 96, 1536]
  model := model296
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-48-3072-6617-13056-16512-26214-2073`. -/
private def model297 : Model 9 where
  edge := ![(0,1), (0,2), (1,3), (1,2), (0,4), (0,5), (1,5), (1,6), (0,6), (0,7), (1,7), (1,8), (0,8), (0,6), (1,6)]
  normal := ![1, 4, 0, 4, 0, 4, 1, 0, 1, 4, 0, 4, 0, 4, 1]
  weight := ![4, 18, 18, 18, 18, 16, 20, 14, 14, 14, 14, 14, 14, 14, 14]
  coeff := ![
    scores 112 12 (-12) (-112) (-12) 16 (-16) 12 0 12 (-12) 0 (-12) 16 (-16) 12,
    scores 108 (-16) (-24) 116 (-24) (-12) (-20) (-16) (-4) (-16) (-24) 4 (-24) (-12) (-20) (-16),
    scores (-36) (-36) 0 0 0 0 36 36 (-36) (-36) 0 0 0 0 36 36,
    scores (-18) 18 18 (-18) (-18) 18 18 (-18) (-18) 18 18 (-18) (-18) 18 18 (-18),
    scores (-18) 18 (-18) 18 18 (-18) 18 (-18) (-18) 18 (-18) 18 18 (-18) 18 (-18),
    scores (-36) 4 36 (-4) 36 (-4) (-36) 4 (-36) 4 36 (-4) 36 (-4) (-36) 4,
    scores (-56) 0 0 0 0 0 (-56) 0 56 0 0 0 0 0 56 0,
    scores (-28) 0 28 0 (-28) 0 28 0 28 0 (-28) 0 28 0 (-28) 0,
    scores (-28) 0 (-28) 0 28 0 28 0 28 0 28 0 (-28) 0 (-28) 0]

def entry297 : Verified where
  hats := 9
  orientation := 0
  stars := [13107, 19661, 10, 4, 16, 96, 24960, 1536, 6144]
  model := model297
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-1991-3072-4624-8480-16512-30840-7`. -/
private def model298 : Model 9 where
  edge := ![(0,1), (0,2), (1,3), (0,4), (1,5), (1,6), (0,6), (1,4), (0,4), (0,7), (1,7), (0,8), (1,8), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) 4 (-4) 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) (-4) (-4) (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0,
    scores (-8) 0 (-8) 0 8 0 8 0 8 0 8 0 (-8) 0 (-8) 0]

def entry298 : Verified where
  hats := 9
  orientation := 0
  stars := [19275, 13493, 24578, 4, 392, 16, 96, 1536, 6144]
  model := model298
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-10-148-2040-2624-13312-16640-30759-152`. -/
private def model299 : Model 8 where
  edge := ![(0,1), (0,2), (1,3), (0,4), (1,5), (1,6), (0,6), (1,4), (0,4), (0,7), (1,7), (0,5), (1,5), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 4 (-4) 4 (-4) 4 (-4) (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 (-4) (-4) (-4) (-4) (-4) (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-12) 4 (-12) 4 12 (-4) 12 (-4) 4 4 4 4 (-4) (-4) (-4) (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry299 : Verified where
  hats := 8
  orientation := 0
  stars := [19275, 13493, 24578, 4, 392, 6160, 96, 1536]
  model := model299
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

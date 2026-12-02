import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-six-251, original catalogue key `1-2-12-49-3072-4608-8448-13514-16512-19316-190`. -/
private def model336 : Model 10 where
  edge := ![(1,0), (2,1), (3,0), (1,4), (1,0), (2,4), (2,5), (1,6), (1,7), (2,6), (2,7), (1,8), (1,9), (2,8), (2,9)]
  normal := ![2, 0, 0, 1, 1, 0, 0, 0, 2, 0, 0, 1, 1, 0, 0]
  weight := ![6, 0, 6, 4, 6, 4, 6, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores (-18) 18 (-6) 6 (-6) 6 6 (-6) (-18) 18 (-6) 6 (-6) 6 6 (-6),
    scores 32 (-8) 32 (-8) (-4) (-4) (-4) (-4) 0 (-8) 0 (-8) (-4) (-4) (-4) (-4),
    scores 26 (-2) (-26) 2 (-10) 2 10 (-2) (-6) (-2) 6 2 (-10) 2 10 (-2),
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6,
    scores (-8) (-8) 0 0 (-8) (-8) 0 0 8 8 0 0 8 8 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores (-8) (-8) 0 0 8 8 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0 (-8) 8 0 0]

def entry336 : Verified where
  hats := 10
  orientation := 928
  stars := [21, 6555, 26210, 4, 40, 64, 640, 1280, 10240, 20480]
  model := model336
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-12-49-1990-3072-4608-8448-16512-30840-6`. -/
private def model337 : Model 10 where
  edge := ![(1,0), (1,2), (3,0), (2,4), (1,0), (1,4), (2,5), (2,6), (1,7), (1,6), (2,7), (2,8), (1,9), (1,8), (2,9)]
  normal := ![2, 0, 0, 1, 1, 0, 0, 0, 2, 0, 0, 1, 1, 0, 0]
  weight := ![6, 0, 6, 4, 6, 4, 6, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores (-18) 18 (-6) 6 (-6) 6 6 (-6) (-18) 18 (-6) 6 (-6) 6 6 (-6),
    scores 32 (-8) 8 (-32) (-4) (-4) 4 4 0 (-8) 8 0 (-4) (-4) 4 4,
    scores 26 (-2) (-2) 26 (-10) 2 2 (-10) (-6) (-2) (-2) (-6) (-10) 2 2 (-10),
    scores 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6,
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6,
    scores (-8) (-8) 0 0 (-8) (-8) 0 0 8 8 0 0 8 8 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores (-8) (-8) 0 0 8 8 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0 (-8) 8 0 0]

def entry337 : Verified where
  hats := 10
  orientation := 672
  stars := [21, 13107, 19658, 4, 40, 64, 640, 1280, 10240, 20480]
  model := model337
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-12-49-3072-4608-6616-8448-16512-26214-385`. -/
private def model338 : Model 10 where
  edge := ![(0,1), (2,3), (2,1), (3,4), (3,1), (2,4), (2,5), (2,6), (2,7), (3,6), (3,7), (2,8), (2,9), (3,8), (3,9)]
  normal := ![2, 0, 0, 1, 1, 0, 1, 0, 2, 0, 0, 1, 1, 0, 1]
  weight := ![8, 2, 6, 6, 6, 4, 8, 5, 5, 5, 5, 5, 5, 5, 5]
  coeff := ![
    scores 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8),
    scores (-20) 20 (-8) 8 (-8) 8 4 (-4) (-20) 20 (-8) 8 (-8) 8 4 (-4),
    scores 40 (-8) 0 8 (-4) 0 4 0 0 (-8) (-40) 8 (-4) 0 4 0,
    scores 30 (-2) (-6) 2 (-14) (-2) (-10) 2 (-10) (-2) 34 2 (-14) (-2) (-10) 2,
    scores (-10) (-10) (-2) (-2) 10 10 2 2 (-10) (-10) (-2) (-2) 10 10 2 2,
    scores (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8,
    scores (-10) (-10) 0 0 (-10) (-10) 0 0 10 10 0 0 10 10 0 0,
    scores (-10) 10 0 0 (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0,
    scores (-10) (-10) 0 0 10 10 0 0 10 10 0 0 (-10) (-10) 0 0,
    scores (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0 (-10) 10 0 0]

def entry338 : Verified where
  hats := 10
  orientation := 160
  stars := [1, 21, 6630, 26138, 40, 64, 640, 1280, 10240, 20480]
  model := model338
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-12-49-3072-4608-8448-10964-16512-21866-190`. -/
private def model339 : Model 10 where
  edge := ![(0,1), (3,2), (2,1), (2,4), (3,1), (3,4), (2,5), (3,6), (2,7), (2,6), (3,7), (3,8), (2,9), (2,8), (3,9)]
  normal := ![2, 0, 0, 1, 1, 0, 1, 0, 2, 0, 0, 1, 1, 0, 1]
  weight := ![8, 2, 6, 6, 6, 4, 8, 5, 5, 5, 5, 5, 5, 5, 5]
  coeff := ![
    scores 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8),
    scores (-20) 20 (-8) 8 (-8) 8 4 (-4) (-20) 20 (-8) 8 (-8) 8 4 (-4),
    scores 38 (-10) (-6) 2 (-10) (-6) (-2) (-6) (-2) (-10) (-6) 42 (-10) (-6) (-2) (-6),
    scores 32 0 0 8 (-8) 4 (-4) 8 (-8) 0 0 (-32) (-8) 4 (-4) 8,
    scores (-10) (-10) (-2) (-2) 10 10 2 2 (-10) (-10) (-2) (-2) 10 10 2 2,
    scores (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8,
    scores (-10) (-10) 0 0 (-10) (-10) 0 0 10 10 0 0 10 10 0 0,
    scores (-10) 10 0 0 (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0,
    scores (-10) (-10) 0 0 10 10 0 0 10 10 0 0 (-10) (-10) 0 0,
    scores (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0 (-10) 10 0 0]

def entry339 : Verified where
  hats := 10
  orientation := 416
  stars := [1, 21, 13134, 19634, 40, 64, 640, 1280, 10240, 20480]
  model := model339
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-48-72-768-1152-6301-12288-18688-26214-409`. -/
private def model340 : Model 10 where
  edge := ![(1,0), (2,3), (2,0), (2,4), (2,5), (3,4), (3,6), (3,1), (3,7), (2,1), (2,7), (2,8), (2,9), (3,8), (3,9)]
  normal := ![15, 0, 3, 4, 7, 0, 3, 0, 15, 0, 3, 4, 7, 0, 3]
  weight := ![56, 12, 44, 28, 44, 28, 44, 32, 32, 32, 32, 32, 32, 32, 32]
  coeff := ![
    scores (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12,
    scores (-8) (-120) 56 (-56) (-8) (-120) 56 (-56) 120 8 56 (-56) 120 8 56 (-56),
    scores 256 (-48) 16 16 (-16) (-16) (-256) 48 0 (-48) 16 16 (-16) (-16) 0 48,
    scores 188 (-28) (-60) 28 (-84) 4 212 (-4) (-68) (-28) (-60) 28 (-84) 4 (-44) (-4),
    scores (-56) (-56) 0 0 56 56 0 0 (-56) (-56) 0 0 56 56 0 0,
    scores (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44),
    scores (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44,
    scores (-64) 64 0 0 (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0,
    scores (-64) (-64) 0 0 64 64 0 0 64 64 0 0 (-64) (-64) 0 0,
    scores (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0 (-64) 64 0 0]

def entry340 : Verified where
  hats := 10
  orientation := 650
  stars := [5, 641, 7710, 25058, 40, 16, 64, 1280, 10240, 20480]
  model := model340
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-48-72-768-1152-6374-12288-18688-26141-413`. -/
private def model341 : Model 10 where
  edge := ![(1,0), (3,2), (2,0), (2,4), (3,5), (3,4), (2,6), (3,1), (2,7), (2,1), (3,7), (3,8), (2,9), (2,8), (3,9)]
  normal := ![15, 0, 3, 4, 7, 0, 3, 0, 15, 0, 3, 4, 7, 0, 3]
  weight := ![56, 12, 44, 28, 44, 28, 44, 32, 32, 32, 32, 32, 32, 32, 32]
  coeff := ![
    scores (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12,
    scores (-8) (-120) 56 (-56) (-8) (-120) 56 (-56) 120 8 56 (-56) 120 8 56 (-56),
    scores 232 (-72) (-48) 0 (-40) (-40) (-16) (-16) (-24) (-72) (-48) 256 (-40) (-40) (-16) (-16),
    scores 212 (-4) 4 44 (-60) 28 (-28) 60 (-44) (-4) 4 (-212) (-60) 28 (-28) 60,
    scores (-56) (-56) 0 0 56 56 0 0 (-56) (-56) 0 0 56 56 0 0,
    scores (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44),
    scores (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44,
    scores (-64) 64 0 0 (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0,
    scores (-64) (-64) 0 0 64 64 0 0 64 64 0 0 (-64) (-64) 0 0,
    scores (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0 (-64) 64 0 0]

def entry341 : Verified where
  hats := 10
  orientation := 906
  stars := [5, 641, 13134, 19634, 40, 16, 64, 1280, 10240, 20480]
  model := model341
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-9-36-2304-4224-7710-9216-16960-25072-406`. -/
private def model342 : Model 10 where
  edge := ![(0,1), (1,2), (3,2), (1,4), (6,5), (2,4), (2,5), (7,1), (0,1), (7,2), (0,2), (1,8), (1,9), (2,8), (2,9)]
  normal := ![3, 0, 1, 1, 1, 0, 0, 0, 3, 0, 1, 1, 1, 0, 0]
  weight := ![10, 2, 8, 4, 10, 6, 8, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 22 (-22) 10 (-10) 22 (-22) 10 (-10) (-2) 2 10 (-10) (-2) 2 10 (-10),
    scores (-4) 16 (-8) 12 (-36) 8 (-40) 4 (-4) 16 (-8) 12 12 8 8 4,
    scores 4 4 (-4) (-4) (-48) 8 48 (-8) 4 4 (-4) (-4) 0 8 0 (-8),
    scores 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores (-10) (-10) 2 2 10 10 (-2) (-2) (-10) (-10) 2 2 10 10 (-2) (-2),
    scores (-18) 18 (-2) 2 18 (-18) 2 (-2) (-18) 18 (-2) 2 18 (-18) 2 (-2),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 12 12 0 0 12 12 0 0 (-12) (-12) 0 0 (-12) (-12) 0 0,
    scores (-12) (-12) 0 0 12 12 0 0 12 12 0 0 (-12) (-12) 0 0,
    scores (-12) 12 0 0 12 (-12) 0 0 12 (-12) 0 0 (-12) 12 0 0]

def entry342 : Verified where
  hats := 10
  orientation := 170
  stars := [1281, 6539, 26214, 4, 40, 80, 16, 640, 10240, 20480]
  model := model342
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-9-36-2304-4224-9216-13106-16960-19676-529`. -/
private def model343 : Model 10 where
  edge := ![(1,0), (2,1), (2,3), (4,1), (5,1), (4,2), (5,6), (7,1), (0,1), (7,2), (0,2), (1,8), (1,9), (2,8), (2,9)]
  normal := ![3, 0, 0, 1, 1, 0, 1, 0, 3, 0, 0, 1, 1, 0, 1]
  weight := ![10, 2, 8, 6, 8, 4, 10, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 2 (-2) (-10) 10 2 (-2) (-10) 10 (-22) 22 (-10) 10 (-22) 22 (-10) 10,
    scores (-6) (-10) (-2) (-6) (-2) (-14) 2 (-10) (-6) (-10) (-2) (-6) 46 (-14) 50 (-10),
    scores 6 (-10) (-6) 10 (-10) (-2) 10 2 6 (-10) (-6) 10 38 (-2) (-38) 2,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 10 10 2 2 (-10) (-10) (-2) (-2) 10 10 2 2 (-10) (-10) (-2) (-2),
    scores 18 (-18) (-2) 2 (-18) 18 2 (-2) 18 (-18) (-2) 2 (-18) 18 2 (-2),
    scores (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10,
    scores 12 12 0 0 12 12 0 0 (-12) (-12) 0 0 (-12) (-12) 0 0,
    scores (-12) (-12) 0 0 12 12 0 0 12 12 0 0 (-12) (-12) 0 0,
    scores (-12) 12 0 0 12 (-12) 0 0 12 (-12) 0 0 (-12) 12 0 0]

def entry343 : Verified where
  hats := 10
  orientation := 890
  stars := [1281, 6555, 26150, 4, 40, 80, 64, 640, 10240, 20480]
  model := model343
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-9-36-2304-4224-9216-10938-16960-21844-513`. -/
private def model344 : Model 10 where
  edge := ![(0,1), (2,1), (3,2), (2,4), (6,5), (1,4), (2,5), (7,2), (0,1), (7,1), (0,2), (2,8), (1,9), (1,8), (2,9)]
  normal := ![3, 0, 1, 1, 1, 0, 0, 0, 3, 0, 1, 1, 1, 0, 0]
  weight := ![10, 2, 8, 4, 10, 6, 8, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 22 (-22) 10 (-10) 22 (-22) 10 (-10) (-2) 2 10 (-10) (-2) 2 10 (-10),
    scores (-6) 14 (-14) 6 (-42) 2 (-2) 42 (-6) 14 (-14) 6 6 2 (-2) (-6),
    scores 6 6 2 2 (-42) 14 10 (-46) 6 6 2 2 6 14 10 2,
    scores 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores (-10) (-10) 2 2 10 10 (-2) (-2) (-10) (-10) 2 2 10 10 (-2) (-2),
    scores (-18) 18 (-2) 2 18 (-18) 2 (-2) (-18) 18 (-2) 2 18 (-18) 2 (-2),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 12 12 0 0 12 12 0 0 (-12) (-12) 0 0 (-12) (-12) 0 0,
    scores (-12) (-12) 0 0 12 12 0 0 12 12 0 0 (-12) (-12) 0 0,
    scores (-12) 12 0 0 12 (-12) 0 0 12 (-12) 0 0 (-12) 12 0 0]

def entry344 : Verified where
  hats := 10
  orientation := 426
  stars := [1281, 13091, 19662, 4, 40, 80, 16, 640, 10240, 20480]
  model := model344
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-9-36-1942-2304-4224-9216-16960-30840-6`. -/
private def model345 : Model 10 where
  edge := ![(1,0), (1,2), (2,3), (4,2), (5,1), (4,1), (5,6), (7,2), (0,1), (7,1), (0,2), (2,8), (1,9), (1,8), (2,9)]
  normal := ![3, 0, 0, 1, 1, 0, 1, 0, 3, 0, 0, 1, 1, 0, 1]
  weight := ![10, 2, 8, 6, 8, 4, 10, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 2 (-2) (-10) 10 2 (-2) (-10) 10 (-22) 22 (-10) 10 (-22) 22 (-10) 10,
    scores 0 (-4) 4 0 0 (-12) 12 0 0 (-4) 4 0 48 (-12) 12 (-48),
    scores 0 (-16) (-12) 4 (-12) (-4) 0 (-8) 0 (-16) (-12) 4 36 (-4) 0 40,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 10 10 2 2 (-10) (-10) (-2) (-2) 10 10 2 2 (-10) (-10) (-2) (-2),
    scores 18 (-18) (-2) 2 (-18) 18 2 (-2) 18 (-18) (-2) 2 (-18) 18 2 (-2),
    scores (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10,
    scores 12 12 0 0 12 12 0 0 (-12) (-12) 0 0 (-12) (-12) 0 0,
    scores (-12) (-12) 0 0 12 12 0 0 12 12 0 0 (-12) (-12) 0 0,
    scores (-12) 12 0 0 12 (-12) 0 0 12 (-12) 0 0 (-12) 12 0 0]

def entry345 : Verified where
  hats := 10
  orientation := 634
  stars := [1281, 13107, 19598, 4, 40, 80, 64, 640, 10240, 20480]
  model := model345
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-8-20-2560-5120-8320-11564-16705-21234-289`. -/
private def model346 : Model 10 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (1,5), (2,4), (2,6), (7,1), (0,1), (7,2), (0,2), (1,8), (1,9), (2,8), (2,9)]
  normal := ![2, 0, 0, 0, 1, 0, 0, 0, 2, 1, 0, 1, 1, 1, 0]
  weight := ![6, 2, 8, 4, 6, 4, 6, 6, 6, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 24 (-24) 0 0 24 (-24) 0 0 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores 2 6 (-2) 2 (-34) 10 (-38) 6 10 6 6 2 6 10 2 6,
    scores 8 (-4) (-8) 4 (-28) 0 28 0 8 (-4) (-8) 4 4 0 (-4) 0,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6),
    scores (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6,
    scores 10 10 2 2 10 10 2 2 (-10) (-10) (-2) (-2) (-10) (-10) (-2) (-2),
    scores (-8) (-8) 0 0 8 8 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0 (-8) 8 0 0]

def entry346 : Verified where
  hats := 10
  orientation := 10
  stars := [1285, 6555, 26210, 4, 40, 16, 64, 640, 10240, 20480]
  model := model346
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-8-20-1958-2560-5120-8320-16705-30840-6`. -/
private def model347 : Model 10 where
  edge := ![(0,1), (2,1), (0,3), (2,4), (1,5), (1,4), (2,6), (7,2), (0,1), (7,1), (0,2), (2,8), (1,9), (1,8), (2,9)]
  normal := ![2, 0, 0, 0, 1, 0, 0, 0, 2, 1, 0, 1, 1, 1, 0]
  weight := ![6, 2, 8, 4, 6, 4, 6, 6, 6, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 24 (-24) 0 0 24 (-24) 0 0 4 (-4) (-4) 4 4 (-4) (-4) 4,
    scores 0 4 (-4) 0 (-36) 8 (-8) 36 4 0 0 (-4) 0 4 (-4) 0,
    scores 10 (-2) (-6) 6 (-26) 2 (-2) (-30) 14 2 (-2) 10 10 6 2 6,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6),
    scores (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6,
    scores 10 10 2 2 10 10 2 2 (-10) (-10) (-2) (-2) (-10) (-10) (-2) (-2),
    scores (-8) (-8) 0 0 8 8 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0 (-8) 8 0 0]

def entry347 : Verified where
  hats := 10
  orientation := 266
  stars := [1285, 13107, 19658, 4, 40, 16, 64, 640, 10240, 20480]
  model := model347
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

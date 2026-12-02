import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-six-251, original catalogue key `3-12-49-1990-3072-4608-8448-16512-30840-6`. -/
private def model348 : Model 9 where
  edge := ![(1,0), (3,2), (1,2), (4,3), (0,3), (4,2), (1,2), (2,5), (2,6), (3,5), (3,6), (2,7), (2,8), (3,7), (3,8)]
  normal := ![3, 0, 0, 1, 1, 0, 0, 0, 3, 0, 0, 1, 1, 0, 0]
  weight := ![8, 0, 8, 4, 8, 4, 8, 5, 5, 5, 5, 5, 5, 5, 5]
  coeff := ![
    scores 0 0 0 0 (-16) 16 (-16) 16 0 0 0 0 (-16) 16 (-16) 16,
    scores 24 (-24) (-8) 8 8 (-8) 8 (-8) 24 (-24) (-8) 8 8 (-8) 8 (-8),
    scores 0 12 40 (-12) 4 4 (-4) (-4) (-40) 12 0 (-12) 4 4 (-4) (-4),
    scores 8 4 (-32) 4 12 (-4) 12 (-4) (-32) 4 8 4 12 (-4) 12 (-4),
    scores 8 8 0 0 (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-10) (-10) 0 0 (-10) (-10) 0 0 10 10 0 0 10 10 0 0,
    scores (-10) 10 0 0 (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0,
    scores (-10) (-10) 0 0 10 10 0 0 10 10 0 0 (-10) (-10) 0 0,
    scores (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0 (-10) 10 0 0]

def entry348 : Verified where
  hats := 9
  orientation := 848
  stars := [17, 69, 6630, 26138, 40, 640, 1280, 10240, 20480]
  model := model348
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `3-12-49-3072-4608-8448-13514-16512-19316-190`. -/
private def model349 : Model 9 where
  edge := ![(1,0), (2,3), (1,2), (4,2), (0,3), (4,3), (1,2), (3,5), (2,6), (2,5), (3,6), (3,7), (2,8), (2,7), (3,8)]
  normal := ![3, 0, 0, 1, 1, 0, 0, 0, 3, 0, 0, 1, 1, 0, 0]
  weight := ![8, 0, 8, 4, 8, 4, 8, 5, 5, 5, 5, 5, 5, 5, 5]
  coeff := ![
    scores 0 0 0 0 (-16) 16 (-16) 16 0 0 0 0 (-16) 16 (-16) 16,
    scores 24 (-24) (-8) 8 8 (-8) 8 (-8) 24 (-24) (-8) 8 8 (-8) 8 (-8),
    scores 0 12 12 (-40) 4 4 4 4 (-40) 12 12 0 4 4 4 4,
    scores 8 4 (-4) 32 12 (-4) 4 (-12) (-32) 4 (-4) (-8) 12 (-4) 4 (-12),
    scores 8 8 0 0 (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-10) (-10) 0 0 (-10) (-10) 0 0 10 10 0 0 10 10 0 0,
    scores (-10) 10 0 0 (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0,
    scores (-10) (-10) 0 0 10 10 0 0 10 10 0 0 (-10) (-10) 0 0,
    scores (-10) 10 0 0 10 (-10) 0 0 10 (-10) 0 0 (-10) 10 0 0]

def entry349 : Verified where
  hats := 9
  orientation := 592
  stars := [17, 69, 13134, 19634, 40, 640, 1280, 10240, 20480]
  model := model349
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-2560-5120-8322-13105-16704-19692-288`. -/
private def model350 : Model 9 where
  edge := ![(0,1), (1,2), (3,2), (2,4), (6,5), (1,4), (1,5), (6,2), (0,2), (6,1), (0,1), (1,7), (1,8), (2,7), (2,8)]
  normal := ![15, 0, 3, 7, 4, 3, 0, 0, 15, 0, 3, 7, 4, 3, 0]
  weight := ![44, 12, 44, 28, 56, 28, 44, 32, 32, 32, 32, 32, 32, 32, 32]
  coeff := ![
    scores 108 (-108) 44 (-44) 108 (-108) 44 (-44) (-20) 20 44 (-44) (-20) 20 44 (-44),
    scores 40 40 0 48 (-232) 72 16 16 40 40 (-256) 48 24 72 16 16,
    scores (-28) 60 (-44) (-4) (-212) 4 28 (-60) (-28) 60 212 (-4) 44 4 28 (-60),
    scores 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44,
    scores (-56) (-56) 0 0 56 56 0 0 (-56) (-56) 0 0 56 56 0 0,
    scores (-100) 100 (-12) 12 100 (-100) 12 (-12) (-100) 100 (-12) 12 100 (-100) 12 (-12),
    scores 120 8 56 (-56) 8 120 (-56) 56 (-8) (-120) 56 (-56) (-120) (-8) (-56) 56,
    scores (-64) (-64) 0 0 64 64 0 0 64 64 0 0 (-64) (-64) 0 0,
    scores (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0 (-64) 64 0 0]

def entry350 : Verified where
  hats := 9
  orientation := 170
  stars := [1281, 7779, 24974, 4, 40, 80, 656, 10240, 20480]
  model := model350
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-1016-2560-5120-8384-17664-30759-927`. -/
private def model351 : Model 9 where
  edge := ![(1,0), (1,2), (2,3), (4,1), (5,2), (4,2), (5,6), (6,1), (0,2), (6,2), (0,1), (2,7), (1,8), (1,7), (2,8)]
  normal := ![15, 3, 0, 7, 4, 0, 3, 0, 15, 3, 0, 7, 4, 0, 3]
  weight := ![44, 12, 44, 28, 44, 28, 56, 32, 32, 32, 32, 32, 32, 32, 32]
  coeff := ![
    scores 20 (-20) (-44) 44 20 (-20) (-44) 44 (-108) 108 (-44) 44 (-108) 108 (-44) 44,
    scores 28 (-60) 4 (-212) (-44) (-4) 60 (-28) 28 (-60) 4 44 212 (-4) 60 (-28),
    scores (-40) (-40) (-48) 256 (-24) (-72) (-16) (-16) (-40) (-40) (-48) 0 232 (-72) (-16) (-16),
    scores (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44) (-44) 44 44 (-44),
    scores 56 56 0 0 (-56) (-56) 0 0 56 56 0 0 (-56) (-56) 0 0,
    scores 100 (-100) (-12) 12 (-100) 100 12 (-12) 100 (-100) (-12) 12 (-100) 100 12 (-12),
    scores 8 120 56 (-56) 120 8 (-56) 56 (-120) (-8) 56 (-56) (-8) (-120) (-56) 56,
    scores (-64) (-64) 0 0 64 64 0 0 64 64 0 0 (-64) (-64) 0 0,
    scores (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0 (-64) 64 0 0]

def entry351 : Verified where
  hats := 9
  orientation := 634
  stars := [1281, 13451, 19254, 4, 40, 80, 704, 10240, 20480]
  model := model351
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-2560-5122-8320-13105-16704-19692-288`. -/
private def model352 : Model 9 where
  edge := ![(1,0), (3,2), (2,0), (3,4), (2,5), (2,4), (3,6), (3,1), (2,5), (2,1), (3,5), (2,7), (3,8), (3,7), (2,8)]
  normal := ![13, 0, 1, 4, 5, 0, 1, 0, 13, 0, 9, 4, 5, 0, 1]
  weight := ![48, 12, 36, 20, 44, 28, 36, 32, 24, 24, 32, 32, 24, 24, 32]
  coeff := ![
    scores (-84) 84 (-12) 12 (-84) 84 (-12) 12 (-84) 84 (-12) 12 (-84) 84 (-12) 12,
    scores (-8) (-104) 40 (-56) (-8) (-104) 40 (-56) 104 8 56 (-40) 104 8 56 (-40),
    scores 208 (-64) (-8) (-8) (-64) (-32) (-40) 8 (-16) (-64) (-8) (-40) (-32) (-32) (-40) 232,
    scores 180 (-4) (-28) 60 (-28) 28 4 44 (-44) (-4) (-28) 28 (-60) 28 4 (-180),
    scores (-48) (-48) 8 8 48 48 (-8) (-8) (-48) (-48) 8 8 48 48 (-8) (-8),
    scores (-100) 100 (-36) 36 (-12) 12 52 (-52) 12 (-12) (-52) 52 100 (-100) 36 (-36),
    scores (-36) 36 36 (-36) 36 (-36) (-36) 36 (-36) 36 36 (-36) 36 (-36) (-36) 36,
    scores (-56) (-56) (-8) (-8) 56 56 8 8 56 56 8 8 (-56) (-56) (-8) (-8),
    scores (-56) 56 8 (-8) 56 (-56) (-8) 8 56 (-56) (-8) 8 (-56) 56 8 (-8)]

def entry352 : Verified where
  hats := 9
  orientation := 906
  stars := [5, 641, 19254, 13514, 40, 1296, 64, 10240, 20480]
  model := model352
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-2560-5122-8320-11565-16704-21232-288`. -/
private def model353 : Model 9 where
  edge := ![(1,0), (2,3), (2,0), (3,4), (3,5), (2,4), (2,6), (3,1), (3,5), (2,1), (2,5), (3,7), (3,8), (2,7), (2,8)]
  normal := ![13, 0, 1, 4, 5, 0, 1, 0, 13, 0, 9, 4, 5, 0, 1]
  weight := ![48, 12, 36, 20, 44, 28, 36, 32, 24, 24, 32, 32, 24, 24, 32]
  coeff := ![
    scores (-84) 84 (-12) 12 (-84) 84 (-12) 12 (-84) 84 (-12) 12 (-84) 84 (-12) 12,
    scores (-8) (-104) 40 (-56) (-8) (-104) 40 (-56) 104 8 56 (-40) 104 8 56 (-40),
    scores 224 (-48) (-224) 48 (-16) (-16) 16 16 0 (-16) 0 16 (-16) (-16) 16 16,
    scores 164 (-20) 188 4 (-76) 12 (-52) 36 (-60) (-52) (-36) (-28) (-76) 12 (-52) 36,
    scores (-48) (-48) 8 8 48 48 (-8) (-8) (-48) (-48) 8 8 48 48 (-8) (-8),
    scores (-100) 100 (-36) 36 (-12) 12 52 (-52) 12 (-12) (-52) 52 100 (-100) 36 (-36),
    scores (-36) 36 36 (-36) 36 (-36) (-36) 36 (-36) 36 36 (-36) 36 (-36) (-36) 36,
    scores (-56) (-56) (-8) (-8) 56 56 8 8 56 56 8 8 (-56) (-56) (-8) (-8),
    scores (-56) 56 8 (-8) 56 (-56) (-8) 8 56 (-56) (-8) 8 (-56) 56 8 (-8)]

def entry353 : Verified where
  hats := 9
  orientation := 650
  stars := [5, 641, 26214, 6554, 40, 1296, 64, 10240, 20480]
  model := model353
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-1959-2560-5128-8320-16704-30832-7`. -/
private def model354 : Model 9 where
  edge := ![(1,0), (2,1), (3,0), (2,4), (2,5), (1,4), (1,6), (2,3), (2,5), (1,3), (1,5), (1,7), (1,8), (2,7), (2,8)]
  normal := ![22, 0, 0, 6, 10, 5, 0, 0, 22, 8, 0, 6, 10, 5, 0]
  weight := ![64, 18, 82, 42, 66, 40, 64, 51, 51, 43, 43, 51, 51, 43, 43]
  coeff := ![
    scores (-146) 146 18 (-18) (-146) 146 18 (-18) (-146) 146 18 (-18) (-146) 146 18 (-18),
    scores 338 (-106) (-6) (-22) (-74) (-58) (-2) (-70) (-38) (-106) (-38) (-22) (-42) (-58) 374 (-70),
    scores 314 (-6) 106 (-42) (-74) 42 62 6 (-62) (-6) 74 (-42) (-106) 42 (-314) 6,
    scores (-12) (-176) (-90) 74 (-12) (-176) (-90) 74 176 12 (-74) 90 176 12 (-74) 90,
    scores (-82) (-82) (-2) (-2) 82 82 2 2 (-82) (-82) (-2) (-2) 82 82 2 2,
    scores (-160) 160 (-74) 74 (-28) 28 58 (-58) 28 (-28) (-58) 58 160 (-160) 74 (-74),
    scores (-64) 64 64 (-64) 64 (-64) (-64) 64 (-64) 64 64 (-64) 64 (-64) (-64) 64,
    scores (-94) (-94) (-8) (-8) 94 94 8 8 94 94 8 8 (-94) (-94) (-8) (-8),
    scores (-94) 94 (-8) 8 94 (-94) 8 (-8) 94 (-94) 8 (-8) (-94) 94 (-8) 8]

def entry354 : Verified where
  hats := 9
  orientation := 896
  stars := [5, 7779, 24986, 644, 40, 1296, 64, 10240, 20480]
  model := model354
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-1955-2560-5124-8384-16640-30840-7`. -/
private def model355 : Model 9 where
  edge := ![(1,0), (1,2), (3,0), (2,4), (1,5), (1,4), (2,6), (2,3), (1,5), (1,3), (2,5), (2,7), (1,8), (1,7), (2,8)]
  normal := ![22, 0, 0, 6, 10, 5, 0, 0, 22, 8, 0, 6, 10, 5, 0]
  weight := ![64, 18, 82, 42, 66, 40, 64, 51, 51, 43, 43, 51, 51, 43, 43]
  coeff := ![
    scores (-146) 146 18 (-18) (-146) 146 18 (-18) (-146) 146 18 (-18) (-146) 146 18 (-18),
    scores 376 (-88) 88 (-376) (-24) (-20) 20 24 0 (-56) 56 0 (-24) (-20) 20 24,
    scores 276 (-24) 12 312 (-124) 4 40 (-88) (-100) (-56) (-20) (-64) (-124) 4 40 (-88),
    scores (-12) (-176) (-90) 74 (-12) (-176) (-90) 74 176 12 (-74) 90 176 12 (-74) 90,
    scores (-82) (-82) (-2) (-2) 82 82 2 2 (-82) (-82) (-2) (-2) 82 82 2 2,
    scores (-160) 160 (-74) 74 (-28) 28 58 (-58) 28 (-28) (-58) 58 160 (-160) 74 (-74),
    scores (-64) 64 64 (-64) 64 (-64) (-64) 64 (-64) 64 64 (-64) 64 (-64) (-64) 64,
    scores (-94) (-94) (-8) (-8) 94 94 8 8 94 94 8 8 (-94) (-94) (-8) (-8),
    scores (-94) 94 (-8) 8 94 (-94) 8 (-8) 94 (-94) 8 (-8) (-94) 94 (-8) 8]

def entry355 : Verified where
  hats := 9
  orientation := 640
  stars := [5, 13107, 19658, 644, 40, 1296, 64, 10240, 20480]
  model := model355
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

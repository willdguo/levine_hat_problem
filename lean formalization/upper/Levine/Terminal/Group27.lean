import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `3-12-48-3072-4608-6617-8448-16512-26214-384`. -/
private def model324 : Model 9 where
  edge := ![(1,2), (0,1), (0,3), (1,4), (1,3), (0,4), (0,2), (1,5), (1,6), (0,5), (0,6), (1,7), (1,8), (0,7), (0,8)]
  normal := ![4, 0, 0, 3, 3, 1, 1, 0, 4, 0, 0, 3, 3, 1, 1]
  weight := ![16, 4, 16, 16, 16, 12, 16, 12, 12, 12, 12, 12, 12, 12, 12]
  coeff := ![
    scores 96 (-16) (-96) 16 (-8) (-8) 8 8 0 (-16) 0 16 (-8) (-8) 8 8,
    scores 92 (-20) 100 (-12) (-20) (-20) (-12) (-12) (-4) (-20) 4 (-12) (-20) (-20) (-12) (-12),
    scores (-32) 32 0 0 0 0 (-32) 32 (-32) 32 0 0 0 0 (-32) 32,
    scores (-32) 32 0 0 0 0 32 (-32) (-32) 32 0 0 0 0 32 (-32),
    scores (-28) (-28) (-4) (-4) 28 28 4 4 (-28) (-28) (-4) (-4) 28 28 4 4,
    scores (-24) (-24) 0 0 (-24) (-24) 0 0 24 24 0 0 24 24 0 0,
    scores (-24) 24 0 0 (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0,
    scores (-24) (-24) 0 0 24 24 0 0 24 24 0 0 (-24) (-24) 0 0,
    scores (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0 (-24) 24 0 0]

def entry324 : Verified where
  hats := 9
  orientation := 0
  stars := [26214, 6555, 65, 20, 40, 640, 1280, 10240, 20480]
  model := model324
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-12-48-1991-3072-4608-8448-16512-30840-7`. -/
private def model325 : Model 9 where
  edge := ![(1,2), (0,1), (0,3), (1,4), (1,2), (0,4), (0,3), (1,5), (1,6), (0,5), (0,6), (1,7), (1,8), (0,7), (0,8)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores 24 (-4) (-24) 4 (-4) (-4) 4 4 0 (-4) 0 4 (-4) (-4) 4 4,
    scores 24 (-4) 24 (-4) (-4) (-4) (-4) (-4) 0 (-4) 0 (-4) (-4) (-4) (-4) (-4),
    scores (-8) 8 (-8) 8 0 0 0 0 (-8) 8 (-8) 8 0 0 0 0,
    scores (-8) 8 8 (-8) 0 0 0 0 (-8) 8 8 (-8) 0 0 0 0,
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-6) (-6) 0 0 (-6) (-6) 0 0 6 6 0 0 6 6 0 0,
    scores (-6) 6 0 0 (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0,
    scores (-6) (-6) 0 0 6 6 0 0 6 6 0 0 (-6) (-6) 0 0,
    scores (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0 (-6) 6 0 0]

def entry325 : Verified where
  hats := 9
  orientation := 0
  stars := [26214, 6555, 17, 68, 40, 640, 1280, 10240, 20480]
  model := model325
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-8-20-65-1958-2560-5120-8320-16640-30840-6`. -/
private def model326 : Model 11 where
  edge := ![(0,1), (2,3), (2,1), (3,4), (3,5), (2,4), (2,6), (2,7), (2,8), (3,7), (3,8), (2,9), (2,10), (3,9), (3,10)]
  normal := ![5, 0, 1, 2, 3, 0, 1, 0, 5, 0, 1, 2, 3, 0, 1]
  weight := ![20, 4, 16, 12, 16, 12, 16, 12, 12, 12, 12, 12, 12, 12, 12]
  coeff := ![
    scores 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20),
    scores (-36) 36 (-4) 4 (-36) 36 (-4) 4 (-36) 36 (-4) 4 (-36) 36 (-4) 4,
    scores 96 (-16) 0 16 (-8) (-8) 8 8 0 (-16) (-96) 16 (-8) (-8) 8 8,
    scores 72 (-8) (-16) 0 (-32) 0 (-24) 8 (-24) (-8) 80 0 (-32) 0 (-24) 8,
    scores (-24) (-24) 0 0 24 24 0 0 (-24) (-24) 0 0 24 24 0 0,
    scores (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16),
    scores (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16,
    scores (-24) (-24) 0 0 (-24) (-24) 0 0 24 24 0 0 24 24 0 0,
    scores (-24) 24 0 0 (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0,
    scores (-24) (-24) 0 0 24 24 0 0 24 24 0 0 (-24) (-24) 0 0,
    scores (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0 (-24) 24 0 0]

def entry326 : Verified where
  hats := 11
  orientation := 128
  stars := [1, 5, 6630, 26138, 40, 16, 64, 640, 1280, 10240, 20480]
  model := model326
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-8-20-65-2560-5120-8320-11564-16640-21234-289`. -/
private def model327 : Model 11 where
  edge := ![(0,1), (3,2), (2,1), (2,4), (3,5), (3,4), (2,6), (3,7), (2,8), (2,7), (3,8), (3,9), (2,10), (2,9), (3,10)]
  normal := ![5, 0, 1, 2, 3, 0, 1, 0, 5, 0, 1, 2, 3, 0, 1]
  weight := ![20, 4, 16, 12, 16, 12, 16, 12, 12, 12, 12, 12, 12, 12, 12]
  coeff := ![
    scores 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20),
    scores (-36) 36 (-4) 4 (-36) 36 (-4) 4 (-36) 36 (-4) 4 (-36) 36 (-4) 4,
    scores 88 (-24) (-16) 0 (-16) (-16) (-8) (-8) (-8) (-24) (-16) 96 (-16) (-16) (-8) (-8),
    scores 80 0 0 16 (-24) 8 (-8) 24 (-16) 0 0 (-80) (-24) 8 (-8) 24,
    scores (-24) (-24) 0 0 24 24 0 0 (-24) (-24) 0 0 24 24 0 0,
    scores (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16),
    scores (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16,
    scores (-24) (-24) 0 0 (-24) (-24) 0 0 24 24 0 0 24 24 0 0,
    scores (-24) 24 0 0 (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0,
    scores (-24) (-24) 0 0 24 24 0 0 24 24 0 0 (-24) (-24) 0 0,
    scores (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0 (-24) 24 0 0]

def entry327 : Verified where
  hats := 11
  orientation := 384
  stars := [1, 5, 13134, 19634, 40, 16, 64, 640, 1280, 10240, 20480]
  model := model327
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-66-2560-5120-8320-11565-16640-21232-288`. -/
private def model328 : Model 10 where
  edge := ![(1,0), (2,1), (2,3), (1,4), (0,5), (2,4), (2,5), (1,6), (1,7), (2,6), (2,7), (1,8), (1,9), (2,8), (2,9)]
  normal := ![4, 0, 1, 2, 1, 0, 0, 0, 4, 0, 1, 2, 1, 0, 0]
  weight := ![12, 2, 10, 6, 14, 8, 12, 8, 8, 8, 8, 8, 8, 8, 8]
  coeff := ![
    scores 2 (-2) 2 (-2) (-26) 26 (-26) 26 2 (-2) 2 (-2) (-26) 26 (-26) 26,
    scores 48 (-8) 52 (-4) 4 (-20) 8 (-16) (-16) (-8) (-12) (-4) 4 (-20) 8 (-16),
    scores 64 (-12) (-64) 12 (-8) (-4) 8 4 0 (-12) 0 12 (-8) (-4) 8 4,
    scores (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10),
    scores (-14) (-14) 2 2 14 14 (-2) (-2) (-14) (-14) 2 2 14 14 (-2) (-2),
    scores (-26) 26 (-2) 2 26 (-26) 2 (-2) (-26) 26 (-2) 2 26 (-26) 2 (-2),
    scores (-16) (-16) 0 0 (-16) (-16) 0 0 16 16 0 0 16 16 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0,
    scores (-16) (-16) 0 0 16 16 0 0 16 16 0 0 (-16) (-16) 0 0,
    scores (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0 (-16) 16 0 0]

def entry328 : Verified where
  hats := 10
  orientation := 768
  stars := [17, 6539, 26214, 4, 40, 80, 640, 1280, 10240, 20480]
  model := model328
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-66-2560-5120-6585-8320-16640-26212-384`. -/
private def model329 : Model 10 where
  edge := ![(1,0), (1,2), (2,3), (2,4), (0,5), (1,4), (2,5), (2,6), (1,7), (1,6), (2,7), (2,8), (1,9), (1,8), (2,9)]
  normal := ![4, 0, 1, 2, 1, 0, 0, 0, 4, 0, 1, 2, 1, 0, 0]
  weight := ![12, 2, 10, 6, 14, 8, 12, 8, 8, 8, 8, 8, 8, 8, 8]
  coeff := ![
    scores 2 (-2) 2 (-2) (-26) 26 (-26) 26 2 (-2) 2 (-2) (-26) 26 (-26) 26,
    scores 54 (-2) 2 (-54) 6 (-18) 18 (-6) (-10) (-2) 2 10 6 (-18) 18 (-6),
    scores 58 (-18) (-14) 62 (-10) (-6) (-2) (-6) (-6) (-18) (-14) (-2) (-10) (-6) (-2) (-6),
    scores (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10),
    scores (-14) (-14) 2 2 14 14 (-2) (-2) (-14) (-14) 2 2 14 14 (-2) (-2),
    scores (-26) 26 (-2) 2 26 (-26) 2 (-2) (-26) 26 (-2) 2 26 (-26) 2 (-2),
    scores (-16) (-16) 0 0 (-16) (-16) 0 0 16 16 0 0 16 16 0 0,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0,
    scores (-16) (-16) 0 0 16 16 0 0 16 16 0 0 (-16) (-16) 0 0,
    scores (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0 (-16) 16 0 0]

def entry329 : Verified where
  hats := 10
  orientation := 512
  stars := [17, 13091, 19662, 4, 40, 80, 640, 1280, 10240, 20480]
  model := model329
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-66-1957-2560-5120-8320-16640-30840-7`. -/
private def model330 : Model 10 where
  edge := ![(1,0), (2,1), (2,3), (1,4), (3,5), (2,4), (2,5), (1,6), (1,7), (2,6), (2,7), (1,8), (1,9), (2,8), (2,9)]
  normal := ![11, 0, 5, 3, 4, 1, 0, 0, 11, 0, 5, 3, 4, 1, 0]
  weight := ![40, 12, 32, 16, 40, 24, 28, 24, 24, 24, 24, 24, 24, 24, 24]
  coeff := ![
    scores (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40,
    scores 140 (-36) 164 (-12) 12 (-68) 36 (-44) (-52) (-36) (-28) (-12) 12 (-68) 36 (-44),
    scores 192 (-24) (-192) 24 (-8) (-16) 8 16 0 (-24) 0 24 (-8) (-16) 8 16,
    scores 8 (-8) 72 (-72) (-72) 72 (-8) 8 8 (-8) 72 (-72) (-72) 72 (-8) 8,
    scores (-40) (-40) 8 8 40 40 (-8) (-8) (-40) (-40) 8 8 40 40 (-8) (-8),
    scores (-68) 68 (-12) 12 68 (-68) 12 (-12) (-68) 68 (-12) 12 68 (-68) 12 (-12),
    scores (-48) (-48) 0 0 (-48) (-48) 0 0 48 48 0 0 48 48 0 0,
    scores (-48) 48 0 0 (-48) 48 0 0 48 (-48) 0 0 48 (-48) 0 0,
    scores (-48) (-48) 0 0 48 48 0 0 48 48 0 0 (-48) (-48) 0 0,
    scores (-48) 48 0 0 48 (-48) 0 0 48 (-48) 0 0 (-48) 48 0 0]

def entry330 : Verified where
  hats := 10
  orientation := 768
  stars := [1, 6539, 26214, 20, 40, 80, 640, 1280, 10240, 20480]
  model := model330
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-10-20-66-2560-5120-8320-13105-16640-19692-288`. -/
private def model331 : Model 10 where
  edge := ![(1,0), (1,2), (2,3), (2,4), (3,5), (1,4), (2,5), (2,6), (1,7), (1,6), (2,7), (2,8), (1,9), (1,8), (2,9)]
  normal := ![11, 0, 5, 3, 4, 1, 0, 0, 11, 0, 5, 3, 4, 1, 0]
  weight := ![40, 12, 32, 16, 40, 24, 28, 24, 24, 24, 24, 24, 24, 24, 24]
  coeff := ![
    scores (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40 (-40) 40,
    scores 172 (-4) 4 (-172) 28 (-52) 52 (-28) (-20) (-4) 4 20 28 (-52) 52 (-28),
    scores 160 (-56) (-32) 184 (-24) (-32) (-8) 0 (-32) (-56) (-32) (-8) (-24) (-32) (-8) 0,
    scores 8 (-8) 72 (-72) (-72) 72 (-8) 8 8 (-8) 72 (-72) (-72) 72 (-8) 8,
    scores (-40) (-40) 8 8 40 40 (-8) (-8) (-40) (-40) 8 8 40 40 (-8) (-8),
    scores (-68) 68 (-12) 12 68 (-68) 12 (-12) (-68) 68 (-12) 12 68 (-68) 12 (-12),
    scores (-48) (-48) 0 0 (-48) (-48) 0 0 48 48 0 0 48 48 0 0,
    scores (-48) 48 0 0 (-48) 48 0 0 48 (-48) 0 0 48 (-48) 0 0,
    scores (-48) (-48) 0 0 48 48 0 0 48 48 0 0 (-48) (-48) 0 0,
    scores (-48) 48 0 0 48 (-48) 0 0 48 (-48) 0 0 (-48) 48 0 0]

def entry331 : Verified where
  hats := 10
  orientation := 512
  stars := [1, 13091, 19662, 20, 40, 80, 640, 1280, 10240, 20480]
  model := model331
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-48-72-768-1152-2461-12288-22528-26214-2048`. -/
private def model332 : Model 10 where
  edge := ![(1,0), (2,3), (2,0), (3,1), (3,4), (2,1), (2,5), (2,6), (2,7), (3,6), (3,7), (2,8), (2,9), (3,8), (3,9)]
  normal := ![15, 0, 3, 4, 7, 0, 3, 0, 15, 0, 3, 4, 7, 0, 3]
  weight := ![56, 12, 44, 28, 44, 28, 44, 32, 32, 32, 32, 32, 32, 32, 32]
  coeff := ![
    scores (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12,
    scores 0 (-112) 56 (-56) 112 0 56 (-56) 0 (-112) 56 (-56) 112 0 56 (-56),
    scores 256 (-48) 0 48 (-16) (-16) 16 16 0 (-48) (-256) 48 (-16) (-16) 16 16,
    scores 188 (-28) (-44) (-4) (-84) 4 (-60) 28 (-68) (-28) 212 (-4) (-84) 4 (-60) 28,
    scores (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44),
    scores (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44,
    scores (-64) (-64) 0 0 (-64) (-64) 0 0 64 64 0 0 64 64 0 0,
    scores (-64) 64 0 0 (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0,
    scores (-64) (-64) 0 0 64 64 0 0 64 64 0 0 (-64) (-64) 0 0,
    scores (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0 (-64) 64 0 0]

def entry332 : Verified where
  hats := 10
  orientation := 720
  stars := [5, 41, 6630, 26138, 16, 64, 640, 1280, 10240, 20480]
  model := model332
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-48-72-768-1152-2534-12288-22528-26141-2052`. -/
private def model333 : Model 10 where
  edge := ![(1,0), (3,2), (2,0), (3,1), (2,4), (2,1), (3,5), (2,6), (3,7), (3,6), (2,7), (3,8), (2,9), (2,8), (3,9)]
  normal := ![15, 0, 3, 4, 7, 0, 3, 0, 15, 0, 3, 4, 7, 0, 3]
  weight := ![56, 12, 44, 28, 44, 28, 44, 32, 32, 32, 32, 32, 32, 32, 32]
  coeff := ![
    scores (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12 (-100) 100 (-12) 12,
    scores 0 (-112) 56 (-56) 112 0 56 (-56) 0 (-112) 56 (-56) 112 0 56 (-56),
    scores 232 (-72) (-16) (-16) (-40) (-40) (-48) 256 (-24) (-72) (-16) (-16) (-40) (-40) (-48) 0,
    scores 212 (-4) (-28) 60 (-60) 28 4 (-212) (-44) (-4) (-28) 60 (-60) 28 4 44,
    scores (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44),
    scores (-44) 44 44 (-44) 44 (-44) (-44) 44 (-44) 44 44 (-44) 44 (-44) (-44) 44,
    scores (-64) (-64) 0 0 (-64) (-64) 0 0 64 64 0 0 64 64 0 0,
    scores (-64) 64 0 0 (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0,
    scores (-64) (-64) 0 0 64 64 0 0 64 64 0 0 (-64) (-64) 0 0,
    scores (-64) 64 0 0 64 (-64) 0 0 64 (-64) 0 0 (-64) 64 0 0]

def entry333 : Verified where
  hats := 10
  orientation := 976
  stars := [5, 41, 13494, 19274, 16, 64, 640, 1280, 10240, 20480]
  model := model333
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-12-48-3072-4608-8448-13515-16512-19316-191`. -/
private def model334 : Model 10 where
  edge := ![(1,0), (2,1), (2,3), (1,4), (1,0), (2,4), (2,5), (1,6), (1,7), (2,6), (2,7), (1,8), (1,9), (2,8), (2,9)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores (-8) 8 (-8) 8 0 0 0 0 (-8) 8 (-8) 8 0 0 0 0,
    scores 24 (-4) 24 (-4) (-4) (-4) (-4) (-4) 0 (-4) 0 (-4) (-4) (-4) (-4) (-4),
    scores 24 (-4) (-24) 4 (-4) (-4) 4 4 0 (-4) 0 4 (-4) (-4) 4 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4,
    scores (-6) (-6) 0 0 (-6) (-6) 0 0 6 6 0 0 6 6 0 0,
    scores (-6) 6 0 0 (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0,
    scores (-6) (-6) 0 0 6 6 0 0 6 6 0 0 (-6) (-6) 0 0,
    scores (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0 (-6) 6 0 0]

def entry334 : Verified where
  hats := 10
  orientation := 800
  stars := [17, 6555, 26214, 4, 40, 64, 640, 1280, 10240, 20480]
  model := model334
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-six-251, original catalogue key `1-2-12-48-1991-3072-4608-8448-16512-30840-7`. -/
private def model335 : Model 10 where
  edge := ![(1,0), (1,2), (2,3), (2,4), (1,0), (1,4), (2,5), (2,6), (1,7), (1,6), (2,7), (2,8), (1,9), (1,8), (2,9)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores (-8) 8 (-8) 8 0 0 0 0 (-8) 8 (-8) 8 0 0 0 0,
    scores 24 (-4) 4 (-24) (-4) (-4) 4 4 0 (-4) 4 0 (-4) (-4) 4 4,
    scores 24 (-4) (-4) 24 (-4) (-4) (-4) (-4) 0 (-4) (-4) 0 (-4) (-4) (-4) (-4),
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4,
    scores (-6) (-6) 0 0 (-6) (-6) 0 0 6 6 0 0 6 6 0 0,
    scores (-6) 6 0 0 (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0,
    scores (-6) (-6) 0 0 6 6 0 0 6 6 0 0 (-6) (-6) 0 0,
    scores (-6) 6 0 0 6 (-6) 0 0 6 (-6) 0 0 (-6) 6 0 0]

def entry335 : Verified where
  hats := 10
  orientation := 544
  stars := [17, 13107, 19662, 4, 40, 64, 640, 1280, 10240, 20480]
  model := model335
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

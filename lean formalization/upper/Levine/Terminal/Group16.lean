import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-176-776-6502-12296-19584-26197-298`. -/
private def model192 : Model 7 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (1,3), (2,4), (2,3), (2,5), (2,6), (1,5), (1,6), (1,2), (0,2), (4,5), (0,1)]
  normal := ![1, 8, 3, 0, 3, 0, 0, 4, 3, 0, 0, 0, 0, 1, 0]
  weight := ![10, 12, 16, 4, 8, 14, 12, 8, 12, 18, 16, 10, 8, 22, 14]
  coeff := ![
    scores 48 (-48) (-12) 12 4 (-4) 0 0 4 (-4) 0 0 48 (-48) (-12) 12,
    scores 44 44 (-20) (-12) 28 4 (-92) 4 (-16) (-8) 0 0 (-48) 48 24 0,
    scores 16 (-16) (-12) 4 0 (-16) 76 12 12 (-4) (-16) 16 (-76) (-12) 0 16,
    scores (-36) 36 20 (-20) 4 (-4) 12 (-12) (-36) 36 20 (-20) 4 (-4) 12 (-12),
    scores 4 4 (-12) (-12) (-4) (-4) 12 12 (-40) (-40) 32 32 40 40 (-32) (-32),
    scores (-48) (-48) 32 32 (-4) (-4) (-12) (-12) 48 48 (-32) (-32) 4 4 12 12,
    scores (-28) 28 4 (-4) (-28) 28 4 (-4) 28 (-28) (-4) 4 28 (-28) (-4) 4]

def entry192 : Verified where
  hats := 7
  orientation := 0
  stars := [20485, 19995, 6626, 84, 8232, 8832, 1280]
  model := model192
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `1-10-38-2304-9216-10965-21120-21880-687`. -/
private def model193 : Model 8 where
  edge := ![(0,1), (0,2), (2,3), (4,2), (2,5), (4,0), (0,5), (4,2), (2,6), (4,0), (0,6), (1,7), (0,7), (0,2), (2,7)]
  normal := ![0, 0, 0, 1, 1, 2, 0, 1, 1, 2, 0, 0, 0, 0, 0]
  weight := ![2, 4, 6, 4, 4, 4, 4, 4, 4, 4, 4, 8, 6, 4, 2]
  coeff := ![
    scores 16 (-16) 0 0 (-4) 4 (-4) 4 (-4) 4 (-4) 4 16 16 0 (-32),
    scores 6 10 6 10 (-10) (-6) (-10) (-6) (-10) (-6) (-10) (-6) 6 10 6 10,
    scores 0 (-32) 0 0 4 (-4) (-4) 4 4 (-4) (-4) 4 0 0 0 32,
    scores (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6),
    scores 16 16 0 0 0 0 0 0 0 0 0 0 (-16) (-16) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0,
    scores (-16) 0 (-12) (-4) 16 0 12 4 16 0 12 4 (-16) 0 (-12) (-4)]

def entry193 : Verified where
  hats := 8
  orientation := 90
  stars := [13923, 2049, 24990, 4, 680, 80, 1280, 22528]
  model := model193
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `1-10-38-2304-9216-10965-21120-21880-685`. -/
private def model194 : Model 8 where
  edge := ![(0,1), (0,2), (2,3), (4,2), (2,5), (4,0), (0,5), (4,2), (2,6), (4,0), (0,6), (7,1), (0,7), (0,2), (2,7)]
  normal := ![0, 0, 0, 2, 7, 0, 3, 2, 7, 0, 3, 0, 0, 0, 0]
  weight := ![20, 6, 14, 12, 12, 12, 12, 12, 12, 12, 12, 24, 4, 18, 10]
  coeff := ![
    scores 48 (-48) 0 0 4 (-28) 28 (-4) 4 (-28) 28 (-4) 48 48 0 (-96),
    scores (-44) (-4) (-44) (-4) 4 44 4 44 4 44 4 44 (-44) (-4) (-44) (-4),
    scores 0 (-96) 0 0 16 8 (-16) (-8) 16 8 (-16) (-8) 0 0 0 96,
    scores (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14) (-14) 14 14 (-14),
    scores 48 48 0 0 0 0 0 0 0 0 0 0 (-48) (-48) 0 0,
    scores (-24) 24 0 0 24 (-24) 0 0 (-24) 24 0 0 24 (-24) 0 0,
    scores (-24) 24 0 0 (-24) 24 0 0 24 (-24) 0 0 24 (-24) 0 0,
    scores 10 38 30 18 (-10) (-38) (-30) (-18) (-10) (-38) (-30) (-18) 10 38 30 18]

def entry194 : Verified where
  hats := 8
  orientation := 91
  stars := [13923, 2049, 24990, 4, 680, 80, 1280, 22528]
  model := model194
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-13-2022-3072-4624-24960-30840-6`. -/
private def model195 : Model 7 where
  edge := ![(0,1), (0,2), (2,3), (4,2), (2,5), (4,0), (0,5), (4,2), (2,3), (4,0), (0,3), (6,1), (0,6), (0,2), (2,6)]
  normal := ![0, 0, 0, 3, 9, 1, 3, 3, 9, 1, 3, 0, 0, 0, 0]
  weight := ![24, 8, 20, 16, 16, 16, 16, 16, 16, 16, 16, 32, 8, 24, 12]
  coeff := ![
    scores 64 (-64) 0 0 0 (-32) 32 0 0 (-32) 32 0 64 64 0 (-128),
    scores (-56) (-8) (-56) (-8) 8 56 8 56 8 56 8 56 (-56) (-8) (-56) (-8),
    scores 0 (-128) 0 0 24 8 (-24) (-8) 24 8 (-24) (-8) 0 0 0 128,
    scores (-52) 52 20 (-20) (-52) 52 20 (-20) 12 (-12) 20 (-20) 12 (-12) 20 (-20),
    scores 64 64 0 0 0 0 0 0 0 0 0 0 (-64) (-64) 0 0,
    scores (-32) 32 0 0 32 (-32) 0 0 (-32) 32 0 0 32 (-32) 0 0,
    scores 12 52 36 28 (-12) (-52) (-36) (-28) (-12) (-52) (-36) (-28) 12 52 36 28]

def entry195 : Verified where
  hats := 7
  orientation := 91
  stars := [13923, 2049, 24990, 1284, 680, 80, 22528]
  model := model195
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `1-10-148-2560-5248-11565-16704-29298-2826`. -/
private def model196 : Model 8 where
  edge := ![(1,0), (2,0), (2,3), (4,0), (5,0), (2,4), (2,5), (6,2), (7,2), (0,6), (0,7), (0,2), (1,2), (4,6), (0,1)]
  normal := ![1, 1, 0, 1, 6, 0, 0, 0, 5, 0, 0, 0, 0, 7, 4]
  weight := ![16, 12, 20, 18, 14, 8, 12, 16, 14, 6, 12, 12, 6, 24, 10]
  coeff := ![
    scores (-20) (-4) (-52) 52 0 0 8 16 (-100) 4 (-20) (-4) 8 16 48 48,
    scores 12 (-12) 32 (-32) 20 (-20) 0 0 20 (-20) 0 0 12 (-12) 32 (-32),
    scores 4 (-20) (-100) 4 0 0 (-24) 8 100 (-4) (-4) 20 24 (-8) 0 0,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 34 34 2 2 (-34) (-34) (-2) (-2) (-14) (-14) 50 50 14 14 (-50) (-50),
    scores 2 (-2) 26 (-26) (-2) 2 (-26) 26 2 (-2) 26 (-26) (-2) 2 (-26) 26,
    scores (-14) (-14) 46 46 34 34 (-2) (-2) 14 14 (-46) (-46) (-34) (-34) 2 2,
    scores 2 (-2) 26 (-26) 2 (-2) 26 (-26) (-2) 2 (-26) 26 (-2) 2 (-26) 26]

def entry196 : Verified where
  hats := 8
  orientation := 876
  stars := [19995, 20481, 6630, 4, 8232, 80, 8832, 1280]
  model := model196
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-176-776-6630-12296-19456-26197-418`. -/
private def model197 : Model 7 where
  edge := ![(1,0), (2,0), (2,3), (4,0), (3,0), (2,4), (2,3), (5,2), (6,2), (0,5), (0,6), (0,2), (1,2), (4,5), (0,1)]
  normal := ![0, 0, 0, 1, 5, 0, 0, 1, 5, 0, 0, 0, 0, 8, 6]
  weight := ![16, 14, 18, 20, 14, 6, 12, 20, 14, 6, 12, 12, 8, 26, 10]
  coeff := ![
    scores (-24) (-8) (-52) 52 0 0 12 20 (-104) 0 (-20) (-4) 8 16 52 52,
    scores 14 (-14) 34 (-34) 18 (-18) (-2) 2 18 (-18) (-2) 2 14 (-14) 34 (-34),
    scores (-4) (-20) (-104) 0 0 0 (-28) (-4) 104 0 4 20 28 4 0 0,
    scores (-16) 16 44 (-44) (-20) 20 (-8) 8 (-16) 16 44 (-44) (-20) 20 (-8) 8,
    scores 40 40 0 0 (-40) (-40) 0 0 (-12) (-12) 52 52 12 12 (-52) (-52),
    scores (-12) (-12) 52 52 40 40 0 0 12 12 (-52) (-52) (-40) (-40) 0 0,
    scores 2 (-2) 26 (-26) 2 (-2) 26 (-26) (-2) 2 (-26) 26 (-2) 2 (-26) 26]

def entry197 : Verified where
  hats := 7
  orientation := 876
  stars := [19995, 20481, 6630, 84, 8232, 8832, 1280]
  model := model197
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-200-768-6429-26214-31872-768`. -/
private def model198 : Model 7 where
  edge := ![(1,0), (2,3), (2,0), (3,4), (3,5), (2,4), (2,5), (6,3), (0,3), (6,2), (0,2), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0]
  weight := ![5, 1, 4, 2, 3, 3, 2, 3, 2, 2, 3, 3, 2, 2, 3]
  coeff := ![
    scores 1 (-1) (-3) 3 (-9) 9 (-1) 1 (-19) 19 1 (-1) (-9) 9 (-1) 1,
    scores 10 0 6 (-4) 0 (-10) 4 (-6) 0 (-10) 4 (-6) 10 0 6 (-4),
    scores 0 0 0 0 0 (-4) 0 4 20 (-4) (-20) 4 0 (-4) 0 4,
    scores (-6) (-4) (-4) (-2) (-6) 0 (-4) 2 14 0 16 2 (-6) 0 (-4) 2,
    scores (-5) (-5) 1 1 5 5 (-1) (-1) (-5) (-5) 1 1 5 5 (-1) (-1),
    scores (-5) 5 (-1) 1 5 (-5) 1 (-1) (-5) 5 (-1) 1 5 (-5) 1 (-1),
    scores 5 5 1 1 5 5 1 1 (-5) (-5) (-1) (-1) (-5) (-5) (-1) (-1)]

def entry198 : Verified where
  hats := 7
  orientation := 650
  stars := [21765, 10241, 26214, 6554, 40, 80, 640]
  model := model198
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `30-992-11437-21843-31232-1`. -/
private def model199 : Model 5 where
  edge := ![(1,0), (3,2), (3,2), (3,1), (3,4), (2,1), (2,4), (3,4), (0,2), (2,4), (0,3), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 0, 5, 0, 0, 0, 0, 2, 0, 0, 0, 4, 2, 0, 1]
  weight := ![8, 6, 2, 7, 9, 11, 5, 9, 11, 13, 7, 2, 10, 8, 4]
  coeff := ![
    scores 24 (-24) 2 (-2) (-4) 4 (-10) 10 (-40) 40 (-18) 18 (-12) 12 (-6) 6,
    scores 0 (-16) 6 (-10) 16 0 10 (-6) (-20) (-36) 18 2 36 20 (-2) (-18),
    scores (-2) 22 (-20) 0 (-10) 18 (-12) 4 18 (-18) 4 (-4) (-38) (-38) 60 16,
    scores 14 26 12 4 6 14 4 (-8) 34 (-22) 4 (-16) (-22) (-2) (-52) 4,
    scores (-36) (-8) 0 8 (-8) (-36) 8 0 8 36 (-8) 0 36 8 0 (-8)]

def entry199 : Verified where
  hats := 5
  orientation := 976
  stars := [21761, 10281, 25446, 7326, 720]
  model := model199
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-840-6549-12360-19584-26150-281`. -/
private def model200 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (3,4), (3,4), (2,4), (2,4), (3,5), (3,6), (2,5), (2,6), (1,3), (0,3), (1,2), (0,2)]
  normal := ![4, 1, 0, 0, 5, 0, 5, 0, 5, 0, 5, 1, 4, 1, 0]
  weight := ![28, 12, 20, 16, 16, 16, 16, 16, 16, 16, 16, 20, 8, 12, 20]
  coeff := ![
    scores 76 (-76) (-4) 4 20 (-20) 20 (-20) 20 (-20) 20 (-20) 76 (-76) (-4) 4,
    scores (-16) 80 0 16 (-80) 16 (-16) 0 (-80) 16 (-16) 0 (-16) 80 0 16,
    scores 20 (-4) (-20) 4 20 (-20) (-20) 20 20 (-20) (-20) 20 (-108) (-4) 108 4,
    scores 48 0 24 (-24) 40 24 16 0 40 24 16 0 (-80) 0 (-104) (-24),
    scores (-64) 0 0 0 64 0 0 0 (-64) 0 0 0 64 0 0 0,
    scores (-32) (-32) 0 0 (-32) (-32) 0 0 32 32 0 0 32 32 0 0,
    scores (-32) 32 0 0 (-32) 32 0 0 32 (-32) 0 0 32 (-32) 0 0]

def entry200 : Verified where
  hats := 7
  orientation := 256
  stars := [20485, 10245, 26210, 6554, 120, 640, 1280]
  model := model200
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-768-1224-6429-12288-19584-25190-409`. -/
private def model201 : Model 8 where
  edge := ![(0,1), (3,2), (0,1), (3,4), (3,5), (2,4), (2,5), (3,6), (3,7), (2,6), (2,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 16 (-16) 0 0 0 0 0 0 0 0 0 0 16 (-16) 0 0,
    scores 0 16 0 0 (-16) 0 0 0 (-16) 0 0 0 0 16 0 0,
    scores 8 0 (-8) 0 8 0 (-8) 0 8 0 (-8) 0 (-24) 0 24 0,
    scores 8 0 8 0 8 0 8 0 8 0 8 0 (-24) 0 (-24) 0,
    scores (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0 8 8 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) (-8) 0 0 (-8) (-8) 0 0 8 8 0 0 8 8 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry201 : Verified where
  hats := 8
  orientation := 256
  stars := [20485, 10245, 26210, 6554, 40, 80, 640, 1280]
  model := model201
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-840-6301-13056-19584-25702-537`. -/
private def model202 : Model 7 where
  edge := ![(0,1), (3,2), (0,1), (2,4), (2,5), (3,4), (3,5), (3,4), (3,6), (2,4), (2,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![1, 0, 2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 2]
  weight := ![8, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 2, 6, 6, 2]
  coeff := ![
    scores 20 (-20) 8 (-8) 4 (-4) 0 0 4 (-4) 0 0 20 (-20) 8 (-8),
    scores (-4) 20 (-8) 0 (-20) 4 0 8 (-20) 4 0 8 (-4) 20 (-8) 0,
    scores 4 0 (-4) 8 4 (-8) (-4) 0 4 (-8) 28 0 (-28) 0 (-4) 8,
    scores 12 0 4 0 12 8 4 (-8) 12 8 (-28) (-8) (-20) 0 4 0,
    scores (-16) (-16) 0 0 0 0 0 0 0 0 0 0 16 16 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry202 : Verified where
  hats := 7
  orientation := 256
  stars := [20485, 10245, 7706, 25058, 680, 80, 1280]
  model := model202
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- through-four, original catalogue key `3-48-768-1224-6446-12288-19584-25173-685`. -/
private def model203 : Model 8 where
  edge := ![(0,1), (3,2), (0,1), (4,3), (2,5), (4,2), (3,5), (6,3), (2,7), (6,2), (3,7), (1,3), (0,3), (1,2), (0,2)]
  normal := ![1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
  weight := ![4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 16 (-16) 0 0 0 0 0 0 0 0 0 0 16 (-16) 0 0,
    scores 0 16 0 0 (-16) 0 0 0 (-16) 0 0 0 0 16 0 0,
    scores (-8) (-16) 24 0 8 0 (-8) 0 8 0 (-8) 0 (-8) 16 (-8) 0,
    scores (-8) (-16) (-24) 0 8 0 8 0 8 0 8 0 (-8) 16 8 0,
    scores 8 8 0 0 (-8) (-8) 0 0 8 8 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 8 (-8) 0 0 (-8) 8 0 0 8 (-8) 0 0,
    scores 8 8 0 0 8 8 0 0 (-8) (-8) 0 0 (-8) (-8) 0 0,
    scores (-8) 8 0 0 (-8) 8 0 0 8 (-8) 0 0 8 (-8) 0 0]

def entry203 : Verified where
  hats := 8
  orientation := 346
  stars := [20485, 10245, 25394, 7370, 40, 80, 640, 1280]
  model := model203
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

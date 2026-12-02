import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-48-200-6429-13056-19584-26214-25`. -/
private def model60 : Model 7 where
  edge := ![(1,0), (2,3), (2,4), (3,5), (4,5), (5,2), (0,2), (5,0), (5,1), (2,6), (2,3), (6,5), (3,5), (0,2), (1,2)]
  normal := ![1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![4, 2, 2, 2, 2, 2, 2, 0, 4, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores 0 4 (-8) 4 (-8) 4 0 4 (-4) 0 (-4) 8 (-4) 8 (-4) 0,
    scores 2 (-2) (-2) 2 (-2) 2 2 (-2) 6 (-6) 10 (-10) 10 (-10) 6 (-6),
    scores 0 0 0 0 16 0 (-16) 0 0 0 0 0 0 0 0 0,
    scores 0 0 8 0 (-8) 0 0 0 0 0 0 8 0 (-8) 0 0,
    scores 0 0 4 (-4) (-4) 4 0 0 0 0 4 (-4) (-4) 4 0 0,
    scores (-2) (-2) (-6) (-6) 10 (-6) 14 (-2) (-2) 6 (-6) 2 (-6) 2 (-2) 6,
    scores 0 0 4 4 (-4) (-4) 0 0 0 0 (-4) (-4) 4 4 0 0]

def entry60 : Verified where
  hats := 7
  orientation := 541
  stars := [8385, 16641, 26214, 5130, 20, 6584, 2560]
  model := model60
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-200-6446-13056-19584-26197-42`. -/
private def model61 : Model 7 where
  edge := ![(1,0), (2,3), (4,5), (3,5), (2,4), (5,2), (0,2), (5,0), (5,1), (6,5), (2,3), (2,6), (3,5), (0,2), (1,2)]
  normal := ![1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![4, 2, 2, 2, 2, 2, 2, 0, 4, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores 0 4 (-8) 4 (-8) 4 0 4 (-4) 0 (-4) 8 (-4) 8 (-4) 0,
    scores 2 (-2) (-2) 2 (-2) 2 2 (-2) 6 (-6) 10 (-10) 10 (-10) 6 (-6),
    scores 0 0 8 0 8 0 (-16) 0 0 0 0 (-8) 0 8 0 0,
    scores 0 0 8 0 (-8) 0 0 0 0 0 0 8 0 (-8) 0 0,
    scores 0 0 (-4) 4 4 (-4) 0 0 0 0 (-4) 4 4 (-4) 0 0,
    scores (-2) (-2) 2 (-6) 2 (-6) 14 (-2) (-2) 6 (-6) (-6) (-6) 10 (-2) 6,
    scores 0 0 (-4) (-4) 4 4 0 0 0 0 4 4 (-4) (-4) 0 0]

def entry61 : Verified where
  hats := 7
  orientation := 542
  stars := [8385, 16641, 27762, 5130, 20, 5036, 2560]
  model := model61
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-7453-13184-18504-26214-17`. -/
private def model62 : Model 6 where
  edge := ![(1,2), (0,3), (0,4), (1,3), (1,4), (0,1), (0,2), (1,2), (5,3), (0,3), (0,5), (1,3), (1,5), (0,2), (0,1)]
  normal := ![1, 0, 2, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 1, 0]
  weight := ![4, 5, 3, 2, 4, 3, 3, 3, 7, 4, 2, 3, 5, 4, 4]
  coeff := ![
    scores 28 4 (-28) (-4) 0 4 0 (-4) 0 0 0 0 4 0 (-4) 0,
    scores 14 (-4) 28 (-6) 0 2 (-14) 4 0 (-14) (-2) 0 2 0 4 (-14),
    scores (-14) 0 0 2 0 2 (-14) 0 0 14 (-2) 0 (-2) 0 0 14,
    scores (-21) (-7) (-3) 11 (-11) 3 7 21 7 (-7) 9 (-5) 5 (-9) 7 (-7),
    scores (-7) 7 (-1) 1 1 (-1) 7 (-7) (-7) 7 (-1) 1 1 (-1) 7 (-7),
    scores 0 0 4 (-4) 10 (-10) 14 (-14) 0 0 (-4) 4 (-10) 10 (-14) 14]

def entry62 : Verified where
  hats := 6
  orientation := 4
  stars := [26214, 22713, 8385, 2826, 20, 5376]
  model := model62
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-10-1016-7189-26214-31104-15`. -/
private def model63 : Model 6 where
  edge := ![(1,2), (0,3), (0,3), (1,2), (4,3), (0,1), (0,5), (2,3), (1,5), (0,2), (0,1), (1,3), (2,3), (0,1), (0,2)]
  normal := ![1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0]
  weight := ![2, 2, 2, 2, 4, 2, 2, 2, 4, 2, 2, 0, 2, 2, 2]
  coeff := ![
    scores 16 0 (-16) 0 0 0 0 0 0 0 0 0 0 0 0 0,
    scores 2 (-6) 14 (-2) 6 (-2) 2 (-14) 2 2 (-2) 6 (-2) (-2) (-6) 2,
    scores (-4) 0 4 0 0 4 0 12 (-4) 0 (-12) 0 0 4 0 (-4),
    scores (-12) 4 (-4) 4 0 (-8) 8 (-8) (-4) 4 4 4 0 0 8 0,
    scores 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4,
    scores (-6) 6 (-2) 2 (-2) 2 (-6) 6 2 (-2) 6 (-6) 6 (-6) 2 (-2)]

def entry63 : Verified where
  hats := 6
  orientation := 32
  stars := [26214, 11561, 21129, 6294, 16, 320]
  model := model63
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-138-276-9830-22649-32640-6`. -/
private def model64 : Model 6 where
  edge := ![(3,2), (0,1), (0,2), (4,2), (5,2), (0,1), (0,1), (1,4), (1,2), (0,4), (0,2), (1,2), (1,3), (0,2), (0,3)]
  normal := ![17, 0, 11, 12, 0, 20, 0, 0, 0, 0, 4, 17, 0, 7, 0]
  weight := ![32, 42, 44, 56, 88, 44, 46, 28, 52, 48, 58, 36, 60, 30, 40]
  coeff := ![
    scores 352 (-24) (-352) 24 32 0 (-32) 0 0 16 0 (-16) (-40) 0 40 0,
    scores 44 (-88) 308 (-8) 32 (-44) (-64) 44 (-308) 8 (-44) 88 64 (-44) (-32) 44,
    scores (-396) 152 (-132) 8 24 220 168 (-44) (-44) 64 (-132) 32 112 (-132) 144 (-44),
    scores (-68) 68 12 (-12) 132 (-132) 52 (-52) 132 (-132) 52 (-52) (-68) 68 12 (-12),
    scores (-20) (-20) 76 76 (-132) (-132) (-36) (-36) 132 132 36 36 20 20 (-76) (-76),
    scores 88 (-88) 88 (-88) (-88) 88 (-88) 88 88 (-88) 88 (-88) (-88) 88 (-88) 88]

def entry64 : Verified where
  hats := 6
  orientation := 608
  stars := [26214, 6626, 11549, 20481, 648, 16]
  model := model64
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-138-9830-14457-16660-24448-11`. -/
private def model65 : Model 6 where
  edge := ![(2,3), (0,1), (1,2), (2,4), (1,5), (0,4), (0,1), (1,4), (2,1), (0,4), (0,2), (2,1), (1,3), (0,2), (0,3)]
  normal := ![3, 0, 0, 2, 0, 0, 0, 0, 1, 0, 1, 3, 0, 2, 0]
  weight := ![5, 3, 6, 7, 12, 6, 9, 7, 8, 4, 7, 4, 5, 5, 8]
  coeff := ![
    scores 42 (-6) (-42) 6 (-14) 6 14 (-6) (-6) 6 6 (-6) (-10) 6 10 (-6),
    scores 6 (-6) 18 (-6) (-2) 18 (-26) 54 6 (-18) 18 (-18) 2 (-30) (-22) 6,
    scores 6 6 42 (-10) (-6) (-6) 10 (-42) 6 10 (-6) 2 (-10) (-6) (-2) 6,
    scores (-18) 18 (-2) 2 8 (-8) (-8) 8 8 (-8) (-8) 8 (-18) 18 (-2) 2,
    scores (-24) (-24) (-4) (-4) 2 2 (-2) (-2) (-2) (-2) 2 2 24 24 4 4,
    scores (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12)]

def entry65 : Verified where
  hats := 6
  orientation := 5
  stars := [26210, 6614, 11533, 20481, 680, 16]
  model := model65
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-1008-7709-25702-31104-903`. -/
private def model66 : Model 5 where
  edge := ![(1,0), (3,2), (1,2), (3,2), (1,0), (1,4), (1,4), (0,2), (4,2), (0,3), (1,3), (0,3), (1,3), (0,2), (1,2)]
  normal := ![0, 0, 3, 9, 8, 0, 0, 0, 0, 8, 21, 15, 4, 0, 0]
  weight := ![36, 32, 20, 36, 48, 68, 32, 48, 34, 22, 44, 46, 24, 20, 34]
  coeff := ![
    scores 52 220 (-32) 136 16 (-8) 12 (-12) (-220) (-52) (-136) 32 8 (-16) 12 (-12),
    scores 306 (-170) (-90) (-46) (-106) (-30) 34 102 102 34 18 (-154) (-78) (-58) 102 34,
    scores (-224) (-48) (-12) (-52) (-44) (-4) (-48) 48 48 (-48) 44 4 12 52 224 48,
    scores (-68) 68 0 (-40) 0 40 68 (-68) 204 68 8 48 (-8) (-48) (-204) (-68),
    scores (-66) (-70) 134 2 134 2 (-66) (-70) (-134) (-2) 66 70 66 70 (-134) (-2)]

def entry66 : Verified where
  hats := 5
  orientation := 868
  stars := [10897, 21621, 24974, 7690, 352]
  model := model66
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-138-1364-14456-16935-32640-39`. -/
private def model67 : Model 6 where
  edge := ![(0,1), (2,3), (2,1), (4,1), (5,1), (2,3), (2,3), (4,2), (0,2), (4,3), (0,3), (1,2), (0,2), (1,3), (0,3)]
  normal := ![5, 0, 0, 10, 1, 11, 18, 0, 1, 0, 13, 10, 0, 6, 0]
  weight := ![38, 48, 24, 56, 56, 34, 44, 30, 40, 40, 40, 54, 26, 18, 52]
  coeff := ![
    scores 196 (-196) 12 (-12) 40 (-40) 64 (-64) (-120) 120 64 (-64) 36 (-36) 12 (-12),
    scores (-102) 134 (-90) 50 (-22) (-10) 62 (-22) (-246) (-10) (-162) (-22) 122 134 134 50,
    scores 0 (-4) (-300) (-32) 4 72 16 4 300 32 0 4 (-16) (-4) (-4) (-72),
    scores (-276) (-4) 276 4 20 (-92) (-20) 92 24 (-72) (-24) 72 40 (-24) (-40) 24,
    scores 126 126 46 46 14 14 (-66) (-66) (-14) (-14) 66 66 (-126) (-126) (-46) (-46),
    scores 56 (-56) 56 (-56) (-56) 56 (-56) 56 56 (-56) 56 (-56) (-56) 56 (-56) 56]

def entry67 : Verified where
  hats := 6
  orientation := 234
  stars := [21761, 10269, 6630, 26210, 648, 16]
  model := model67
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-138-1364-4647-26744-32640-7`. -/
private def model68 : Model 6 where
  edge := ![(1,0), (3,2), (3,2), (1,4), (1,5), (3,2), (1,2), (4,2), (0,2), (4,3), (0,3), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 0, 0, 7, 0, 3, 0, 0, 0, 6, 6, 3, 0, 5]
  weight := ![24, 14, 10, 24, 12, 22, 14, 20, 16, 12, 24, 16, 8, 12, 12]
  coeff := ![
    scores 36 (-36) (-36) 36 (-4) 4 (-28) 28 (-84) 84 (-12) 12 (-44) 44 (-20) 20,
    scores 102 2 50 6 (-54) (-50) (-2) (-54) 46 (-54) 42 (-2) 2 6 6 (-46),
    scores (-120) (-24) 0 0 0 8 (-24) 0 0 0 120 24 24 0 0 (-8),
    scores (-14) 38 14 (-38) (-10) (-6) 10 6 106 14 (-106) (-14) 14 (-30) (-14) 30,
    scores 8 8 (-16) (-16) 56 56 32 32 (-56) (-56) (-32) (-32) (-8) (-8) 16 16,
    scores (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12)]

def entry68 : Verified where
  hats := 6
  orientation := 922
  stars := [21761, 10329, 6630, 26150, 648, 16]
  model := model68
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-1634-10537-20821-32384-256`. -/
private def model69 : Model 5 where
  edge := ![(0,1), (3,2), (3,2), (3,4), (0,4), (4,2), (0,1), (1,4), (0,4), (1,2), (0,2), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 0, 0, 4, 0, 1, 0, 0, 0, 0, 0, 3, 2, 0, 0]
  weight := ![2, 1, 3, 10, 8, 9, 7, 5, 3, 6, 4, 5, 7, 4, 6]
  coeff := ![
    scores 37 (-37) 3 (-3) (-19) 19 (-1) 1 (-3) 3 3 (-3) (-7) 7 3 (-3),
    scores 11 29 5 (-5) 7 (-3) (-11) 7 (-29) (-11) 5 (-5) 3 (-7) (-7) 11,
    scores (-33) (-7) 33 7 5 7 (-5) (-7) 7 (-7) (-7) 7 5 15 (-5) (-15),
    scores 2 10 (-6) 14 6 (-14) (-2) (-10) 26 6 18 10 (-18) (-10) (-26) (-6),
    scores (-17) 5 (-35) (-13) 1 (-9) 19 9 (-1) 9 (-19) (-9) 17 (-5) 35 13]

def entry69 : Verified where
  hats := 5
  orientation := 400
  stars := [21841, 10945, 26150, 6158, 440]
  model := model69
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-2883-9517-24192-28784-909`. -/
private def model70 : Model 5 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (4,1), (3,4), (0,4), (1,4), (0,4), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 18, 0, 6, 10, 1, 0, 0, 1, 0, 0, 4, 0, 0, 13]
  weight := ![24, 32, 30, 34, 12, 38, 42, 18, 14, 24, 46, 18, 20, 48, 24]
  coeff := ![
    scores 170 (-170) (-54) 54 (-2) 2 38 (-38) (-38) 38 18 (-18) (-34) 34 94 (-94),
    scores 72 144 (-72) 0 (-36) (-12) 12 36 (-144) (-72) 0 72 12 36 (-36) (-12),
    scores (-204) (-12) 60 (-52) (-60) 52 204 12 12 (-60) (-4) (-12) 4 12 (-12) 60,
    scores 28 16 (-28) (-16) 96 (-12) (-96) 12 172 64 (-172) (-64) (-48) (-60) 48 60,
    scores (-66) 22 94 14 2 (-30) (-158) (-22) (-2) 30 158 22 66 (-22) (-94) (-14)]

def entry70 : Verified where
  hats := 5
  orientation := 480
  stars := [21825, 10897, 7694, 24614, 504]
  model := model70
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-1638-10537-21585-31616-1`. -/
private def model71 : Model 5 where
  edge := ![(0,1), (2,3), (2,3), (2,4), (2,1), (3,4), (0,4), (1,4), (0,4), (1,4), (0,4), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 0, 2, 0, 1, 0, 6, 0, 0, 11, 0, 2, 0, 0, 1]
  weight := ![10, 20, 12, 10, 4, 16, 20, 14, 22, 10, 4, 18, 14, 4, 6]
  coeff := ![
    scores 76 (-76) 16 (-16) (-4) 4 40 (-40) (-16) 16 (-36) 36 (-16) 16 20 (-20),
    scores 32 60 4 32 (-4) 8 (-16) (-4) (-60) (-32) (-32) (-4) (-8) 4 4 16,
    scores 14 10 (-50) (-6) 50 6 (-14) (-10) 78 18 14 2 (-14) (-2) (-78) (-18),
    scores (-26) 10 26 (-10) (-38) (-26) 38 26 (-6) 6 6 (-6) (-58) (-22) 58 22,
    scores (-96) (-4) 4 0 (-4) 8 (-48) 28 4 (-8) 48 (-28) 96 4 (-4) 0]

def entry71 : Verified where
  hats := 5
  orientation := 32
  stars := [21825, 10897, 6174, 24614, 2024]
  model := model71
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

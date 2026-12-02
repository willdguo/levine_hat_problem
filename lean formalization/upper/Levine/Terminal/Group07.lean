import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `139-881-7708-24678-32128-537`. -/
private def model84 : Model 5 where
  edge := ![(1,0), (3,2), (0,3), (4,3), (1,4), (4,2), (0,2), (4,0), (1,3), (0,2), (1,2), (3,0), (1,3), (0,2), (1,2)]
  normal := ![0, 0, 0, 0, 0, 0, 5, 7, 0, 0, 0, 5, 3, 7, 0]
  weight := ![8, 12, 10, 20, 12, 8, 10, 22, 24, 20, 12, 12, 10, 14, 22]
  coeff := ![
    scores 12 (-12) (-96) (-40) (-12) 4 (-24) (-8) 12 (-12) 40 96 (-4) 12 8 24,
    scores 88 (-88) 20 (-20) 0 0 20 (-20) (-48) 48 20 (-20) (-8) 8 (-28) 28,
    scores (-98) (-10) 98 10 10 (-30) (-10) 30 38 (-10) (-38) 10 2 2 (-2) (-2),
    scores (-40) 48 (-44) 4 (-4) 44 (-8) 0 4 (-44) 0 (-88) 48 40 44 (-4),
    scores 38 62 22 46 6 (-18) 22 (-2) (-6) 18 (-22) 2 (-38) (-62) (-22) (-46)]

def entry84 : Verified where
  hats := 5
  orientation := 857
  stars := [10949, 21777, 26210, 6414, 184]
  model := model84
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-486-7701-12416-19200-25720-410`. -/
private def model85 : Model 6 where
  edge := ![(0,1), (2,3), (2,3), (1,4), (1,3), (1,4), (1,5), (3,4), (3,5), (2,4), (2,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![19, 0, 29, 0, 0, 0, 0, 0, 8, 0, 4, 11, 0, 5, 24]
  weight := ![84, 62, 32, 40, 76, 44, 62, 52, 64, 48, 58, 12, 72, 66, 28]
  coeff := ![
    scores 184 (-184) 128 (-128) (-16) 16 40 (-40) (-16) 16 40 (-40) 184 (-184) 128 (-128),
    scores 216 108 (-128) 12 (-384) 60 (-40) 156 60 (-48) (-20) 120 (-228) 216 (-148) 48,
    scores 106 (-18) (-106) 18 294 58 (-294) (-58) 82 78 (-82) (-78) (-106) 2 106 (-2),
    scores (-138) 94 50 154 182 (-178) 370 (-118) (-202) (-2) (-14) 58 (-218) (-34) (-30) 26,
    scores (-184) (-184) 0 0 (-16) (-16) (-8) (-8) 16 16 8 8 184 184 0 0,
    scores (-184) 184 56 (-56) (-60) 60 (-68) 68 60 (-60) 68 (-68) 184 (-184) (-56) 56]

def entry85 : Verified where
  hats := 6
  orientation := 0
  stars := [20481, 10361, 26118, 6550, 680, 1344]
  model := model85
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-328-6685-26214-32128-512`. -/
private def model86 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,1), (1,5), (0,5), (1,4), (0,4), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1]
  weight := ![3, 4, 3, 4, 3, 6, 5, 4, 3, 4, 3, 2, 5, 4, 3]
  coeff := ![
    scores 28 (-28) 0 0 (-4) 4 0 0 0 0 (-4) 4 0 0 4 (-4),
    scores 14 26 (-14) (-2) (-4) (-4) 8 8 (-14) (-2) (-10) 2 (-8) (-8) 4 4,
    scores (-25) (-3) 3 1 (-3) (-1) 25 3 3 (-7) 3 (-7) (-3) 7 (-3) 7,
    scores (-3) 3 3 (-3) 11 5 (-11) (-5) 11 5 (-11) (-5) (-3) 3 3 (-3),
    scores (-3) 3 (-3) 3 (-11) (-5) (-11) (-5) 11 5 11 5 3 (-3) 3 (-3),
    scores (-11) (-1) 11 1 11 1 (-11) (-1) (-11) (-1) 11 1 11 1 (-11) (-1)]

def entry86 : Verified where
  hats := 6
  orientation := 320
  stars := [21845, 10929, 7694, 24578, 392, 96]
  model := model86
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-456-6685-26214-32128-512`. -/
private def model87 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (3,2), (0,1), (1,4), (0,4), (1,2), (0,2), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 6, 0, 5, 9, 0, 6, 0, 0, 5, 7, 7, 1, 0, 0]
  weight := ![23, 24, 21, 28, 19, 40, 29, 20, 27, 20, 29, 32, 11, 20, 25]
  coeff := ![
    scores 184 (-184) (-24) 24 16 (-16) 24 (-24) 0 0 8 (-8) (-24) 24 0 0,
    scores 90 174 (-70) 14 (-56) (-48) 24 32 (-94) (-10) (-94) (-10) (-32) (-24) 48 56,
    scores (-165) (-19) 15 (-23) (-19) 27 (-19) 43 19 (-43) 19 (-27) (-15) 23 165 19,
    scores 9 31 (-39) (-17) 39 17 (-9) (-31) 95 73 47 25 (-47) (-25) (-95) (-73),
    scores (-69) (-11) 69 11 69 11 (-69) (-11) (-69) (-11) 69 11 69 11 (-69) (-11),
    scores (-49) 9 49 (-9) (-49) 9 49 (-9) 49 (-9) (-49) 9 49 (-9) (-49) 9]

def entry87 : Verified where
  hats := 6
  orientation := 320
  stars := [21845, 10929, 24974, 6154, 96, 1536]
  model := model87
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-776-6421-26214-31944-823`. -/
private def model88 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,2), (1,2), (0,2), (1,4), (0,4), (1,5), (0,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 1, 0]
  weight := ![2, 4, 4, 4, 4, 4, 2, 3, 3, 5, 3, 1, 3, 3, 3]
  coeff := ![
    scores 24 (-24) 0 0 0 0 (-4) 4 0 0 0 0 0 0 (-4) 4,
    scores 14 18 (-10) (-6) (-2) 2 2 6 (-10) (-6) (-2) 2 (-10) (-6) 2 6,
    scores (-26) 0 2 4 10 0 14 (-4) (-18) (-4) 10 0 2 4 6 0,
    scores (-2) 4 2 (-4) 10 4 (-10) (-4) 10 4 (-10) (-4) (-2) 4 2 (-4),
    scores (-2) 4 (-2) 4 (-10) (-4) (-10) (-4) 10 4 10 4 2 (-4) 2 (-4),
    scores (-8) (-2) 8 2 (-8) (-2) 8 2 8 2 (-8) (-2) 8 2 (-8) (-2)]

def entry88 : Verified where
  hats := 6
  orientation := 320
  stars := [21845, 10913, 6270, 24578, 392, 1536]
  model := model88
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-840-7198-26213-31104-4`. -/
private def model89 : Model 6 where
  edge := ![(0,1), (3,2), (3,1), (4,2), (0,1), (1,5), (0,5), (1,4), (0,4), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 7, 6, 1, 0, 4, 0, 0, 0, 3, 0, 7, 14, 0, 0]
  weight := ![20, 20, 28, 26, 18, 38, 18, 24, 16, 38, 18, 8, 28, 14, 22]
  coeff := ![
    scores 140 (-140) 24 (-24) (-32) 32 12 (-12) (-28) 28 16 (-16) 0 0 28 (-28),
    scores 56 188 (-68) (-48) (-28) 32 56 4 (-112) 20 (-28) (-8) (-108) (-48) 72 20,
    scores (-138) (-46) 14 34 (-14) (-34) 138 46 46 (-46) (-26) (-46) 26 46 (-46) 46,
    scores 12 0 (-12) 0 84 (-16) (-84) 16 84 (-16) (-84) 16 12 0 (-12) 0,
    scores (-14) 18 (-14) 18 (-66) (-34) (-66) (-34) 66 34 66 34 14 (-18) 14 (-18),
    scores (-56) (-20) 56 20 56 20 (-56) (-20) (-56) (-20) 56 20 56 20 (-56) (-20)]

def entry89 : Verified where
  hats := 6
  orientation := 448
  stars := [21841, 10933, 7690, 24582, 392, 96]
  model := model89
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `30-992-11309-21843-31360-1`. -/
private def model90 : Model 5 where
  edge := ![(0,1), (3,2), (3,1), (3,2), (0,1), (1,4), (0,4), (1,2), (0,2), (1,4), (0,4), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 2, 0, 1, 3, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0]
  weight := ![4, 2, 6, 6, 2, 8, 4, 2, 4, 4, 6, 4, 2, 6, 4]
  coeff := ![
    scores 26 (-26) (-2) 2 2 (-2) 6 (-6) (-6) 6 6 (-6) (-6) 6 6 (-6),
    scores 12 36 (-12) (-12) (-20) (-4) 12 4 (-20) 4 (-4) (-4) (-12) 4 12 4,
    scores (-24) (-8) 0 0 8 8 (-8) 8 8 (-8) (-8) (-8) 0 0 24 8,
    scores 8 0 (-8) 8 8 (-8) (-8) 0 20 4 4 12 (-4) (-12) (-20) (-4),
    scores (-22) (-2) 22 2 2 6 (-2) (-6) (-2) (-6) 2 6 22 2 (-22) (-2)]

def entry90 : Verified where
  hats := 5
  orientation := 448
  stars := [21841, 10933, 24970, 6158, 1632]
  model := model90
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-840-7445-26150-30920-176`. -/
private def model91 : Model 6 where
  edge := ![(0,1), (2,3), (2,3), (4,3), (0,1), (1,3), (0,3), (1,4), (0,4), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 9, 1, 0, 0, 6, 0, 0, 0, 0, 0, 9, 17, 0, 4]
  weight := ![22, 20, 32, 36, 16, 36, 22, 30, 10, 42, 28, 6, 28, 14, 26]
  coeff := ![
    scores 152 (-152) 0 0 (-32) 32 8 (-8) (-32) 32 32 (-32) 0 0 48 (-48),
    scores 90 166 (-94) (-18) 10 22 26 38 (-94) (-18) (-54) 22 (-94) (-82) 34 46,
    scores 12 0 (-12) 0 92 (-24) (-92) 24 92 (-24) (-92) 24 12 0 (-12) 0,
    scores (-180) (-16) 40 (-12) 76 40 64 (-12) (-112) (-60) 108 (-56) 8 84 (-4) 32,
    scores (-4) 16 (-4) 16 (-76) (-56) (-76) (-56) 76 56 76 56 4 (-16) 4 (-16),
    scores (-70) (-14) 70 14 (-70) (-14) 70 14 70 14 (-70) (-14) 70 14 (-70) (-14)]

def entry91 : Verified where
  hats := 6
  orientation := 64
  stars := [21841, 10929, 24582, 6254, 392, 1536]
  model := model91
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-840-6685-25702-32128-0`. -/
private def model92 : Model 6 where
  edge := ![(0,1), (3,2), (3,1), (4,2), (0,2), (1,5), (0,5), (1,4), (0,4), (1,2), (0,2), (1,2), (0,2), (1,3), (0,3)]
  normal := ![0, 3, 2, 3, 0, 1, 0, 0, 1, 3, 0, 3, 4, 0, 1]
  weight := ![8, 10, 12, 12, 10, 18, 14, 12, 8, 14, 8, 8, 14, 10, 10]
  coeff := ![
    scores 72 (-72) 8 (-8) (-24) 24 8 (-8) (-8) 8 0 0 (-8) 8 16 (-16),
    scores 42 82 (-18) (-26) (-30) 10 22 14 (-46) (-6) (-10) (-18) (-46) (-6) 22 14,
    scores (-76) (-12) (-12) 20 12 (-20) 76 12 12 (-12) (-12) (-4) 12 4 (-12) 12,
    scores 2 (-2) (-2) 2 42 (-2) (-42) 2 42 (-2) (-42) 2 2 (-2) (-2) 2,
    scores (-8) 8 (-8) 8 (-32) (-16) (-32) (-16) 32 16 32 16 8 (-8) 8 (-8),
    scores (-32) (-4) 32 4 32 4 (-32) (-4) (-32) (-4) 32 4 32 4 (-32) (-4)]

def entry92 : Verified where
  hats := 6
  orientation := 448
  stars := [21841, 10917, 7706, 24582, 392, 96]
  model := model92
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-968-6685-25702-32128-0`. -/
private def model93 : Model 6 where
  edge := ![(0,1), (3,2), (3,1), (3,2), (0,2), (1,4), (0,4), (1,2), (0,2), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 11, 0, 1, 12, 2, 0, 0, 0, 5, 0, 7, 6, 2, 0]
  weight := ![18, 20, 38, 30, 12, 42, 24, 20, 26, 26, 32, 20, 14, 26, 20]
  coeff := ![
    scores 146 (-146) (-6) 6 6 (-6) 30 (-30) (-38) 38 18 (-18) (-42) 42 30 (-30),
    scores 78 190 (-34) (-74) (-98) 14 62 22 (-106) 6 (-10) (-50) (-98) 14 62 22,
    scores (-154) (-38) (-22) 14 22 10 (-30) 38 30 (-38) (-22) (-10) 22 (-14) 154 38,
    scores 54 6 (-62) 42 62 (-42) (-54) (-6) 122 18 6 54 (-6) (-54) (-122) (-18),
    scores (-66) (-18) 66 18 66 18 (-66) (-18) (-66) (-18) 66 18 66 18 (-66) (-18),
    scores (-58) 6 58 (-6) (-58) 6 58 (-6) 58 (-6) (-58) 6 58 (-6) (-58) 6]

def entry93 : Verified where
  hats := 6
  orientation := 448
  stars := [21841, 10917, 24986, 6158, 96, 1536]
  model := model93
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-840-6485-26150-31880-823`. -/
private def model94 : Model 6 where
  edge := ![(0,1), (2,3), (2,1), (4,3), (0,3), (1,3), (0,3), (1,4), (0,4), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 3, 2, 0, 0, 4, 0, 0, 0, 3, 0, 2, 2, 0, 0]
  weight := ![4, 12, 12, 8, 8, 12, 8, 7, 7, 13, 9, 7, 11, 5, 5]
  coeff := ![
    scores 52 (-52) 8 (-8) (-12) 12 (-4) 4 (-12) 12 0 0 (-12) 12 12 (-12),
    scores 28 60 (-8) (-24) (-20) 12 12 (-4) (-36) (-4) 0 (-16) (-36) (-4) 28 12,
    scores 14 0 (-14) 0 34 0 (-34) 0 34 0 (-34) 0 14 0 (-14) 0,
    scores (-66) (-12) (-2) 20 42 (-12) 26 4 (-30) (-20) 34 12 6 (-4) (-10) 12,
    scores (-6) 8 (-6) 8 (-22) (-8) (-22) (-8) 22 8 22 8 6 (-8) 6 (-8),
    scores (-22) (-4) 22 4 (-22) (-4) 22 4 22 4 (-22) (-4) 22 4 (-22) (-4)]

def entry94 : Verified where
  hats := 6
  orientation := 192
  stars := [21841, 10917, 24582, 6266, 392, 1536]
  model := model94
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-48-413-9830-22600-32640-55`. -/
private def model95 : Model 6 where
  edge := ![(0,1), (3,2), (3,2), (3,2), (0,2), (1,4), (0,4), (1,2), (0,2), (1,5), (0,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 2, 0, 0, 0, 0, 1, 0, 1, 2, 0, 0]
  weight := ![4, 2, 6, 6, 2, 8, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 26 (-26) 2 (-2) (-2) 2 6 (-6) (-6) 6 2 (-2) (-2) 2 6 (-6),
    scores 20 28 (-12) (-4) (-12) (-4) 4 12 (-12) (-4) (-12) (-4) (-12) (-4) 4 12,
    scores (-32) 0 0 (-8) 0 8 0 0 0 0 0 (-8) 0 8 32 0,
    scores 6 2 (-10) 10 10 (-10) (-6) (-2) 22 2 6 10 (-6) (-10) (-22) (-2),
    scores (-12) (-4) 12 4 12 4 (-12) (-4) (-12) (-4) 12 4 12 4 (-12) (-4),
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0]

def entry95 : Verified where
  hats := 6
  orientation := 448
  stars := [21841, 10913, 24990, 6158, 96, 1536]
  model := model95
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

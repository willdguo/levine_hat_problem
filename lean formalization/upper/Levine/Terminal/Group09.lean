import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `1-2-48-136-6630-13056-19464-26197-170`. -/
private def model108 : Model 8 where
  edge := ![(1,0), (2,0), (3,0), (4,2), (4,5), (4,0), (4,6), (0,1), (6,1), (0,7), (0,2), (7,4), (2,4), (1,4), (0,4)]
  normal := ![1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![2, 2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 0, 2]
  coeff := ![
    scores 0 0 0 8 0 8 0 0 (-16) 0 8 0 (-8) 0 0 0,
    scores (-4) 0 (-4) 0 (-4) 0 (-4) 0 8 (-4) 8 (-4) 8 (-4) 8 (-4),
    scores 0 0 0 (-8) 0 8 0 0 0 0 (-8) 0 8 0 0 0,
    scores 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2 2 (-2) (-2) 2,
    scores 4 0 (-4) 0 (-4) 0 4 0 16 (-4) 0 4 (-16) 4 0 (-4),
    scores (-2) 2 (-2) 2 2 (-2) 2 (-2) (-2) 2 (-2) 2 2 (-2) 2 (-2),
    scores 0 0 8 (-8) 8 (-8) 0 0 (-8) 8 0 0 0 0 (-8) 8,
    scores 0 0 4 4 (-4) (-4) 0 0 0 0 (-4) (-4) 4 4 0 0]

def entry108 : Verified where
  hats := 8
  orientation := 981
  stars := [18087, 8577, 5130, 4, 30840, 16, 320, 2560]
  model := model108
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-138-961-7444-26150-30840-129`. -/
private def model109 : Model 6 where
  edge := ![(0,1), (2,3), (1,2), (0,3), (1,4), (0,2), (2,3), (2,3), (0,2), (1,5), (0,5), (0,2), (2,5), (0,3), (1,3)]
  normal := ![0, 1, 0, 2, 0, 2, 1, 1, 0, 0, 0, 2, 1, 0, 0]
  weight := ![2, 4, 4, 8, 6, 6, 6, 4, 4, 8, 6, 6, 6, 4, 6]
  coeff := ![
    scores 36 12 4 4 (-12) (-36) (-4) (-4) (-4) 12 4 (-4) (-12) 4 4 (-4),
    scores 22 (-6) (-14) (-2) (-2) 18 (-14) (-2) (-6) (-10) 14 2 (-6) (-10) (-10) 26,
    scores 0 (-8) 0 0 0 40 0 0 0 0 0 8 0 0 0 (-40),
    scores (-32) (-8) 8 (-16) 16 (-8) (-8) 16 (-4) (-4) (-4) (-4) 4 4 20 20,
    scores (-6) 6 (-6) 6 6 (-6) 6 (-6) (-6) 6 (-6) 6 6 (-6) 6 (-6),
    scores (-20) 4 8 8 (-8) (-8) 20 (-4) 20 (-4) (-8) (-8) 8 8 (-20) 4]

def entry109 : Verified where
  hats := 6
  orientation := 0
  stars := [11561, 16917, 6630, 24778, 16, 5632]
  model := model109
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-777-6484-26214-31880-776`. -/
private def model110 : Model 6 where
  edge := ![(2,3), (0,4), (5,0), (1,4), (5,2), (1,0), (0,1), (0,3), (3,0), (2,1), (1,3), (2,0), (0,3), (1,3), (3,4)]
  normal := ![1, 0, 1, 3, 0, 1, 0, 0, 7, 0, 1, 1, 6, 1, 0]
  weight := ![16, 4, 16, 12, 16, 12, 12, 16, 4, 16, 4, 12, 12, 12, 12]
  coeff := ![
    scores 0 (-8) 24 0 0 88 24 0 (-24) 0 0 8 (-24) 0 0 (-88),
    scores 12 28 12 (-4) (-36) (-68) 12 44 12 44 12 (-20) 12 (-4) (-36) (-20),
    scores 28 28 (-4) (-4) 36 (-28) 4 (-60) (-28) (-28) 4 4 28 (-36) 60 (-4),
    scores (-44) (-12) (-36) 28 (-20) 12 (-12) (-44) 12 44 4 4 (-12) 20 (-20) 76,
    scores (-28) (-4) 4 (-20) 20 (-4) 4 28 (-4) (-28) (-20) 4 (-4) 20 28 4,
    scores 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32]

def entry110 : Verified where
  hats := 6
  orientation := 183
  stars := [6630, 9832, 2577, 30081, 16394, 20]
  model := model110
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-3-176-776-6484-26214-31880-777`. -/
private def model111 : Model 7 where
  edge := ![(2,3), (0,4), (5,0), (1,4), (5,6), (1,0), (0,1), (0,3), (3,0), (2,1), (1,3), (2,0), (0,3), (1,3), (3,4)]
  normal := ![2, 0, 5, 2, 0, 0, 0, 0, 4, 0, 0, 0, 5, 3, 0]
  weight := ![16, 8, 14, 10, 16, 12, 8, 12, 10, 14, 2, 6, 14, 14, 12]
  coeff := ![
    scores 0 4 20 0 (-8) 84 (-4) 0 (-20) 0 0 (-4) 4 0 8 (-84),
    scores 16 28 4 (-8) (-40) (-60) 20 40 12 32 8 (-12) 12 0 (-32) (-20),
    scores 36 4 8 (-24) 24 (-8) (-4) (-36) (-4) (-36) 24 (-8) 8 (-24) 36 4,
    scores (-36) (-16) (-28) 32 (-4) 8 (-4) (-48) 4 48 (-4) 0 (-28) 24 (-28) 80,
    scores (-30) (-6) 10 (-14) 14 (-10) 6 30 (-6) (-30) (-14) 10 (-10) 14 30 6,
    scores 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30,
    scores (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16)]

def entry111 : Verified where
  hats := 7
  orientation := 151
  stars := [6630, 9832, 2561, 30081, 16394, 20, 16]
  model := model111
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-994-11309-21841-31232-129`. -/
private def model112 : Model 5 where
  edge := ![(0,2), (4,3), (0,1), (1,3), (2,3), (1,4), (0,4), (0,3), (4,3), (0,1), (1,2), (0,4), (1,2), (0,3), (2,3)]
  normal := ![1, 0, 6, 0, 0, 0, 0, 4, 0, 1, 3, 2, 0, 0, 0]
  weight := ![10, 10, 2, 2, 12, 12, 4, 10, 14, 12, 10, 8, 12, 10, 8]
  coeff := ![
    scores 56 24 0 (-8) 12 (-4) 12 (-12) (-24) (-56) 8 0 4 (-12) 12 (-12),
    scores 22 (-18) 6 (-2) (-30) (-22) 2 42 2 50 (-22) (-22) (-2) (-2) 22 (-26),
    scores (-12) 12 (-8) 8 (-28) 28 8 (-8) 16 (-16) 12 (-12) (-16) 16 (-52) 52,
    scores (-66) 2 (-10) 26 (-2) (-14) (-18) 2 18 (-2) 2 14 10 (-26) 66 (-2),
    scores 0 (-20) 12 (-24) 48 12 (-4) (-24) (-12) 24 0 20 4 24 (-48) (-12)]

def entry112 : Verified where
  hats := 5
  orientation := 260
  stars := [10949, 5676, 21521, 24986, 2402]
  model := model112
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-680-4422-10965-19474-29992-696`. -/
private def model113 : Model 6 where
  edge := ![(0,2), (3,4), (0,1), (5,4), (0,2), (5,4), (0,3), (0,5), (3,4), (0,5), (2,5), (0,3), (2,4), (0,4), (2,4)]
  normal := ![3, 0, 0, 0, 12, 7, 0, 0, 0, 1, 6, 4, 1, 0, 0]
  weight := ![22, 14, 24, 24, 20, 24, 8, 12, 20, 12, 32, 26, 12, 12, 10]
  coeff := ![
    scores 136 (-12) 24 4 4 (-32) (-28) 0 12 (-136) (-4) (-24) 32 (-4) 0 28,
    scores (-24) 24 24 (-24) (-24) 24 24 (-24) (-24) 24 24 (-24) (-24) 24 24 (-24),
    scores 12 (-12) (-72) 72 8 (-8) (-36) 36 (-96) 96 (-12) 12 (-12) 12 32 (-32),
    scores 0 (-24) (-12) (-68) 68 12 24 0 12 68 0 24 (-24) 0 (-68) (-12),
    scores (-116) (-32) 4 48 48 44 (-16) 20 (-8) (-92) 24 (-20) 20 24 44 8,
    scores (-8) 56 32 (-32) (-104) (-40) 32 (-32) 104 40 (-32) 32 8 (-56) (-32) 32]

def entry113 : Verified where
  hats := 6
  orientation := 80
  stars := [10965, 4, 21521, 2370, 28970, 1704]
  model := model113
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-172-4626-10858-21845-28032-2969`. -/
private def model114 : Model 6 where
  edge := ![(2,0), (3,4), (0,1), (4,5), (2,0), (2,4), (0,3), (2,0), (4,3), (0,5), (2,5), (3,0), (4,5), (0,4), (2,4)]
  normal := ![7, 0, 0, 0, 0, 10, 0, 0, 0, 2, 0, 7, 2, 0, 8]
  weight := ![17, 20, 21, 27, 24, 11, 24, 19, 16, 19, 32, 12, 29, 8, 9]
  coeff := ![
    scores 0 (-8) (-144) 28 8 0 (-8) (-28) 8 0 (-28) 144 0 (-8) 28 8,
    scores (-21) 21 21 (-21) (-21) 21 21 (-21) (-21) 21 21 (-21) (-21) 21 21 (-21),
    scores 112 (-52) 8 8 24 (-8) 0 60 (-8) (-8) 52 (-112) (-60) 0 8 (-24),
    scores (-8) 72 0 (-16) 16 0 (-72) 8 0 16 8 (-72) 72 (-8) (-16) 0,
    scores 24 (-48) 120 12 (-32) (-24) (-48) (-4) (-32) 40 (-4) 104 (-40) (-48) 12 (-32),
    scores (-107) 15 (-5) (-11) 5 11 107 (-15) 53 (-69) (-49) (-43) 49 43 (-53) 69]

def entry114 : Verified where
  hats := 6
  orientation := 557
  stars := [10965, 4, 17585, 2370, 28970, 5640]
  model := model114
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-172-1815-15744-16962-30840-5`. -/
private def model115 : Model 6 where
  edge := ![(1,2), (1,3), (1,0), (5,4), (5,4), (5,4), (3,4), (1,5), (1,3), (1,5), (2,5), (3,4), (2,4), (1,4), (2,4)]
  normal := ![58, 0, 0, 0, 58, 36, 0, 0, 0, 7, 43, 9, 7, 7, 0]
  weight := ![166, 93, 173, 117, 153, 124, 74, 73, 139, 52, 204, 144, 108, 65, 115]
  coeff := ![
    scores (-173) 173 173 (-173) (-173) 173 173 (-173) (-173) 173 173 (-173) (-173) 173 173 (-173),
    scores 761 (-195) (-5) (-269) 631 (-325) 125 (-139) 103 (-297) (-195) 97 233 (-167) (-325) (-33),
    scores 261 (-261) (-377) 377 (-185) 185 (-363) 363 (-593) 593 45 (-45) (-147) 147 31 (-31),
    scores (-14) 116 24 450 (-450) (-24) (-116) 14 (-24) (-450) 14 (-116) 116 (-14) 450 24,
    scores (-900) 0 (-144) 0 900 0 144 0 (-36) (-28) 0 172 36 28 0 (-172),
    scores 65 167 329 (-385) (-723) (-9) 37 (-65) 723 9 (-37) 65 (-65) (-167) (-329) 385]

def entry115 : Verified where
  hats := 6
  orientation := 240
  stars := [4, 9095, 21505, 2370, 30840, 1720]
  model := model115
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-191-3084-8802-20816-32640-1`. -/
private def model116 : Model 6 where
  edge := ![(2,1), (1,3), (1,0), (4,5), (4,5), (2,4), (3,4), (2,1), (3,1), (1,5), (2,5), (4,3), (4,5), (1,4), (2,4)]
  normal := ![3, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 3, 0, 0, 4]
  weight := ![8, 6, 4, 8, 8, 4, 10, 8, 6, 4, 12, 2, 8, 4, 4]
  coeff := ![
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-4) 16 (-40) (-4) (-12) 8 (-32) 4 8 4 4 16 16 12 (-4) 8,
    scores 36 (-12) (-4) 12 20 (-12) 12 12 (-12) 4 12 (-36) (-12) (-12) 12 (-20),
    scores 8 (-24) 0 8 (-8) 0 24 (-8) 0 (-8) (-8) 24 (-24) 8 8 0,
    scores 4 0 48 (-12) (-4) 0 (-48) 12 0 12 12 0 0 (-12) (-12) 0,
    scores (-40) 16 (-8) 0 8 0 40 (-16) 8 (-16) (-24) 0 24 0 (-8) 16]

def entry116 : Verified where
  hats := 6
  orientation := 653
  stars := [4, 9095, 17569, 2370, 30840, 5656]
  model := model116
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-819-12160-21573-30824-914`. -/
private def model117 : Model 5 where
  edge := ![(3,2), (0,4), (3,4), (1,4), (3,1), (1,0), (0,2), (0,1), (2,0), (3,1), (1,2), (3,0), (0,2), (3,4), (2,4)]
  normal := ![0, 0, 2, 1, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0]
  weight := ![2, 2, 0, 1, 3, 3, 1, 4, 6, 6, 4, 5, 7, 7, 5]
  coeff := ![
    scores 0 (-4) 0 0 0 28 (-8) 16 0 0 0 4 8 (-16) 0 (-28),
    scores (-5) (-7) (-7) 7 (-7) (-21) 3 5 7 21 (-3) (-5) 5 7 7 (-7),
    scores (-3) 3 (-3) 3 3 (-3) 19 (-19) (-3) 3 1 (-1) (-5) 5 (-25) 25,
    scores 23 13 (-3) (-13) (-7) (-5) (-5) (-3) (-13) (-23) 13 3 5 7 3 5,
    scores (-15) (-5) 13 3 11 1 (-9) 1 9 (-1) (-11) (-1) (-13) (-3) 15 5]

def entry117 : Verified where
  hats := 5
  orientation := 567
  stars := [6626, 1720, 21825, 10773, 24590]
  model := model117
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-1638-2889-28977-31872-256`. -/
private def model118 : Model 5 where
  edge := ![(2,3), (0,4), (0,4), (1,4), (3,4), (0,1), (2,3), (0,1), (2,3), (1,3), (1,2), (0,3), (0,2), (3,4), (2,4)]
  normal := ![0, 0, 9, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 2, 15]
  weight := ![40, 26, 18, 33, 11, 25, 15, 17, 27, 9, 31, 16, 24, 42, 2]
  coeff := ![
    scores 126 42 (-12) (-24) (-4) 8 (-42) 42 12 24 (-126) (-42) 42 (-42) 4 (-8),
    scores 31 (-31) 1 63 15 (-47) (-115) (-53) (-15) 47 115 53 (-31) 31 (-1) (-63),
    scores 29 (-29) 57 (-57) 43 (-43) 139 (-139) 81 (-81) (-7) 7 7 (-7) (-29) 29,
    scores (-54) 88 (-90) (-8) (-98) 28 (-26) 160 (-34) 0 62 36 26 44 (-106) (-28),
    scores (-132) (-70) 44 26 44 54 44 (-10) (-44) 10 (-44) (-54) (-44) (-26) 132 70]

def entry118 : Verified where
  hats := 5
  orientation := 0
  stars := [6310, 1704, 21825, 11089, 24606]
  model := model118
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-803-16256-21573-26744-897`. -/
private def model119 : Model 5 where
  edge := ![(3,2), (0,4), (3,4), (1,4), (2,3), (1,0), (1,2), (0,4), (2,4), (1,3), (1,2), (3,0), (0,2), (3,4), (2,4)]
  normal := ![0, 0, 0, 0, 0, 0, 3, 3, 1, 1, 0, 1, 0, 0, 0]
  weight := ![4, 4, 2, 4, 2, 2, 6, 6, 8, 8, 4, 8, 4, 4, 6]
  coeff := ![
    scores 4 (-4) 0 (-8) 16 24 4 12 0 8 (-4) 4 (-4) (-12) (-16) (-24),
    scores 24 4 (-16) 4 0 4 (-8) (-12) 0 (-4) 8 12 (-24) (-4) 16 (-4),
    scores (-2) 2 6 (-6) 2 (-2) 10 (-10) (-14) 14 2 (-2) (-2) 2 (-34) 34,
    scores 8 0 12 12 (-12) (-28) 8 0 0 (-8) (-12) (-12) 28 12 0 (-8),
    scores (-34) (-2) (-2) (-2) (-6) 2 (-14) 10 14 (-10) 6 (-2) 2 2 34 2]

def entry119 : Verified where
  hats := 5
  orientation := 529
  stars := [6306, 1640, 21841, 10773, 24974]
  model := model119
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

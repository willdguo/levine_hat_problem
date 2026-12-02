import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- through-four, original catalogue key `3-176-2376-4637-26214-32128-512`. -/
private def model96 : Model 6 where
  edge := ![(0,1), (3,2), (3,0), (4,2), (2,0), (4,3), (0,5), (0,4), (5,3), (2,0), (1,2), (2,0), (1,2), (0,3), (1,3)]
  normal := ![3, 0, 0, 6, 1, 0, 0, 3, 0, 2, 0, 3, 0, 0, 0]
  weight := ![4, 2, 6, 10, 12, 12, 14, 8, 12, 6, 10, 12, 14, 10, 12]
  coeff := ![
    scores 0 0 (-24) 8 0 8 72 0 0 0 (-8) 24 (-8) 0 0 (-72),
    scores 32 (-32) (-12) 12 (-20) 20 (-16) 16 (-40) 40 4 (-4) 12 (-12) 8 (-8),
    scores (-6) 18 6 (-10) (-6) 10 6 (-18) 6 (-66) 2 (-30) (-2) 30 (-6) 66,
    scores (-38) (-2) 14 26 30 18 (-54) 6 30 (-30) (-6) 6 10 (-2) 14 (-22),
    scores 14 14 (-10) (-10) (-30) (-30) (-6) (-6) 30 30 6 6 (-14) (-14) 10 10,
    scores (-2) 2 26 (-26) 26 (-26) (-2) 2 (-26) 26 2 (-2) 2 (-2) (-26) 26]

def entry96 : Verified where
  hats := 6
  orientation := 503
  stars := [10965, 21505, 7706, 24870, 168, 320]
  model := model96
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-405-3840-12416-18022-30840-384`. -/
private def model97 : Model 6 where
  edge := ![(0,1), (3,2), (0,2), (4,2), (0,5), (4,3), (0,5), (0,4), (5,3), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0]
  weight := ![2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 0, 0, 2]
  coeff := ![
    scores 12 0 4 0 0 4 0 (-4) 0 (-12) 0 (-4) (-4) 0 4 0,
    scores 2 (-2) (-6) 6 (-2) 2 (-2) 2 (-6) 6 2 (-2) (-2) 2 (-2) 2,
    scores (-10) (-6) 2 (-2) (-2) 2 10 6 2 (-2) (-2) 2 2 (-2) (-2) 2,
    scores (-4) 4 0 0 4 4 (-8) 0 4 (-4) 0 0 4 4 0 (-8),
    scores 2 2 (-2) (-2) (-6) (-6) (-2) (-2) 6 6 2 2 (-2) (-2) 2 2,
    scores (-2) 2 2 (-2) 6 (-6) 2 (-2) (-6) 6 (-2) 2 2 (-2) (-2) 2]

def entry97 : Verified where
  hats := 6
  orientation := 340
  stars := [10965, 21505, 7694, 24866, 168, 336]
  model := model97
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2376-16256-20509-26214-2432`. -/
private def model98 : Model 6 where
  edge := ![(0,1), (3,2), (2,0), (4,2), (3,0), (4,3), (0,5), (0,4), (5,3), (2,0), (1,2), (2,0), (1,2), (0,3), (1,3)]
  normal := ![2, 9, 0, 5, 5, 0, 0, 5, 0, 0, 1, 2, 0, 0, 0]
  weight := ![8, 10, 16, 12, 10, 22, 18, 8, 14, 16, 24, 16, 12, 24, 22]
  coeff := ![
    scores 0 0 (-20) (-12) (-32) 0 116 12 0 0 12 20 0 32 (-12) (-116),
    scores 50 (-50) (-42) 42 (-18) 18 (-22) 22 (-66) 66 26 (-26) 2 (-2) 6 (-6),
    scores (-10) 30 (-6) 2 6 (-2) 10 (-30) (-2) (-106) (-30) 26 30 (-26) 2 106,
    scores (-62) (-10) 54 18 54 58 (-102) (-10) 58 (-34) (-10) (-14) (-10) 26 18 (-34),
    scores 26 26 (-18) (-18) (-42) (-42) 2 2 42 42 (-2) (-2) (-26) (-26) 18 18,
    scores (-4) 4 32 (-32) 32 (-32) (-4) 4 (-32) 32 4 (-4) 4 (-4) (-32) 32]

def entry98 : Verified where
  hats := 6
  orientation := 503
  stars := [10965, 21505, 7694, 24882, 168, 320]
  model := model98
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-872-11299-20821-32384-288`. -/
private def model99 : Model 5 where
  edge := ![(0,1), (3,2), (3,1), (4,2), (0,2), (4,3), (0,1), (0,4), (1,3), (0,4), (1,4), (0,2), (1,2), (0,3), (1,3)]
  normal := ![0, 1, 1, 0, 2, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![4, 4, 4, 4, 2, 6, 4, 2, 6, 4, 4, 4, 2, 4, 2]
  coeff := ![
    scores 24 4 0 (-4) (-4) 0 4 (-8) (-4) (-24) 4 0 0 4 8 (-4),
    scores 2 (-2) 6 (-6) 2 (-2) (-2) 2 (-26) 26 2 (-2) (-10) 10 (-6) 6,
    scores (-16) (-8) (-8) 0 8 0 16 8 (-4) (-4) 4 4 (-4) (-4) 4 4,
    scores (-10) (-2) (-2) 14 14 14 (-26) (-2) 14 (-10) (-2) (-2) 14 (-2) (-2) (-10),
    scores 0 8 4 (-4) (-20) (-12) 8 0 20 12 (-8) 0 0 (-8) (-4) 4]

def entry99 : Verified where
  hats := 5
  orientation := 464
  stars := [10961, 21829, 6170, 24870, 1704]
  model := model99
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-1896-11299-20821-31360-679`. -/
private def model100 : Model 5 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (0,2), (4,3), (0,1), (0,4), (1,3), (0,4), (1,4), (0,2), (1,2), (0,3), (1,3)]
  normal := ![0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0]
  weight := ![2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 0, 0, 2]
  coeff := ![
    scores 12 0 4 0 0 4 0 (-4) 0 (-12) 0 (-4) (-4) 0 4 0,
    scores 2 (-2) (-2) 2 2 (-2) (-2) 2 (-10) 10 2 (-2) (-2) 2 (-6) 6,
    scores (-8) (-4) (-4) 0 4 0 8 4 (-4) 0 0 4 0 (-4) 4 0,
    scores (-4) 4 0 0 4 4 (-8) 0 4 (-4) 0 0 4 4 0 (-8),
    scores (-2) 2 2 (-2) (-10) (-6) 2 (-2) 10 6 (-2) 2 2 (-2) (-2) 2]

def entry100 : Verified where
  hats := 5
  orientation := 464
  stars := [10961, 21825, 6174, 24870, 1704]
  model := model100
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2888-4637-25702-32128-537`. -/
private def model101 : Model 6 where
  edge := ![(0,1), (3,2), (3,1), (4,2), (0,2), (4,3), (0,5), (0,4), (5,3), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![1, 2, 0, 0, 0, 0, 3, 0, 0, 3, 2, 3, 0, 0, 0]
  weight := ![6, 10, 6, 6, 6, 10, 12, 8, 10, 8, 8, 8, 4, 2, 8]
  coeff := ![
    scores 50 2 6 6 (-6) 18 6 (-18) (-2) (-50) (-6) (-6) (-18) 6 18 (-6),
    scores 8 (-8) (-12) 12 (-16) 16 (-4) 4 (-32) 32 12 (-12) (-8) 8 4 (-4),
    scores (-50) (-14) 2 6 (-2) (-6) 50 14 6 (-6) (-6) 14 6 (-14) (-6) 6,
    scores (-14) 10 (-6) 10 26 18 (-46) 2 26 (-22) (-6) 2 26 10 (-6) (-30),
    scores 8 8 (-12) (-12) (-24) (-24) (-4) (-4) 24 24 4 4 (-8) (-8) 12 12,
    scores (-2) 2 22 (-22) 22 (-22) (-2) 2 (-22) 22 2 (-2) 2 (-2) (-22) 22]

def entry101 : Verified where
  hats := 6
  orientation := 468
  stars := [10961, 21509, 7706, 24870, 168, 320]
  model := model101
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2888-4637-25702-32128-0`. -/
private def model102 : Model 6 where
  edge := ![(0,1), (3,2), (3,1), (4,2), (2,0), (4,3), (0,5), (0,4), (5,3), (2,0), (1,2), (2,0), (1,2), (0,3), (1,3)]
  normal := ![7, 9, 0, 19, 21, 0, 0, 11, 0, 15, 0, 16, 0, 0, 0]
  weight := ![28, 24, 52, 56, 42, 80, 66, 42, 70, 36, 64, 66, 52, 60, 46]
  coeff := ![
    scores 52 (-52) (-128) 32 16 8 340 68 52 (-52) (-32) 128 (-8) (-16) (-68) (-340),
    scores 82 (-82) (-34) 34 (-114) 114 (-46) 46 (-242) 242 82 (-82) (-46) 46 94 (-94),
    scores (-52) 96 52 (-56) (-52) 56 52 (-96) (-24) (-340) (-32) (-92) 32 92 24 340,
    scores (-180) (-52) 40 192 192 136 (-332) 4 172 (-164) (-32) 24 120 (-32) 20 (-108),
    scores 94 94 (-66) (-66) (-178) (-178) (-18) (-18) 178 178 18 18 (-94) (-94) 66 66,
    scores 4 (-4) 136 (-136) 136 (-136) 4 (-4) (-136) 136 (-4) 4 (-4) 4 (-136) 136]

def entry102 : Verified where
  hats := 6
  orientation := 503
  stars := [10961, 21509, 7706, 24870, 168, 320]
  model := model102
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-874-11297-20821-32384-288`. -/
private def model103 : Model 5 where
  edge := ![(0,1), (3,2), (2,1), (4,2), (3,0), (4,3), (0,4), (0,4), (4,3), (2,0), (1,2), (2,0), (1,2), (0,3), (1,3)]
  normal := ![0, 4, 0, 1, 2, 0, 0, 3, 0, 0, 0, 3, 2, 0, 0]
  weight := ![4, 4, 8, 8, 4, 12, 8, 8, 8, 12, 12, 6, 6, 10, 10]
  coeff := ![
    scores 8 (-8) (-4) 12 (-8) (-8) 52 20 8 (-8) (-12) 4 8 8 (-20) (-52),
    scores 16 (-16) (-12) 12 (-16) 16 (-4) 4 (-40) 40 20 (-20) (-8) 8 12 (-12),
    scores (-4) 16 (-12) (-8) 12 8 4 (-16) (-4) (-56) (-12) 16 12 (-16) 4 56,
    scores (-32) (-4) 24 12 24 28 (-48) (-4) 24 (-20) 0 (-4) 0 12 8 (-20),
    scores 12 12 4 (-28) (-12) (-44) (-4) (-4) 12 44 4 4 (-12) (-12) (-4) 28]

def entry103 : Verified where
  hats := 5
  orientation := 503
  stars := [10961, 21509, 7694, 24882, 488]
  model := model103
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `3-176-2376-4637-25702-32640-25`. -/
private def model104 : Model 6 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (0,2), (4,3), (0,5), (0,4), (5,3), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0]
  weight := ![2, 2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 0, 2]
  coeff := ![
    scores 14 (-2) 2 2 (-2) 6 2 (-6) 2 (-14) (-2) (-2) (-6) 2 6 (-2),
    scores 4 (-4) (-4) 4 (-4) 4 (-4) 4 (-8) 8 0 0 0 0 0 0,
    scores (-16) 0 0 0 0 0 16 0 0 0 0 0 0 0 0 0,
    scores (-4) 4 (-4) 4 4 4 (-12) 4 8 (-8) 0 0 8 0 0 (-8),
    scores 2 2 (-2) (-2) (-6) (-6) (-2) (-2) 6 6 2 2 (-2) (-2) 2 2,
    scores 0 0 8 (-8) 8 (-8) 0 0 (-8) 8 0 0 0 0 (-8) 8]

def entry104 : Verified where
  hats := 6
  orientation := 468
  stars := [10961, 21505, 7710, 24870, 168, 320]
  model := model104
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `11-486-2816-7701-25728-28792-2949`. -/
private def model105 : Model 6 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (3,5), (4,3), (0,5), (0,4), (5,3), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![2, 0, 2, 0, 0, 0, 1, 0, 0, 2, 5, 3, 0, 0, 0]
  weight := ![10, 10, 4, 4, 12, 12, 8, 10, 10, 6, 10, 8, 6, 2, 8]
  coeff := ![
    scores 44 8 12 8 8 4 16 (-20) (-8) (-44) (-8) (-12) (-4) (-8) 20 (-16),
    scores 14 (-14) (-22) 22 (-14) 14 (-18) 18 (-34) 34 2 (-2) (-6) 6 (-2) 2,
    scores (-48) (-8) 12 (-4) (-12) 4 48 8 12 (-12) 8 8 (-8) (-8) (-12) 12,
    scores (-6) (-2) 10 (-2) 14 34 (-58) 10 34 (-34) 10 (-10) 14 26 (-18) (-22),
    scores 6 6 (-18) (-18) (-26) (-26) (-2) (-2) 26 26 2 2 (-6) (-6) 18 18,
    scores (-10) 10 6 (-6) 30 (-30) 14 (-14) (-30) 30 (-14) 14 10 (-10) (-6) 6]

def entry105 : Verified where
  hats := 6
  orientation := 468
  stars := [10945, 21505, 7694, 24886, 168, 336]
  model := model105
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `158-1638-10529-21849-31360-1`. -/
private def model106 : Model 5 where
  edge := ![(1,0), (3,2), (3,0), (4,2), (1,0), (3,4), (3,4), (0,4), (0,4), (0,2), (1,2), (0,2), (1,2), (0,3), (1,3)]
  normal := ![2, 0, 5, 0, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![10, 6, 6, 4, 8, 8, 2, 0, 10, 6, 6, 4, 8, 8, 2]
  coeff := ![
    scores 4 32 (-12) (-8) (-4) (-8) 12 (-16) (-52) 16 (-12) 32 (-12) 24 (-4) 8,
    scores 34 (-34) 18 (-18) (-2) 2 (-10) 10 2 (-2) 18 (-18) 6 (-6) 14 (-14),
    scores (-34) (-6) 2 6 (-2) (-6) 34 6 14 (-14) 2 (-2) (-2) 2 (-14) 14,
    scores 12 0 (-12) 0 12 0 (-12) 0 32 12 (-32) (-12) (-8) (-12) 8 12,
    scores (-16) 8 4 20 (-4) 12 (-24) 0 4 (-12) 24 0 16 (-8) (-4) (-20)]

def entry106 : Verified where
  hats := 5
  orientation := 992
  stars := [11157, 21521, 7690, 24678, 488]
  model := model106
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

/-- through-four, original catalogue key `1-2-48-136-6613-13056-19464-26214-153`. -/
private def model107 : Model 8 where
  edge := ![(1,0), (2,0), (4,3), (4,2), (5,0), (4,0), (4,6), (0,1), (6,1), (7,4), (0,2), (0,7), (2,4), (1,4), (0,4)]
  normal := ![1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![4, 4, 4, 4, 4, 4, 4, 4, 8, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 0 0 0 32 0 0 0 0 (-32) 0 0 0 0 0 0 0,
    scores (-4) 4 (-12) (-4) (-12) (-4) (-4) 4 12 (-12) 20 (-4) 20 (-4) 12 (-12),
    scores 0 0 0 (-16) 0 16 0 0 0 0 (-16) 0 16 0 0 0,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores 0 0 0 16 0 (-16) 0 0 32 0 (-16) 0 (-16) 0 0 0,
    scores 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4,
    scores 4 (-4) 12 (-12) 12 (-12) 4 (-4) (-12) 12 (-4) 4 (-4) 4 (-12) 12,
    scores 0 0 (-8) (-8) 8 8 0 0 0 0 8 8 (-8) (-8) 0 0]

def entry107 : Verified where
  hats := 8
  orientation := 1014
  stars := [19635, 8577, 5130, 4, 29292, 16, 320, 2560]
  model := model107
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  cutoff := by unfold Model.withinCutoff; decide +kernel

end Levine.Terminal.Data

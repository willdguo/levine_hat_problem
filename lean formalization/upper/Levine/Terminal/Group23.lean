import Levine.Terminal.Model

namespace Levine.Terminal.Data

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768

/-- rank-five, original catalogue key `1-10-148-2624-5248-11565-16640-29298-2954`. -/
private def model276 : Model 8 where
  edge := ![(0,1), (3,2), (3,2), (3,4), (3,5), (2,4), (2,6), (3,7), (3,5), (2,7), (2,5), (1,3), (0,3), (1,2), (0,2)]
  normal := ![7, 0, 0, 1, 7, 0, 12, 0, 10, 0, 10, 4, 2, 0, 0]
  weight := ![48, 22, 26, 26, 32, 24, 34, 26, 30, 28, 28, 40, 10, 18, 32]
  coeff := ![
    scores 90 (-90) 26 (-26) 6 (-6) 70 (-70) 6 (-6) 70 (-70) 90 (-90) 26 (-26),
    scores 10 106 (-26) 70 (-106) (-10) (-70) 26 (-106) (-10) (-70) 26 10 106 (-26) 70,
    scores 16 8 (-16) (-8) 0 0 0 0 4 (-20) (-4) 20 (-212) 28 212 (-28),
    scores 112 (-44) 16 (-36) 96 28 0 36 100 24 4 32 (-116) (-24) (-212) (-16),
    scores (-50) (-50) (-2) (-2) 50 50 2 2 (-50) (-50) (-2) (-2) 50 50 2 2,
    scores (-90) 90 (-34) 34 (-26) 26 30 (-30) 26 (-26) (-30) 30 90 (-90) 34 (-34),
    scores (-34) 34 34 (-34) 34 (-34) (-34) 34 (-34) 34 34 (-34) 34 (-34) (-34) 34,
    scores (-54) (-54) 2 2 (-54) (-54) 2 2 54 54 (-2) (-2) 54 54 (-2) (-2)]

def entry276 : Verified where
  hats := 8
  orientation := 384
  stars := [20481, 10241, 26214, 6558, 40, 1296, 64, 640]
  model := model276
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-200-7453-13056-18560-26214-25`. -/
private def model277 : Model 8 where
  edge := ![(0,1), (3,2), (3,2), (2,4), (2,5), (3,4), (3,6), (3,4), (3,7), (2,4), (2,7), (1,2), (0,2), (1,3), (0,3)]
  normal := ![2, 0, 2, 0, 1, 0, 0, 0, 3, 0, 0, 1, 0, 0, 2]
  weight := ![10, 4, 6, 4, 8, 4, 8, 6, 6, 6, 6, 4, 6, 8, 2]
  coeff := ![
    scores 18 (-18) 14 (-14) 2 (-2) 6 (-6) 2 (-2) 6 (-6) 18 (-18) 14 (-14),
    scores 2 22 (-14) 6 (-22) (-2) (-6) 14 (-22) (-2) (-6) 14 2 22 (-14) 6,
    scores 4 0 0 (-4) 0 4 (-4) 0 0 (-4) 44 (-8) (-44) 8 0 4,
    scores 24 (-12) 0 12 20 8 4 (-8) 20 0 (-44) 0 (-24) (-4) 0 4,
    scores (-20) (-20) 0 0 (-4) (-4) 0 0 4 4 0 0 20 20 0 0,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8,
    scores (-12) 12 0 0 (-12) 12 0 0 12 (-12) 0 0 12 (-12) 0 0]

def entry277 : Verified where
  hats := 8
  orientation := 384
  stars := [20481, 10241, 7710, 25062, 680, 16, 64, 1280]
  model := model277
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-48-200-7470-13056-18560-26197-42`. -/
private def model278 : Model 8 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (3,5), (4,3), (2,6), (4,3), (2,7), (4,2), (3,7), (1,2), (0,2), (1,3), (0,3)]
  normal := ![3, 0, 2, 2, 1, 0, 0, 0, 3, 0, 0, 2, 1, 0, 2]
  weight := ![12, 4, 8, 8, 12, 8, 12, 8, 8, 8, 8, 6, 10, 10, 6]
  coeff := ![
    scores 28 (-28) 16 (-16) (-4) 4 8 (-8) (-4) 4 8 (-8) 28 (-28) 16 (-16),
    scores 4 28 (-16) 8 (-28) (-4) (-8) 16 (-28) (-4) (-8) 16 4 28 (-16) 8,
    scores (-24) (-28) (-8) 4 0 4 64 (-12) 8 (-4) (-8) (-4) (-32) 44 0 (-4),
    scores 0 (-44) 8 4 24 4 (-64) 4 32 (-4) 8 (-4) (-8) 28 0 12,
    scores 32 32 0 0 0 0 0 0 0 0 0 0 (-32) (-32) 0 0,
    scores (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12),
    scores (-12) 12 12 (-12) 12 (-12) (-12) 12 (-12) 12 12 (-12) 12 (-12) (-12) 12,
    scores (-16) 16 0 0 (-16) 16 0 0 16 (-16) 0 0 16 (-16) 0 0]

def entry278 : Verified where
  hats := 8
  orientation := 474
  stars := [20481, 10241, 6990, 25782, 680, 16, 64, 1280]
  model := model278
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-328-10982-12544-19456-22045-413`. -/
private def model279 : Model 7 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (3,5), (4,3), (2,6), (6,3), (2,5), (6,2), (3,5), (1,2), (0,2), (1,3), (0,3)]
  normal := ![3, 0, 2, 3, 2, 0, 0, 0, 3, 0, 0, 3, 2, 0, 2]
  weight := ![14, 4, 10, 12, 14, 12, 14, 10, 10, 10, 10, 8, 12, 12, 8]
  coeff := ![
    scores 34 (-34) 18 (-18) (-6) 6 10 (-10) (-6) 6 10 (-10) 34 (-34) 18 (-18),
    scores 6 34 (-18) 10 (-34) (-6) (-10) 18 (-34) (-6) (-10) 18 6 34 (-18) 10,
    scores (-32) (-36) (-12) 0 4 8 80 (-12) 8 (-4) (-12) (-8) (-36) 56 0 (-4),
    scores (-4) (-56) 12 8 32 4 (-80) 4 36 (-8) 12 0 (-8) 36 0 12,
    scores 24 24 0 0 (-24) (-24) 0 0 24 24 0 0 (-24) (-24) 0 0,
    scores (-34) 34 (-14) 14 (-6) 6 14 (-14) 6 (-6) (-14) 14 34 (-34) 14 (-14),
    scores 6 34 14 (-14) 34 6 (-14) 14 (-34) (-6) 14 (-14) (-6) (-34) (-14) 14]

def entry279 : Verified where
  hats := 7
  orientation := 474
  stars := [20481, 10241, 6990, 25782, 40, 1296, 704]
  model := model279
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `3-176-328-6830-12544-19456-26197-170`. -/
private def model280 : Model 7 where
  edge := ![(0,1), (3,2), (3,2), (4,2), (3,5), (4,3), (2,6), (5,3), (2,6), (5,2), (3,6), (1,2), (0,2), (1,3), (0,3)]
  normal := ![3, 0, 2, 3, 2, 0, 0, 0, 3, 0, 0, 3, 2, 0, 2]
  weight := ![14, 4, 10, 12, 14, 12, 14, 10, 10, 10, 10, 8, 12, 12, 8]
  coeff := ![
    scores 34 (-34) 18 (-18) (-6) 6 10 (-10) (-6) 6 10 (-10) 34 (-34) 18 (-18),
    scores 6 34 (-18) 10 (-34) (-6) (-10) 18 (-34) (-6) (-10) 18 6 34 (-18) 10,
    scores (-32) (-36) (-12) 0 4 8 80 (-12) 8 (-4) (-12) (-8) (-36) 56 0 (-4),
    scores (-4) (-56) 12 8 32 4 (-80) 4 36 (-8) 12 0 (-8) 36 0 12,
    scores 24 24 0 0 (-24) (-24) 0 0 24 24 0 0 (-24) (-24) 0 0,
    scores 6 34 (-14) 14 34 6 14 (-14) (-34) (-6) (-14) 14 (-6) (-34) 14 (-14),
    scores (-34) 34 14 (-14) (-6) 6 (-14) 14 6 (-6) 14 (-14) 34 (-34) (-14) 14]

def entry280 : Verified where
  hats := 7
  orientation := 474
  stars := [20481, 10241, 6990, 25782, 40, 656, 1344]
  model := model280
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-784-11565-13440-18512-21222-281`. -/
private def model281 : Model 8 where
  edge := ![(1,2), (0,1), (0,3), (4,2), (1,5), (0,1), (0,6), (1,2), (1,7), (0,2), (0,7), (1,4), (1,7), (0,4), (0,7)]
  normal := ![1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0]
  weight := ![5, 2, 5, 6, 5, 4, 5, 3, 4, 5, 4, 5, 4, 3, 4]
  coeff := ![
    scores 32 (-4) (-32) 4 0 0 0 0 0 (-4) 0 4 (-4) (-4) 4 4,
    scores 20 (-16) 32 (-4) 0 0 (-4) (-4) (-12) (-16) 0 (-4) 4 4 0 0,
    scores (-19) (-9) (-9) 1 (-7) 3 3 13 (-3) 7 (-13) (-3) 9 19 (-1) 9,
    scores (-5) 5 5 (-5) (-5) 5 5 (-5) (-5) 5 5 (-5) (-5) 5 5 (-5),
    scores (-2) (-2) 4 4 2 2 (-4) (-4) 14 14 8 8 (-14) (-14) (-8) (-8),
    scores (-5) 5 (-5) 5 5 (-5) 5 (-5) (-5) 5 (-5) 5 5 (-5) 5 (-5),
    scores (-5) 5 5 (-5) 5 (-5) (-5) 5 (-5) 5 5 (-5) 5 (-5) (-5) 5,
    scores (-16) 16 0 0 0 0 0 0 16 (-16) 0 0 0 0 0 0]

def entry281 : Verified where
  hats := 8
  orientation := 64
  stars := [26214, 6579, 649, 4, 10248, 16, 64, 21760]
  model := model281
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-64-784-6573-13440-18448-26214-265`. -/
private def model282 : Model 9 where
  edge := ![(1,2), (0,1), (0,3), (5,4), (1,6), (0,1), (0,7), (1,4), (1,8), (0,4), (0,8), (1,5), (1,8), (0,5), (0,8)]
  normal := ![4, 0, 0, 7, 7, 6, 6, 0, 4, 0, 0, 3, 3, 0, 0]
  weight := ![24, 12, 24, 32, 24, 20, 24, 10, 20, 22, 20, 30, 20, 18, 20]
  coeff := ![
    scores 160 (-16) (-160) 16 (-4) (-4) 4 4 0 (-16) 0 16 (-12) (-12) 12 12,
    scores 96 (-80) 160 (-16) (-12) (-12) (-28) (-28) (-64) (-80) 0 (-16) 28 28 12 12,
    scores (-24) 24 (-24) 24 (-24) 24 (-24) 24 (-24) 24 (-24) 24 (-24) 24 (-24) 24,
    scores (-24) 24 24 (-24) (-24) 24 24 (-24) (-24) 24 24 (-24) (-24) 24 24 (-24),
    scores (-64) (-64) (-20) (-20) 0 0 44 44 0 0 (-44) (-44) 64 64 20 20,
    scores (-16) (-16) 20 20 16 16 (-20) (-20) 80 80 44 44 (-80) (-80) (-44) (-44),
    scores (-24) 24 (-24) 24 24 (-24) 24 (-24) (-24) 24 (-24) 24 24 (-24) 24 (-24),
    scores (-24) 24 24 (-24) 24 (-24) (-24) 24 (-24) 24 24 (-24) 24 (-24) (-24) 24,
    scores (-80) 80 0 0 0 0 0 0 80 (-80) 0 0 0 0 0 0]

def entry282 : Verified where
  hats := 9
  orientation := 64
  stars := [26214, 6579, 1, 4, 648, 10248, 16, 64, 21760]
  model := model282
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-784-6573-13440-18512-26214-281`. -/
private def model283 : Model 8 where
  edge := ![(1,2), (0,1), (0,3), (3,4), (1,5), (0,1), (0,6), (1,4), (1,7), (0,4), (0,7), (1,3), (1,7), (0,3), (0,7)]
  normal := ![3, 0, 0, 6, 6, 6, 5, 0, 3, 0, 0, 2, 3, 0, 0]
  weight := ![20, 11, 21, 28, 20, 17, 19, 8, 16, 19, 17, 26, 18, 15, 17]
  coeff := ![
    scores 136 (-12) (-136) 12 0 (-4) 0 4 0 (-12) 0 12 (-8) (-12) 8 12,
    scores 80 (-68) 136 (-12) (-14) (-10) (-26) (-22) (-56) (-68) 0 (-12) 26 22 14 10,
    scores (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20 (-20) 20,
    scores (-34) 8 38 (-4) (-8) 34 4 (-38) 48 90 60 18 (-90) (-48) (-18) (-60),
    scores (-55) (-55) (-17) (-17) 1 1 39 39 (-1) (-1) (-39) (-39) 55 55 17 17,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-19) 19 19 (-19) 19 (-19) (-19) 19 (-19) 19 19 (-19) 19 (-19) (-19) 19,
    scores (-68) 68 0 0 2 (-2) 2 (-2) 68 (-68) 0 0 (-2) 2 (-2) 2]

def entry283 : Verified where
  hats := 8
  orientation := 0
  stars := [26214, 6579, 1, 10252, 648, 16, 64, 21760]
  model := model283
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-784-6630-13440-18448-26221-258`. -/
private def model284 : Model 8 where
  edge := ![(1,2), (0,1), (0,1), (4,3), (1,5), (0,1), (0,6), (1,3), (1,7), (0,3), (0,7), (1,4), (1,7), (0,4), (0,7)]
  normal := ![24, 0, 0, 25, 31, 34, 10, 0, 24, 0, 0, 7, 25, 0, 0]
  weight := ![114, 44, 138, 132, 114, 88, 90, 56, 72, 100, 96, 124, 108, 80, 84]
  coeff := ![
    scores 720 (-96) (-720) 96 36 (-84) (-36) 84 0 (-96) 0 96 (-28) (-100) 28 100,
    scores 318 (-222) 858 (-234) (-198) 150 (-10) (-214) (-402) (-222) 138 (-234) 10 214 198 (-150),
    scores (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114,
    scores (-288) (-288) (-88) (-88) (-24) (-24) 176 176 24 24 (-176) (-176) 288 288 88 88,
    scores (-72) (-72) 88 88 72 72 (-88) (-88) 336 336 176 176 (-336) (-336) (-176) (-176),
    scores (-114) 114 (-114) 114 114 (-114) 114 (-114) (-114) 114 (-114) 114 114 (-114) 114 (-114),
    scores (-90) 90 90 (-90) 90 (-90) (-90) 90 (-90) 90 90 (-90) 90 (-90) (-90) 90,
    scores (-360) 360 0 0 24 (-24) 48 (-48) 360 (-360) 0 0 (-24) 24 (-48) 48]

def entry284 : Verified where
  hats := 8
  orientation := 64
  stars := [26214, 6583, 1, 648, 10248, 16, 64, 21760]
  model := model284
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-784-11622-13440-18448-21229-258`. -/
private def model285 : Model 8 where
  edge := ![(0,2), (0,1), (1,0), (4,3), (0,5), (0,1), (1,6), (1,3), (0,7), (0,3), (1,7), (1,4), (0,7), (0,4), (1,7)]
  normal := ![24, 0, 0, 25, 31, 34, 10, 0, 24, 0, 0, 7, 25, 0, 0]
  weight := ![114, 44, 138, 132, 114, 88, 90, 56, 72, 100, 96, 124, 108, 80, 84]
  coeff := ![
    scores 582 42 234 (-858) (-198) 150 126 (-78) (-138) 42 234 (-138) (-166) 38 238 (-110),
    scores 456 (-360) (-96) 720 36 (-84) (-172) (-52) (-264) (-360) (-96) 0 148 76 (-12) 60,
    scores (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114 (-114) 114,
    scores (-288) (-288) (-88) (-88) (-24) (-24) 176 176 24 24 (-176) (-176) 288 288 88 88,
    scores (-72) (-72) 88 88 72 72 (-88) (-88) 336 336 176 176 (-336) (-336) (-176) (-176),
    scores (-114) 114 (-114) 114 114 (-114) 114 (-114) (-114) 114 (-114) 114 114 (-114) 114 (-114),
    scores (-90) 90 90 (-90) 90 (-90) (-90) 90 (-90) 90 90 (-90) 90 (-90) (-90) 90,
    scores (-360) 360 0 0 24 (-24) 48 (-48) 360 (-360) 0 0 (-24) 24 (-48) 48]

def entry285 : Verified where
  hats := 8
  orientation := 192
  stars := [13111, 19686, 1, 648, 10248, 16, 64, 21760]
  model := model285
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-8-64-148-1900-13440-19200-30771-51`. -/
private def model286 : Model 9 where
  edge := ![(1,2), (0,1), (0,3), (4,1), (0,5), (4,0), (1,6), (4,7), (0,8), (1,7), (1,8), (1,7), (1,8), (0,7), (0,8)]
  normal := ![1, 0, 0, 0, 0, 0, 0, 0, 2, 2, 2, 3, 3, 0, 0]
  weight := ![8, 4, 8, 6, 8, 10, 8, 12, 6, 8, 6, 6, 6, 2, 6]
  coeff := ![
    scores 24 (-32) 4 4 12 12 (-16) (-8) (-4) (-12) 8 8 16 16 (-44) 12,
    scores 32 (-24) (-4) (-4) 4 4 0 (-8) (-20) (-28) 0 0 0 0 52 (-4),
    scores (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8 (-8) 8,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 28 28 8 8 (-4) (-4) 16 16 4 4 (-16) (-16) (-28) (-28) (-8) (-8),
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8,
    scores (-28) (-28) (-8) (-8) (-12) (-12) 0 0 28 28 8 8 12 12 0 0,
    scores (-24) 24 0 0 0 0 0 0 24 (-24) 0 0 0 0 0 0]

def entry286 : Verified where
  hats := 9
  orientation := 80
  stars := [24886, 7755, 1, 4, 168, 16, 64, 10880, 21760]
  model := model286
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

/-- rank-five, original catalogue key `1-2-12-3072-4624-8480-13515-16512-19316-191`. -/
private def model287 : Model 9 where
  edge := ![(0,1), (1,2), (0,3), (1,4), (0,5), (1,6), (0,6), (1,4), (0,4), (1,7), (0,7), (1,8), (0,8), (1,2), (0,2)]
  normal := ![0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]
  weight := ![0, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 (-28) (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4 (-4) 4,
    scores 28 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-12) (-4) 12 4 4 (-4) (-4) 4 4 (-4) (-4) 4 (-12) (-4) 12 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-12) (-4) (-12) (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4) 12 4 12 4,
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-8) 0 8 0 8 0 (-8) 0 (-8) 0 8 0 8 0 (-8) 0,
    scores (-8) 0 8 0 (-8) 0 8 0 8 0 (-8) 0 8 0 (-8) 0,
    scores (-8) 0 (-8) 0 8 0 8 0 8 0 8 0 (-8) 0 (-8) 0]

def entry287 : Verified where
  hats := 9
  orientation := 0
  stars := [21845, 10923, 24578, 4, 392, 16, 96, 1536, 6144]
  model := model287
  size_eq := rfl
  edges_eq := by decide
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  cutoff := by unfold Model.withinCutoff; decide

end Levine.Terminal.Data

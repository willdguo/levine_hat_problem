import Levine.CorePrices

/-! Nonnegative integer dual solutions in the original signed coordinates
of each of the ten core records. -/

namespace Levine.CorePrices

open Terminal

set_option maxHeartbeats 10000000
set_option maxRecDepth 32768
set_option Elab.async false

/-- Seven-hat graph. The numerator and denominator give the weighted support average. -/
private def model0 : Model 7 where
  edge := ![(1, 2), (0, 3), (0, 4), (1, 3), (1, 4), (0, 1), (0, 2), (1, 2), (3, 5), (0, 6), (0, 5), (1, 6), (1, 5), (0, 2), (0, 1)]
  normal := ![1, 0, 0, 0, 2, 0, 1, 1, 0, 0, 0, 2, 0, 1, 0]
  weight := ![4, 2, 4, 6, 4, 4, 4, 4, 8, 4, 6, 4, 2, 4, 4]
  coeff := ![
    scores 32 (-4) (-32) 4 0 (-4) 0 4 (-4) 0 4 0 (-4) 0 4 0,
    scores 16 4 32 4 0 (-4) (-16) (-4) 4 (-16) 4 0 (-4) 0 (-4) (-16),
    scores (-16) 0 0 0 0 0 (-16) 0 0 16 0 0 0 0 0 16,
    scores 0 (-16) 4 (-12) 12 (-4) 16 0 (-16) 0 (-12) 4 (-4) 12 0 16,
    scores (-8) 8 0 0 0 0 8 (-8) (-8) 8 0 0 0 0 8 (-8),
    scores (-16) 16 (-4) 4 (-12) 12 0 0 16 (-16) 4 (-4) 12 (-12) 0 0,
    scores (-8) (-8) 0 0 0 0 8 8 8 8 0 0 0 0 (-8) (-8)]

private def row0 : Dual 0 where
  m := model0
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 205
  den := 64
  den_pos := by decide
  total := by decide +kernel

/-- First five-hat graph. The numerator and denominator give the weighted support average. -/
private def model1 : Model 5 where
  edge := ![(0, 1), (3, 2), (3, 2), (4, 2), (0, 2), (4, 3), (0, 1), (1, 4), (0, 4), (1, 4), (0, 4), (1, 2), (0, 2), (1, 3), (0, 3)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 0, 1, 0, 2]
  weight := ![4, 5, 3, 3, 1, 4, 4, 6, 2, 1, 3, 3, 5, 2, 2]
  coeff := ![
    scores 21 (-21) 3 (-3) (-3) 3 3 (-3) (-3) 3 (-1) 1 1 (-1) 11 (-11),
    scores 4 20 6 6 2 2 (-4) 12 (-20) (-4) (-6) (-6) (-2) (-2) (-12) 4,
    scores (-20) (-2) (-4) 2 4 (-2) 20 2 (-4) (-6) 12 (-2) (-12) 2 4 6,
    scores 0 (-2) 0 2 16 6 (-16) (-6) 8 (-2) (-8) 2 8 6 (-8) (-6),
    scores (-5) 5 (-5) (-7) (-19) (-9) (-3) (-5) 19 9 3 5 5 (-5) 5 7]

private def row1 : Dual 1 where
  m := model1
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 103
  den := 32
  den_pos := by decide
  total := by decide +kernel

/-- Second five-hat graph. The numerator and denominator give the weighted support average. -/
private def model2 : Model 5 where
  edge := ![(0, 2), (1, 3), (0, 1), (1, 4), (2, 4), (3, 4), (2, 3), (1, 3), (0, 4), (2, 4), (0, 4), (3, 2), (0, 3), (1, 2), (0, 1)]
  normal := ![0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![1, 3, 2, 3, 2, 0, 1, 0, 1, 3, 2, 3, 2, 0, 1]
  coeff := ![
    scores 9 (-9) (-1) 1 3 (-3) (-3) 3 (-3) 3 (-1) 1 3 (-3) 1 (-1),
    scores 3 9 3 (-3) (-1) 1 (-5) (-7) 5 7 1 (-1) (-3) 3 (-3) (-9),
    scores 2 (-2) (-6) (-6) 2 10 (-2) 2 2 (-2) 6 6 (-10) (-2) (-2) 2,
    scores (-3) 3 5 7 (-3) (-9) 1 (-1) (-5) (-7) 3 (-3) (-1) 1 3 9,
    scores (-11) (-1) (-1) 1 (-1) 1 9 3 1 (-1) (-9) (-3) 11 1 1 (-1)]

private def row2 : Dual 2 where
  m := model2
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 13
  den := 4
  den_pos := by decide
  total := by decide +kernel

/-- Third five-hat graph. The numerator and denominator give the weighted support average. -/
private def model3 : Model 5 where
  edge := ![(0, 2), (3, 1), (0, 1), (3, 4), (3, 4), (1, 4), (1, 2), (2, 4), (0, 3), (2, 4), (0, 4), (2, 1), (0, 1), (2, 3), (0, 3)]
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0]
  weight := ![1, 1, 2, 0, 1, 1, 2, 2, 1, 1, 0, 2, 1, 1, 0]
  coeff := ![
    scores 5 (-5) 1 (-1) 3 (-3) (-1) 1 1 (-1) (-3) 3 3 (-3) (-1) 1,
    scores (-3) (-1) (-3) (-1) (-3) 3 9 (-1) 3 1 3 1 (-9) 1 3 (-3),
    scores 3 9 3 1 1 (-1) (-3) 3 (-9) (-3) (-1) (-3) 1 (-1) (-3) 3,
    scores 0 0 0 0 0 4 (-4) 0 4 0 0 (-4) 0 0 0 0,
    scores (-5) (-3) (-1) 1 (-1) (-3) (-1) (-3) 1 3 1 3 5 3 1 (-1)]

private def row3 : Dual 3 where
  m := model3
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 13
  den := 4
  den_pos := by decide
  total := by decide +kernel

/-- identified. The numerator and denominator give the weighted support average. -/
private def model4 : Model 8 where
  edge := ![(1, 2), (0, 3), (0, 4), (1, 3), (1, 4), (0, 1), (0, 2), (1, 2), (1, 5), (0, 6), (0, 7), (1, 6), (1, 7), (0, 2), (0, 5)]
  normal := ![1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1]
  weight := ![4, 4, 4, 4, 4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 (-4) (-28) 4 4 4 (-4) (-4) (-4) (-4) 4 4 4 4 (-4) (-4),
    scores 28 (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-16) 0 0 0 0 0 (-16) 0 0 16 0 0 0 0 0 16,
    scores (-8) (-8) 0 0 0 0 8 8 (-8) (-8) 0 0 0 0 8 8,
    scores (-8) 8 0 0 0 0 8 (-8) (-8) 8 0 0 0 0 8 (-8),
    scores (-8) 8 0 0 0 0 (-8) 8 8 (-8) 0 0 0 0 8 (-8),
    scores (-8) (-8) 0 0 0 0 8 8 8 8 0 0 0 0 (-8) (-8),
    scores (-8) 8 0 0 0 0 8 (-8) 8 (-8) 0 0 0 0 (-8) 8]

private def row4 : Dual 4 where
  m := model4
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 361
  den := 112
  den_pos := by decide
  total := by decide +kernel

/-- ordinary. The numerator and denominator give the weighted support average. -/
private def model5 : Model 9 where
  edge := ![(1, 2), (0, 3), (0, 4), (1, 3), (1, 4), (0, 1), (0, 2), (1, 5), (1, 6), (0, 7), (0, 8), (1, 7), (1, 8), (0, 5), (0, 6)]
  normal := ![1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1]
  weight := ![4, 4, 4, 4, 4, 0, 4, 4, 4, 4, 4, 4, 4, 4, 4]
  coeff := ![
    scores 28 (-4) (-28) 4 4 4 (-4) (-4) (-4) (-4) 4 4 4 4 (-4) (-4),
    scores 28 (-4) 28 (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4) (-4),
    scores (-8) 8 0 0 0 0 (-8) 8 (-8) 8 0 0 0 0 (-8) 8,
    scores (-8) (-8) 0 0 0 0 8 8 (-8) (-8) 0 0 0 0 8 8,
    scores (-8) 8 0 0 0 0 8 (-8) (-8) 8 0 0 0 0 8 (-8),
    scores (-8) (-8) 0 0 0 0 (-8) (-8) 8 8 0 0 0 0 8 8,
    scores (-8) 8 0 0 0 0 (-8) 8 8 (-8) 0 0 0 0 8 (-8),
    scores (-8) (-8) 0 0 0 0 8 8 8 8 0 0 0 0 (-8) (-8),
    scores (-8) 8 0 0 0 0 8 (-8) 8 (-8) 0 0 0 0 (-8) 8]

private def row5 : Dual 5 where
  m := model5
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 727
  den := 224
  den_pos := by decide
  total := by decide +kernel

/-- doubleFold. The numerator and denominator give the weighted support average. -/
private def model6 : Model 8 where
  edge := ![(1, 2), (0, 3), (0, 3), (1, 3), (1, 2), (0, 1), (0, 2), (1, 4), (1, 5), (0, 6), (0, 7), (1, 6), (1, 7), (0, 4), (0, 5)]
  normal := ![1, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 1, 1]
  weight := ![4, 4, 4, 4, 4, 0, 4, 3, 3, 3, 3, 3, 3, 3, 3]
  coeff := ![
    scores 24 (-4) (-24) 4 4 4 (-4) (-4) 0 (-4) 0 4 4 4 (-4) (-4),
    scores 24 (-4) 24 (-4) (-4) (-4) (-4) (-4) 0 (-4) 0 (-4) (-4) (-4) (-4) (-4),
    scores (-12) 12 (-4) 4 4 (-4) (-4) 4 (-12) 12 (-4) 4 4 (-4) (-4) 4,
    scores (-12) (-4) 4 (-4) (-4) 4 12 4 (-12) (-4) 4 (-4) (-4) 4 12 4,
    scores (-6) (-6) 0 0 0 0 (-6) (-6) 6 6 0 0 0 0 6 6,
    scores (-6) 6 0 0 0 0 (-6) 6 6 (-6) 0 0 0 0 6 (-6),
    scores (-6) (-6) 0 0 0 0 6 6 6 6 0 0 0 0 (-6) (-6),
    scores (-6) 6 0 0 0 0 6 (-6) 6 (-6) 0 0 0 0 (-6) 6]

private def row6 : Dual 6 where
  m := model6
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 617
  den := 192
  den_pos := by decide
  total := by decide +kernel

/-- firstFold. The numerator and denominator give the weighted support average. -/
private def model7 : Model 9 where
  edge := ![(1, 2), (0, 3), (0, 4), (1, 3), (1, 2), (0, 1), (0, 2), (1, 5), (1, 6), (0, 7), (0, 8), (1, 7), (1, 8), (0, 5), (0, 6)]
  normal := ![1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0]
  weight := ![2, 2, 4, 2, 4, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores 16 (-4) (-16) 4 4 0 (-4) 0 0 (-4) 0 4 4 0 (-4) 0,
    scores 16 (-4) 16 (-4) (-4) 0 (-4) 0 0 (-4) 0 (-4) (-4) 0 (-4) 0,
    scores (-8) 8 (-4) 4 4 (-4) 0 0 (-8) 8 (-4) 4 4 (-4) 0 0,
    scores (-4) (-4) 0 0 0 0 4 4 (-4) (-4) 0 0 0 0 4 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-4) (-4) 0 0 0 0 (-4) (-4) 4 4 0 0 0 0 4 4,
    scores (-4) 4 0 0 0 0 (-4) 4 4 (-4) 0 0 0 0 4 (-4),
    scores (-4) (-4) 0 0 0 0 4 4 4 4 0 0 0 0 (-4) (-4),
    scores (-4) 4 0 0 0 0 4 (-4) 4 (-4) 0 0 0 0 (-4) 4]

private def row7 : Dual 7 where
  m := model7
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 411
  den := 128
  den_pos := by decide
  total := by decide +kernel

/-- secondFold. The numerator and denominator give the weighted support average. -/
private def model8 : Model 9 where
  edge := ![(1, 2), (0, 3), (0, 2), (1, 3), (1, 4), (0, 1), (0, 2), (1, 5), (1, 6), (0, 7), (0, 8), (1, 7), (1, 8), (0, 5), (0, 6)]
  normal := ![1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0]
  weight := ![2, 2, 4, 2, 4, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores 16 (-4) (-16) 4 4 0 (-4) 0 0 (-4) 0 4 4 0 (-4) 0,
    scores 16 (-4) 16 (-4) (-4) 0 (-4) 0 0 (-4) 0 (-4) (-4) 0 (-4) 0,
    scores (-8) 8 4 (-4) (-4) 4 0 0 (-8) 8 4 (-4) (-4) 4 0 0,
    scores (-4) (-4) 0 0 0 0 4 4 (-4) (-4) 0 0 0 0 4 4,
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-4) (-4) 0 0 0 0 (-4) (-4) 4 4 0 0 0 0 4 4,
    scores (-4) 4 0 0 0 0 (-4) 4 4 (-4) 0 0 0 0 4 (-4),
    scores (-4) (-4) 0 0 0 0 4 4 4 4 0 0 0 0 (-4) (-4),
    scores (-4) 4 0 0 0 0 4 (-4) 4 (-4) 0 0 0 0 (-4) 4]

private def row8 : Dual 8 where
  m := model8
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 411
  den := 128
  den_pos := by decide
  total := by decide +kernel

/-- split. The numerator and denominator give the weighted support average. -/
private def model9 : Model 10 where
  edge := ![(1, 2), (0, 3), (0, 4), (1, 3), (1, 5), (0, 1), (0, 2), (1, 6), (1, 7), (0, 8), (0, 9), (1, 8), (1, 9), (0, 6), (0, 7)]
  normal := ![1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0]
  weight := ![2, 2, 4, 2, 4, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2]
  coeff := ![
    scores 16 (-4) (-16) 4 4 0 (-4) 0 0 (-4) 0 4 4 0 (-4) 0,
    scores 16 (-4) 16 (-4) (-4) 0 (-4) 0 0 (-4) 0 (-4) (-4) 0 (-4) 0,
    scores (-4) 4 0 0 0 0 (-4) 4 (-4) 4 0 0 0 0 (-4) 4,
    scores (-4) (-4) 0 0 0 0 4 4 (-4) (-4) 0 0 0 0 4 4,
    scores (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4) (-4) 4 4 (-4),
    scores (-4) 4 (-4) 4 4 (-4) 4 (-4) (-4) 4 (-4) 4 4 (-4) 4 (-4),
    scores (-4) (-4) 0 0 0 0 (-4) (-4) 4 4 0 0 0 0 4 4,
    scores (-4) 4 0 0 0 0 (-4) 4 4 (-4) 0 0 0 0 4 (-4),
    scores (-4) (-4) 0 0 0 0 4 4 4 4 0 0 0 0 (-4) (-4),
    scores (-4) 4 0 0 0 0 4 (-4) 4 (-4) 0 0 0 0 (-4) 4]

private def row9 : Dual 9 where
  m := model9
  edge_eq := rfl
  positive := by decide
  normals := by unfold Model.weightsCorrect; decide +kernel
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  num := 825
  den := 256
  den_pos := by decide
  total := by decide +kernel

/-- The checked dual solution for each of the ten terminal cores. -/
def corePrice : (k : Fin 10) → Dual k
  | ⟨0,_⟩ => row0
  | ⟨1,_⟩ => row1
  | ⟨2,_⟩ => row2
  | ⟨3,_⟩ => row3
  | ⟨4,_⟩ => row4
  | ⟨5,_⟩ => row5
  | ⟨6,_⟩ => row6
  | ⟨7,_⟩ => row7
  | ⟨8,_⟩ => row8
  | ⟨9,_⟩ => row9

end Levine.CorePrices

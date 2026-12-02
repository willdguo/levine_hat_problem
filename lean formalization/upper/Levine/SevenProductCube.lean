import Levine.SevenProductCubeData

/-! The seven cached coefficients are the coefficients of the physical
chart row on each of the thirty surviving placements. -/

namespace Levine.SevenProduct
open CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 50000000

private def oneHat (i : Fin 7) : Word 7 := fun j => decide (j=i)

private theorem one_coeff (p : Gauge) (a : Fin 7 → Fin 7) (r : Code) (i : Fin 7) :
    p.coeff a r i = fastScore (p.word a (oneHat i)) (p.read r) := by
  rw [fastScore_eq]
  change _=p.score a (oneHat i) r
  rw [Gauge.score_linear]
  have bit (j : Fin 7) : indicator (oneHat i j) = if j=i then 1 else 0 := by
    by_cases h : j=i <;> simp [oneHat,h,indicator]
  simp only [bit,mul_ite,mul_one,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]

private theorem computed : ∀ (k : Fin 30) (s : State) (i : Fin 7),
    cubeCoefficient k s i =
      (survivor k).P.coeff id (first s) i + (survivor k).Q.coeff (survivor k).rightSeven (second s) i :=
  by simp only [one_coeff]; decide +kernel

theorem reads_as_cube (k : Fin 30) (s : State) (w : Word 7) :
    (survivor k).P.score id w (first s)+(survivor k).Q.score (survivor k).rightSeven w (second s) =
      ∑ i,cubeCoefficient k s i*indicator (w i) := by
  rw [Gauge.score_linear,Gauge.score_linear,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [computed,add_mul]

end Levine.SevenProduct

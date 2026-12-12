import Levine.GradientTotals
import Levine.ChartLinearColumns

namespace Levine.GradientLanes
open Anchor CutSpace GradientMask GradientMixture GradientPackedTable
open ChartPackedColumns SevenProduct.Packed
open private packed_bit from Levine.GradientPackedTable

set_option maxRecDepth 8192
set_option maxHeartbeats 0
set_option exponentiation.threshold 4096

private def bitKeys : Fin 15 → ℕ :=
  ![512,256,128,64,32,16,0,8,4,2,0,1,0,0,0]

private theorem table : ∀ j, Linear.mask (bitKeys j) 10 = column j % (2^1024) := by
  decide +kernel

def uniform : Batch 1024 where
  w := fun _ => 1
  weights := fun _ => 8
  labels := id
  columns := fun j => Linear.packed (bitKeys j) 10
  pos := ⟨0, by decide⟩
  read := by decide +kernel
  small := by decide
  col := by
    intro j
    rw [← (Linear.correct _ 10).2, table, ChartPackedColumns.spread_eq]
    apply congrArg vector
    funext i
    change indicator ((pack (CensusOrientation.bitRepresentative i)).testBit j.val) = _
    have hi : i.val < 1024 := i.isLt
    simp only [Nat.testBit_mod_two_pow, decide_eq_true hi, Bool.true_and,
      packed_bit, column_read]

/-- The exceptional orientation puts three extra units on exterior one. -/
def exceptional : Batch 1 where
  w := fun j => if j = 0 then 4 else 1
  weights := fun j => if j.val % 2 = 0 then 11 else 8
  labels := fun _ => 4
  columns := fun j => if j.val = 8 then 1 else 0
  pos := ⟨0, by decide⟩
  read := by decide +kernel
  small := by decide
  col := by decide +kernel

theorem checks_of_list {m : ℕ} (check : Fin (2^m) → Bool)
    (ok : (List.finRange (2^m)).all check = true) : ∀ u, check u = true :=
  fun u => List.all_eq_true.mp ok _ (List.mem_finRange u)

theorem append_checks {α : Type} (l : List α) (f : α → Bool) (s k : ℕ)
    (a : ((l.drop s).take k).all f = true)
    (b : (l.drop (s+k)).all f = true) :
    (l.drop s).all f = true := by
  rw [← List.drop_drop] at b
  have both := Bool.and_eq_true_iff.mpr ⟨a,b⟩
  rwa [← List.all_append, List.take_append_drop] at both

end Levine.GradientLanes

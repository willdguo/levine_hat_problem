import Levine.RankSevenFour.Bank
import Levine.RankSevenLiftBatch.Gain

namespace Levine.RankSeven.Fourth
open SevenProduct
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def correct (i : Fin 4096) := (List.finRange 7).all fun j =>
  let v := Packed.digit (raw i) j.val
  decide (v ≤ 524288) && v == Packed.digit (raw i) (lane j).val

private theorem digits : (List.finRange 4096).all correct = true := by kernel_check_true

theorem reads : LiftBatch.Reads bank (fun j => lower (lane j)) := by
  intro i j
  let x : Fin 4096 := ⟨i % 4096, Nat.mod_lt _ (by decide)⟩
  have step := List.all_eq_true.mp digits x (List.mem_finRange _)
  unfold correct at step
  obtain ⟨small, eq⟩ := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp step j (List.mem_finRange _))
  exact ⟨of_decide_eq_true small,
    congrArg (fun v : ℕ => (v : ℤ) - Fifteen.bias) (beq_iff_eq.mp eq)⟩

end Levine.RankSeven.Fourth

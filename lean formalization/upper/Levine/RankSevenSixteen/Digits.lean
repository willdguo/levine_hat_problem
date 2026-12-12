import Levine.RankSevenSixteen.Bank
import Levine.RankSevenLiftBatch.Gain

namespace Levine.RankSeven.Sixteen
open SevenProduct

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def correct (full : Bool) (i : Fin 4096) := (List.finRange 7).all fun j =>
  let v := Packed.digit (atWord full i) j.val
  decide (v ≤ 524288) && v == Packed.digit (raw i) (lane full j).val

private theorem fullDigits : (List.finRange 4096).all (correct true) = true := by kernel_check_true

private theorem properDigits : (List.finRange 4096).all (correct false) = true := by kernel_check_true

theorem reads (full : Bool) : LiftBatch.Reads (prices full) (fun j => lower (lane full j)) := by
  have h : (List.finRange 4096).all (correct full) = true := by
    cases full
    · exact properDigits
    · exact fullDigits
  intro i j
  let x : Fin 4096 := ⟨i % 4096, Nat.mod_lt _ (by decide)⟩
  have step := List.all_eq_true.mp h x (List.mem_finRange _)
  unfold correct at step
  obtain ⟨small, eq⟩ := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp step j (List.mem_finRange _))
  exact ⟨of_decide_eq_true small,
    congrArg (fun v : ℕ => (v : ℤ) - Fifteen.bias) (beq_iff_eq.mp eq)⟩

end Levine.RankSeven.Sixteen

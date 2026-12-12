import Levine.RankSevenThirteen.Bank
import Levine.RankSevenLiftBatch.Gain

namespace Levine.RankSeven.Thirteen
open SevenProduct

set_option maxRecDepth 32768
set_option maxHeartbeats 20000000

private theorem digits : ∀ i : Fin 4096, ∀ j : Fin 7,
    Packed.digit (atWord i) j.val ≤ 524288 ∧
    Packed.digit (atWord i) j.val = Packed.digit (atWord i) (lane j).val := by decide +kernel

theorem reads : LiftBatch.Reads prices lower := by
  intro i j
  obtain ⟨small, eq⟩ := digits ⟨i % 4096, Nat.mod_lt _ (by decide)⟩ j
  exact ⟨small, congrArg (fun x : ℕ => (x : ℤ) - Fifteen.bias) eq⟩

end Levine.RankSeven.Thirteen

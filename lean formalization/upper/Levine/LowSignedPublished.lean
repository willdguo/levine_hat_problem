import Levine.LowSignedComplete
import Levine.LowTerminal

namespace Levine.LowSigned

open Anchor CutSpace FiniteGame Terminal

private theorem listed : terminalPairs.all (fun v => decide (v ∈ LowTerminal.keys))=true := by
  kernel_check_true

/-- Every high signed realization left by the unsigned prices is a
reindexing of one of the published diagrams. -/
theorem published_of_high (r : Fin 5732) (unpaid : LowUnsigned.paid r=false) (z : Fin 1024)
    {n : ℕ} {i j : Point → Fin n}
    (real : (Signature.mk z.val (LowUnsigned.canonical r)).Realizes i j)
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    ∃ t ∈ Catalogue.published, Nonempty (CensusStars.Reindex ⟨z.val,LowUnsigned.canonical r⟩ t) := by
  have member := high_terminal r unpaid z real f high
  exact LowTerminal.published_of_mem (of_decide_eq_true (List.all_eq_true.mp listed _ member))

end Levine.LowSigned

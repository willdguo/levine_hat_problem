import Levine.RankSixSigned.Colour0_0
import Levine.RankSixSigned.Colour10_0
import Levine.RankSixSigned.Colour48_0
import Levine.RankSixSigned.Colour58_0
import Levine.RankSixSigned.Keys0

namespace Levine.RankSixSigned.Colours

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks

theorem contact0 {n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}
    (different : ∀ v, i v ≠ j v) (rep : Represents 6 251 (hubMask 0) i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f) :
    ∀ u : Fin 15, touchesHub i j (numbered u) := by
  apply all_incident different rep chart rank high Envelopes.sheets
    Envelopes.correct Envelopes.keys0
  intro z hz
  rcases hz with rfl|rfl|rfl|rfl
  · exact ⟨price0,checked0,resolved0_0⟩
  · exact ⟨price10,checked10,resolved10_0⟩
  · exact ⟨price48,checked48,resolved48_0⟩
  · exact ⟨price58,checked58,resolved58_0⟩

end Levine.RankSixSigned.Colours

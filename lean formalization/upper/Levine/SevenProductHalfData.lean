import Levine.SevenProductHalfCharts
import Levine.SevenProductHalfGrid

/-! Every stored cost envelope dominates the physical rows with its sign. -/
namespace Levine.SevenProduct.Half
open CutSpace FiniteGame Finset
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 120000000

abbrev code := EnvelopeProof.code
abbrev negative := EnvelopeProof.negative
abbrev data := EnvelopeProof.data
abbrev upper := EnvelopeProof.upper

theorem data_checked (k : Fin 30) (u : Square) (b : Bool) : data k u b=true :=
  EnvelopeProof.checkedData k u b

theorem upper_checked (k : Fin 30) (u : Square) (s : State) : upper k u s=true := by
  have h := EnvelopeProof.cell_of_permits _ _ (EnvelopeProof.occurring k u s)
  unfold upper EnvelopeProof.upper
  rw [EnvelopeProof.raw_correct k s]
  exact h

end Levine.SevenProduct.Half

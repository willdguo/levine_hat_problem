import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_210Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot6_210.Image058

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme58, [0, 16, 1, 6, 2, 19, 3, 17, 20, 5, 28, 24, 29, 23, 30], addr58⟩
theorem entry_ok : bank ⟨58, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨58, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_210.Image058

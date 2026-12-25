import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_210Parts.Part041

namespace Levine.ChartWalshPrice.SignedPivot6_210.Image054

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme54, [0, 16, 1, 4, 2, 3, 19, 17, 5, 23, 6, 18, 7], addr54⟩
theorem entry_ok : bank ⟨54, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨54, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_210.Image054

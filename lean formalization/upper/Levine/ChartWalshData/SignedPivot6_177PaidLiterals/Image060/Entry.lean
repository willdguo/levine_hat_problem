import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_177Parts.Part051

namespace Levine.ChartWalshPrice.SignedPivot6_177.Image060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme60, [0, 16, 2, 4, 40, 1, 19, 11, 22, 38, 32, 10, 39, 5, 30, 41], addr60⟩
theorem entry_ok : bank ⟨60, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨60, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_177.Image060

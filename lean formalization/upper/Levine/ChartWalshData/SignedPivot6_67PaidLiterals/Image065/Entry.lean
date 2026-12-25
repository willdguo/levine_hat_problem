import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_67Parts.Part062

namespace Levine.ChartWalshPrice.SignedPivot6_67.Image065

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme65, [1, 19, 0, 3, 20, 30, 4, 21, 10], addr65⟩
theorem entry_ok : bank ⟨65, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨65, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_67.Image065

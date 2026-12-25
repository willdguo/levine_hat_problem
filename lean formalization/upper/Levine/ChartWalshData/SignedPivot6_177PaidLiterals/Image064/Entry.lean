import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_177Parts.Part053

namespace Levine.ChartWalshPrice.SignedPivot6_177.Image064

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme64, [5, 2, 16, 4, 9, 1, 19, 0, 18, 24, 29, 36, 8, 30], addr64⟩
theorem entry_ok : bank ⟨64, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨64, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_177.Image064

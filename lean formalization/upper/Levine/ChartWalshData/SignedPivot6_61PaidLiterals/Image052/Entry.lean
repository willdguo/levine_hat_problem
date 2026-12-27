import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_61Parts.Part043

namespace Levine.ChartWalshPrice.SignedPivot6_61.Image052

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme52, [0, 20, 1, 28, 26, 29, 24, 21, 27, 8, 30, 9, 10, 3, 11, 12, 35, 36, 37, 38], addr52⟩
theorem entry_ok : bank ⟨52, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨52, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_61.Image052

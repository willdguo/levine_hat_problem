import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_110Parts.Part284

namespace Levine.ChartWalshPrice.SignedPivot6_110.Image052

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme52, [0, 1, 2, 11, 4, 7, 16, 26], addr52⟩
theorem entry_ok : bank ⟨52, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨52, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_110.Image052

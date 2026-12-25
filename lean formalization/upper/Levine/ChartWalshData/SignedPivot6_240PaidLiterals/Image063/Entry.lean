import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_240Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot6_240.Image063

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme63, [1, 10, 7, 4], addr63⟩
theorem entry_ok : bank ⟨63, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨63, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_240.Image063

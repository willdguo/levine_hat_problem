import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_210Parts.Part047

namespace Levine.ChartWalshPrice.SignedPivot6_210.Image062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme62, [0, 19, 1, 17, 3, 2, 16, 10, 11], addr62⟩
theorem entry_ok : bank ⟨62, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨62, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_210.Image062

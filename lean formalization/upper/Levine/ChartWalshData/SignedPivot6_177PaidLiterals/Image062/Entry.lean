import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_177Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot6_177.Image062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme62, [0, 16, 2, 19, 1, 21, 20, 38, 5, 9, 32, 4, 22, 11, 42, 43], addr62⟩
theorem entry_ok : bank ⟨62, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨62, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_177.Image062

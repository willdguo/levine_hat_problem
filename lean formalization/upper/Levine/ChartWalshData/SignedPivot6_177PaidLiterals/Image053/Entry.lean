import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_177Parts.Part045

namespace Levine.ChartWalshPrice.SignedPivot6_177.Image053

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme53, [5, 2, 16, 4, 20, 1, 0, 22, 21, 19, 27, 24, 28, 29, 11, 30, 18, 31], addr53⟩
theorem entry_ok : bank ⟨53, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨53, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_177.Image053

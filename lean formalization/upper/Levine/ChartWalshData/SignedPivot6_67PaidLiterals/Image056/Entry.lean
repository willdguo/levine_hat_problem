import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_67Parts.Part053

namespace Levine.ChartWalshPrice.SignedPivot6_67.Image056

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme56, [1, 19, 0, 2, 21, 3, 20, 26, 6, 7], addr56⟩
theorem entry_ok : bank ⟨56, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨56, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_67.Image056

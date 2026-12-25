import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_37Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot6_37.Image056

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme56, [0, 7, 1, 3, 8, 9, 4], addr56⟩
theorem entry_ok : bank ⟨56, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨56, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_37.Image056

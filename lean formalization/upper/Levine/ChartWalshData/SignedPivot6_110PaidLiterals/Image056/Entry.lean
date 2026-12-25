import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_110Parts.Part287

namespace Levine.ChartWalshPrice.SignedPivot6_110.Image056

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme56, [0, 1, 12, 2, 11, 4, 20, 15, 29, 3, 30, 9, 24, 31, 32, 33, 34, 7, 26, 17, 35, 36, 37, 38, 39, 22, 10, 40], addr56⟩
theorem entry_ok : bank ⟨56, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨56, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_110.Image056

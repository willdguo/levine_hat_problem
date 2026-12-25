import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_239Parts.Part049

namespace Levine.ChartWalshPrice.SignedPivot6_239.Image062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme62, [0, 1, 6, 7, 8, 26, 29, 28, 2, 12, 9, 38, 39, 40, 33, 13, 5, 41, 42, 43], addr62⟩
theorem entry_ok : bank ⟨62, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨62, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_239.Image062

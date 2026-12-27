import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_61Parts.Part042

namespace Levine.ChartWalshPrice.SignedPivot6_61.Image051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme51, [0, 20, 1, 21, 22, 2, 3, 23, 24, 4, 25, 5, 26, 27, 28, 6, 29, 30, 31, 7, 8, 32, 33, 34], addr51⟩
theorem entry_ok : bank ⟨51, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨51, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_61.Image051

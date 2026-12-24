import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_241Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot6_241.Image055

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme55, [0, 1, 12, 2, 3, 4, 5, 6, 13, 7, 14, 8, 15], addr55⟩
theorem entry_ok : bank ⟨55, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨55, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_241.Image055

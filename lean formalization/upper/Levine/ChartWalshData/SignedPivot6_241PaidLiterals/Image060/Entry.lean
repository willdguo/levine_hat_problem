import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_241Parts.Part042

namespace Levine.ChartWalshPrice.SignedPivot6_241.Image060

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme60, [4, 13, 2, 3, 0, 16, 17, 18], addr60⟩
theorem entry_ok : bank ⟨60, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨60, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_241.Image060

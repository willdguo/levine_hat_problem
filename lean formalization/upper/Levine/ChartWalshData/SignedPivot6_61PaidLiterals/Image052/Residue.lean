import Levine.ChartWalshPackedImageSmallResidual
import Levine.ChartWalshData.SignedPivot6_61PaidLiterals.Image052.Entry

namespace Levine.ChartWalshPrice.SignedPivot6_61.Image052

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open private scan from Levine.LocalDoubleGridTest
open private force from Levine.ChartWalshSparse
open GraphicMinor.Codes (Code fromNat)
def residualAddresses : List (Code 18) := [⟨24853, by decide⟩, ⟨24916, by decide⟩, ⟨25731, by decide⟩, ⟨25794, by decide⟩, ⟨28949, by decide⟩, ⟨29012, by decide⟩, ⟨29827, by decide⟩, ⟨29890, by decide⟩, ⟨41237, by decide⟩, ⟨41300, by decide⟩, ⟨42895, by decide⟩, ⟨42958, by decide⟩, ⟨45333, by decide⟩, ⟨45396, by decide⟩, ⟨46991, by decide⟩, ⟨47054, by decide⟩, ⟨49299, by decide⟩, ⟨49362, by decide⟩, ⟨53395, by decide⟩, ⟨53458, by decide⟩, ⟨56058, by decide⟩, ⟨107781, by decide⟩, ⟨107844, by decide⟩, ⟨111877, by decide⟩, ⟨111940, by decide⟩, ⟨115843, by decide⟩, ⟨115906, by decide⟩, ⟨116623, by decide⟩, ⟨116686, by decide⟩, ⟨119939, by decide⟩, ⟨120002, by decide⟩, ⟨120719, by decide⟩, ⟨120782, by decide⟩, ⟨191226, by decide⟩, ⟨192301, by decide⟩, ⟨192364, by decide⟩, ⟨195322, by decide⟩, ⟨196397, by decide⟩, ⟨196460, by decide⟩]
theorem residual_ok :
    scan (fun j => force (Sparse.Basic.reduced 6 entry.scheme (fromNat 18 j))
      (guard (entry.address j))) 18 0 (Star.Literals.packedResidual residualAddresses) = true := by
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_61.Image052

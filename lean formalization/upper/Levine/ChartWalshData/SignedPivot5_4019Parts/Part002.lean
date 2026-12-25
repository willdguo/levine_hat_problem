import Levine.ChartWalshData.SignedPivot5_4019Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 4019 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 4019 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x18101810181018100a1018101f30041,
  0x1fa003a00380028005401b2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1c201c2005401dc004201c2004500b2, fill 0x19421942794878c8674219422c094012⟩,
  ⟨fill 0x111011101110099005c011101960110, fill 0xd410d410d410cc106c80d41600a5814⟩,
  ⟨fill 0x1800180018001800199018000340161, fill 0x7e007e007e007e0054c17e00780c0c11⟩,
  ⟨fill 0x1800120, fill 0x7e005860⟩], [
  ⟨0, 1, fill 0x1e001e001e001e0048d11e0066304239⟩,
  ⟨0, 2, fill 0xc750c750c750c7502c80c755002481c⟩,
  ⟨0, 3, fill 0x303c481c⟩,
  ⟨1, 2, fill 0x187e187e187e187e4a66187e00005a38⟩,
  ⟨1, 3, fill 0x24094803⟩,
  ⟨2, 3, fill 0x181e⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 4019 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019

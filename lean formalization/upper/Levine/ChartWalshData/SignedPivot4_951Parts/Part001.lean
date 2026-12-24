import Levine.ChartWalshData.SignedPivot4_951Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 951 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_951


namespace Levine.ChartWalshPrice.SignedPivot4_951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 951 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_951


namespace Levine.ChartWalshPrice.SignedPivot4_951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x2f002f002f006d00cc001500c20062]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf200f200f200f200f2009600310091, fill 0x7d027d027d027d027d02060a55014d41⟩,
  ⟨fill 0x6400640064006c0064003100c40064, fill 0x7b087b087b0804887b08550163487b08⟩,
  ⟨fill 0xa800a800a800480088000800080052, fill 0x67c067c067c07ca067907f807f806542⟩,
  ⟨fill 0xa80000007400e00000, fill 0x67c000007b0c1b600000⟩], [
  ⟨0, 1, fill 0x7400740074000000770052805522142⟩,
  ⟨0, 2, fill 0xb190b190b1905c00b29062500002998⟩,
  ⟨0, 3, fill 0xcb100000780415a0000⟩,
  ⟨1, 2, fill 0xd320d320d3204830d0205260c230971⟩,
  ⟨1, 3, fill 0x4830000052849800000⟩,
  ⟨2, 3, fill 0x9990000030300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_951


namespace Levine.ChartWalshPrice.SignedPivot4_951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 951 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_951

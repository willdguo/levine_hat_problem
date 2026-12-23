import Levine.ChartWalshData.SignedPivot4_2439Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2439 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2439 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcc007c004c0069001900e800c8002800c50074006400440014003300120022,
  0x65]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x790079007900aa00a200710079007900c200c5007100110021001100210041, fill 0x2981298129812982560256012981298155421e09560155415511554155115651⟩,
  ⟨fill 0x4800bc00a200bc00bc004800bc00bc0071000800f200a200a200b400e40008, fill 0x7c8437885602378837887c843788378856017f8055125602560248084b187f80⟩,
  ⟨fill 0x88004800bc00480058006000480068000800f4000800d400080008000800f2, fill 0x4fa07c8437887c847c9003407c847cc07f804b0c7f804b487f807f807f805512⟩,
  ⟨fill 0x480000000000880000000000b4000000b4000000b400a200000000, fill 0x7c84000000004fa00000000048080000480800004808560200000000⟩], [
  ⟨0, 1, fill 0x5a00c8406540c94449006e00cf40cc04388030c4388425c438849860780051e⟩,
  ⟨0, 2, fill 0x24d405d80a8205c806cc000005a8059c0a290780094a46820a4e0a0e03180780⟩,
  ⟨0, 3, fill 0x58a000000001494000000004c8000004c8000004c80438800000000⟩,
  ⟨1, 2, fill 0x218309d3000009c34647030309a30997092a065b0a494455094d03030557061d⟩,
  ⟨1, 3, fill 0x1540000000004c8000004c8000004c804a8500000000⟩,
  ⟨2, 3, fill 0x9810000000000000000000000000000000000000000090d00000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2439 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439

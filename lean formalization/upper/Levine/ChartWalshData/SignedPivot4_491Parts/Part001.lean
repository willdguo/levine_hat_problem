import Levine.ChartWalshData.SignedPivot4_491Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 491 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_491


namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 491 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_491


namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x8c002c0084002400830023002100d40073,
  0x2800a4]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xd100d100d100d100d100d100d1009900d1007100d100d10071001200910011, fill 0x66416641664166416641664166411ac166415661664166415661666265415551⟩,
  ⟨fill 0xb200b200b200b200b200b200b2006c00fa0012004800240084008400ba0008, fill 0x564256425642564256425642564204c82ac266627c8078484868486829c27f80⟩,
  ⟨fill 0x2400240024002400240024002400c8002400480024004800480048006c0064, fill 0x78487848784878487848784878484c9078487c8078487c807c807c8004c87b48⟩], [
  ⟨0, 1, fill 0x30483048304830483048304830480cb04848348028582c824c804c8004c80348⟩,
  ⟨0, 2, fill 0x13f213f213f213f213f213f213f204c80b62243a2c90284a482a482801f60780⟩,
  ⟨1, 2, fill 0x23f123f123f123f123f123f123f108c343611439245324414421442305750567⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_491


namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 491 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_491

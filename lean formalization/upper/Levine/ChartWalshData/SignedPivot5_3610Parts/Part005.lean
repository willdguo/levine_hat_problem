import Levine.ChartWalshData.SignedPivot5_3610Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3610 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3610


namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3610 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x181018101610181, 0x660066008601b2, 0x1580158015800d8], 6, ![
    ⟨extendPacket0 0x22002201aa01b4, extendPacket0 0x6622662201a26028⟩,
    ⟨extendPacket0 0x1e001e001400022, extendPacket0 0x1b441b4412046622⟩,
    ⟨extendPacket0 0x1b401b4017901b0, extendPacket0 0x6028602838811850⟩,
    ⟨extendPacket0 0x70007001580048, extendPacket0 0x35003506d907c80⟩,
    ⟨extendPacket0 0xf100f101b40091, extendPacket0 0x5f015f0160285c45⟩,
    ⟨extendPacket0 0x1880188012801c0, extendPacket0 0x678067806ec01b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11101110021004c, extendPacket0 0x120012000c000d, extendPacket0 0x4444444444110078⟩,
      ⟨extendPacket0 0x1670167018b0091, extendPacket0 0x150015000d0010, extendPacket0 0x410a410a00334444⟩,
      ⟨extendPacket0 0x188018801610121, extendPacket0 0x200020000e0014, extendPacket0 0x780078005054411⟩,
      ⟨extendPacket0 0x4a004a001e0095, extendPacket0 0x23002300110015, extendPacket0 0x660066410a002d⟩,
      ⟨extendPacket0 0x3c003c018d004c, extendPacket0 0x2400240016000d, extendPacket0 0x2a802a8002d0000⟩], [
      ⟨0, 1, extendPacket0 0x4476447601c10000⟩,
      ⟨0, 2, extendPacket0 0x2a002a087b40f0⟩,
      ⟨0, 3, extendPacket0 0x491b002a⟩,
      ⟨0, 4, extendPacket0 0x470a470a01eb002f⟩,
      ⟨0, 5, extendPacket0 0x63e063e00000000⟩,
      ⟨1, 2, extendPacket0 0x3020302000004a9⟩,
      ⟨1, 3, extendPacket0 0x14860000⟩,
      ⟨1, 4, extendPacket0 0x3560356102f0000⟩,
      ⟨1, 5, extendPacket0 0x356035600000000⟩,
      ⟨2, 3, extendPacket0 0x514f0051⟩,
      ⟨2, 4, extendPacket0 0x411e411e102f0054⟩,
      ⟨2, 5, extendPacket0 0x1bf01bf00000000⟩,
      ⟨3, 4, extendPacket0 0x40a10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22002200390022, extendPacket0 0x1000100060002, extendPacket0 0x660066002a802222⟩,
      ⟨extendPacket0 0x24002400180004, extendPacket0 0xe000e000a0005, extendPacket0 0x601860182a802828⟩,
      ⟨extendPacket0 0x6000600390026, extendPacket0 0xf000f00060007, extendPacket0 0x618061800000a0a⟩], [
      ⟨0, 1, extendPacket0 0x67806780000007ab⟩,
      ⟨0, 2, extendPacket0 0x24092409000020a0⟩,
      ⟨0, 3, extendPacket0 0x6615661500002423⟩,
      ⟨0, 4, extendPacket0 0x4134413400000000⟩,
      ⟨1, 2, extendPacket0 0x302030200000302⟩,
      ⟨1, 3, extendPacket0 0x12412931⟩,
      ⟨2, 3, extendPacket0 0x3c8e0000⟩,
      ⟨2, 4, extendPacket0 0x4134413400000000⟩,
      ⟨2, 5, extendPacket0 0x6140000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3610


namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3610 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3610 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3610


namespace Levine.ChartWalshPrice.SignedPivot5_3610

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3610 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3610

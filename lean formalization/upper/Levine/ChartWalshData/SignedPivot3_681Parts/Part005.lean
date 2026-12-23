import Levine.ChartWalshData.SignedPivot3_681Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x170013, 0x280055], 5, ![
    ⟨extendPacket1 0x110011, extendPacket1 0x55415541⟩,
    ⟨extendPacket1 0x3a0008, extendPacket1 0x18927f80⟩,
    ⟨extendPacket1 0x400016, extendPacket1 0x26041e0a⟩,
    ⟨extendPacket1 0x280020, extendPacket1 0x7ee00160⟩,
    ⟨extendPacket1 0x7c0064, extendPacket1 0x20885f1c⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110008, extendPacket1 0x10002, extendPacket1 0x14410780⟩,
      ⟨extendPacket1 0x120007, extendPacket1 0xa0005, extendPacket1 0x6600303⟩,
      ⟨extendPacket1 0x3000f, extendPacket1 0xb0007, extendPacket1 0x330483⟩,
      ⟨extendPacket1 0x60008, extendPacket1 0x160002, extendPacket1 0x12120000⟩], [
      ⟨0, 1, extendPacket1 0x14df01a5⟩,
      ⟨0, 2, extendPacket1 0x162207a4⟩,
      ⟨0, 3, extendPacket1 0x2ef0000⟩,
      ⟨0, 4, extendPacket1 0x14060000⟩,
      ⟨1, 2, extendPacket1 0x120286⟩,
      ⟨1, 3, extendPacket1 0x120000⟩,
      ⟨1, 4, extendPacket1 0x120000⟩,
      ⟨2, 3, extendPacket1 0x6010000⟩,
      ⟨2, 4, extendPacket1 0x6010000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x140011, extendPacket1 0x1c0001, extendPacket1 0x50281441⟩,
      ⟨extendPacket1 0x50019, extendPacket1 0x1d0003, extendPacket1 0x2d0a41⟩,
      ⟨extendPacket1 0x510028, extendPacket1 0x5000a, extendPacket1 0x50055280⟩,
      ⟨extendPacket1 0x140027, extendPacket1 0x1c000d, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x14002f, extendPacket1 0x1c000f, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x54e4⟩,
      ⟨0, 2, extendPacket1 0x6604684⟩,
      ⟨0, 3, extendPacket1 0x56a91400⟩,
      ⟨0, 4, extendPacket1 0x548d0000⟩,
      ⟨1, 2, extendPacket1 0x886⟩,
      ⟨1, 3, extendPacket1 0xa00⟩,
      ⟨2, 3, extendPacket1 0x4440000⟩,
      ⟨2, 4, extendPacket1 0x4250000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 681 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 681 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 681 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681

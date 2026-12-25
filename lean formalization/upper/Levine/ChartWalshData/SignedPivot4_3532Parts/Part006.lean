import Levine.ChartWalshData.SignedPivot4_3532Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3532 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3532 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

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

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xf100c6, 0x3a001a], 6, ![
    ⟨extendPacket1 0x340019, extendPacket1 0x78082ac1⟩,
    ⟨extendPacket1 0xa2004a, extendPacket1 0x600618c2⟩,
    ⟨extendPacket1 0x7100e0, extendPacket1 0x54010744⟩,
    ⟨extendPacket1 0x9800f8, extendPacket1 0x799078d0⟩,
    ⟨extendPacket1 0x68005c, extendPacket1 0x7ec006c8⟩,
    ⟨extendPacket1 0xc000c0, extendPacket1 0x7200720⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa2004a, extendPacket1 0x20002, extendPacket1 0x600610c2⟩,
      ⟨extendPacket1 0x450001, extendPacket1 0x5000d, extendPacket1 0x24095500⟩,
      ⟨extendPacket1 0xac005c, extendPacket1 0x90010, extendPacket1 0x19804c8⟩,
      ⟨extendPacket1 0xe0016, extendPacket1 0xb0012, extendPacket1 0x20940a0a⟩,
      ⟨extendPacket1 0x680017, extendPacket1 0x10001f, extendPacket1 0x66004b00⟩,
      ⟨extendPacket1 0x13004a, extendPacket1 0x260002, extendPacket1 0x3030000⟩], [
      ⟨0, 1, extendPacket1 0x28043098⟩,
      ⟨0, 2, extendPacket1 0x74390e12⟩,
      ⟨0, 3, extendPacket1 0x968084c⟩,
      ⟨0, 4, extendPacket1 0x780000c4⟩,
      ⟨0, 5, extendPacket1 0x30030000⟩,
      ⟨1, 2, extendPacket1 0x405b1169⟩,
      ⟨1, 3, extendPacket1 0x2934704c⟩,
      ⟨1, 4, extendPacket1 0x2b0005f⟩,
      ⟨1, 5, extendPacket1 0x205a0000⟩,
      ⟨2, 3, extendPacket1 0x1e004e8⟩,
      ⟨2, 4, extendPacket1 0x16880593⟩,
      ⟨2, 5, extendPacket1 0x10590000⟩,
      ⟨3, 4, extendPacket1 0xb084262⟩,
      ⟨3, 5, extendPacket1 0x3800000⟩,
      ⟨4, 5, extendPacket1 0x3800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x960053, extendPacket1 0x30003, extendPacket1 0x18063003⟩,
      ⟨extendPacket1 0x5c000e, extendPacket1 0x11001e, extendPacket1 0x4c86006⟩,
      ⟨extendPacket1 0x19006a, extendPacket1 0x140026, extendPacket1 0xa411806⟩,
      ⟨extendPacket1 0x66006b, extendPacket1 0x1b002b, extendPacket1 0x6064803⟩,
      ⟨extendPacket1 0x1d0053, extendPacket1 0x2d0003, extendPacket1 0x10890000⟩], [
      ⟨0, 2, extendPacket1 0x10592cea⟩,
      ⟨0, 3, extendPacket1 0x8887a2d⟩,
      ⟨0, 4, extendPacket1 0x12e92462⟩,
      ⟨0, 5, extendPacket1 0x858005f⟩,
      ⟨1, 2, extendPacket1 0x14381260⟩,
      ⟨1, 3, extendPacket1 0x88e0000⟩,
      ⟨1, 4, extendPacket1 0x2b60272⟩,
      ⟨1, 5, extendPacket1 0x104d⟩,
      ⟨2, 3, extendPacket1 0x1801404f⟩,
      ⟨2, 4, extendPacket1 0x12e900c4⟩,
      ⟨2, 5, extendPacket1 0x1059005f⟩,
      ⟨3, 4, extendPacket1 0xe894262⟩,
      ⟨3, 5, extendPacket1 0x888404f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf00019, extendPacket1 0x180001, extendPacket1 0x5502a80⟩,
      ⟨extendPacket1 0x620018, extendPacket1 0x22000c, extendPacket1 0x24242a80⟩,
      ⟨extendPacket1 0xa0019, extendPacket1 0x320001, extendPacket1 0x9240000⟩,
      ⟨extendPacket1 0x40019, extendPacket1 0x390001, extendPacket1 0x28500000⟩], [
      ⟨0, 1, extendPacket1 0x18011260⟩,
      ⟨0, 2, extendPacket1 0x2a70⟩,
      ⟨0, 3, extendPacket1 0x30d33aa6⟩,
      ⟨0, 4, extendPacket1 0x18d10000⟩,
      ⟨0, 5, extendPacket1 0x18010000⟩,
      ⟨1, 2, extendPacket1 0x143802e9⟩,
      ⟨1, 3, extendPacket1 0x1e00000⟩,
      ⟨1, 4, extendPacket1 0x208c0000⟩,
      ⟨2, 3, extendPacket1 0x15080000⟩,
      ⟨2, 4, extendPacket1 0x14380000⟩,
      ⟨2, 5, extendPacket1 0x15080000⟩,
      ⟨3, 4, extendPacket1 0xb080000⟩,
      ⟨3, 5, extendPacket1 0xbd80000⟩,
      ⟨4, 5, extendPacket1 0x1e00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x170065, extendPacket1 0x1f0035, extendPacket1 0x3482828⟩,
      ⟨extendPacket1 0x6c0064, extendPacket1 0x290038, extendPacket1 0x2a82828⟩,
      ⟨extendPacket1 0x9c0065, extendPacket1 0x310035, extendPacket1 0x1e00000⟩], [
      ⟨0, 1, extendPacket1 0x8581260⟩,
      ⟨0, 2, extendPacket1 0x14382e98⟩,
      ⟨0, 3, extendPacket1 0x18013a62⟩,
      ⟨0, 4, extendPacket1 0xc39042c⟩,
      ⟨0, 5, extendPacket1 0x8580272⟩,
      ⟨1, 2, extendPacket1 0x2e9⟩,
      ⟨1, 3, extendPacket1 0x9680000⟩,
      ⟨1, 4, extendPacket1 0x2600000⟩,
      ⟨2, 3, extendPacket1 0x150801e0⟩,
      ⟨2, 4, extendPacket1 0x260009b⟩,
      ⟨2, 5, extendPacket1 0x272⟩,
      ⟨3, 4, extendPacket1 0xce9022d⟩,
      ⟨3, 5, extendPacket1 0x9680124⟩,
      ⟨4, 5, extendPacket1 0x2600000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532

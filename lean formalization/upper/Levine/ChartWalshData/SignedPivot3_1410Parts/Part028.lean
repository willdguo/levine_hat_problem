import Levine.ChartWalshData.SignedPivot3_1410Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x43004f004e0016], 6, ![
    ⟨extendPacket3 0x51001900110075, extendPacket3 0x50112a8155012b49⟩,
    ⟨extendPacket3 0x24007200720072, extendPacket3 0x7b58600260026002⟩,
    ⟨extendPacket3 0x8006400640008, extendPacket3 0x7f807e487e487f80⟩,
    ⟨extendPacket3 0x10005800580034, extendPacket3 0x547ac47ac47b0c⟩,
    ⟨extendPacket3 0x20002000200020, extendPacket3 0x320032003200320⟩,
    ⟨extendPacket3 0x72004800480040, extendPacket3 0x60027a907a900510⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8001900110007, extendPacket3 0x4000100010003, extendPacket3 0x78002a8055004b00⟩,
      ⟨extendPacket3 0x230005000d0008, extendPacket3 0x21001d001d0004, extendPacket3 0x3003280550054b00⟩,
      ⟨extendPacket3 0x7000900010007, extendPacket3 0x23002900290003, extendPacket3 0x4803028505050000⟩], [
      ⟨0, 1, extendPacket3 0x4803000000006b94⟩,
      ⟨0, 2, extendPacket3 0x50023a2340532b12⟩,
      ⟨0, 3, extendPacket3 0x2aaa41720000⟩,
      ⟨0, 4, extendPacket3 0x201f540b0000⟩,
      ⟨0, 5, extendPacket3 0x7088108901210000⟩,
      ⟨1, 2, extendPacket3 0x2802000000006001⟩,
      ⟨1, 5, extendPacket3 0x2802000000000000⟩,
      ⟨2, 3, extendPacket3 0x9514140000⟩,
      ⟨2, 4, extendPacket3 0x85104450000⟩,
      ⟨2, 5, extendPacket3 0x2e404450000⟩,
      ⟨3, 4, extendPacket3 0x4c004c0000⟩,
      ⟨3, 5, extendPacket3 0x4c004c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2c00060007000f, extendPacket3 0x6002e00070007, extendPacket3 0x4c8140a09421441⟩,
      ⟨extendPacket3 0xc0003000a0001, extendPacket3 0x160033001a0029, extendPacket3 0x7f8121209421441⟩,
      ⟨extendPacket3 0x3000c0007000f, extendPacket3 0x31003400070007, extendPacket3 0x330061800000000⟩], [
      ⟨0, 1, extendPacket3 0x139442b6201e0041⟩,
      ⟨0, 2, extendPacket3 0x113c60946b000569⟩,
      ⟨0, 3, extendPacket3 0x222241720041⟩,
      ⟨0, 4, extendPacket3 0x1a8280243020000⟩,
      ⟨0, 5, extendPacket3 0x101c000007c1⟩,
      ⟨1, 2, extendPacket3 0x1221245b40531414⟩,
      ⟨1, 3, extendPacket3 0x205340530000⟩,
      ⟨1, 4, extendPacket3 0x96c201f401f0000⟩,
      ⟨1, 5, extendPacket3 0x2b5009500000000⟩,
      ⟨2, 3, extendPacket3 0x162908501419⟩,
      ⟨2, 4, extendPacket3 0xda01c0908500000⟩,
      ⟨2, 5, extendPacket3 0x9500001704⟩,
      ⟨4, 5, extendPacket3 0x1a8000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4000f00060006, extendPacket3 0x120007002e002a, extendPacket3 0x304810c20c120a14⟩,
      ⟨extendPacket3 0xf000a000b0009, extendPacket3 0x27001a0033002d, extendPacket3 0x304810c20c120a14⟩], [
      ⟨0, 1, extendPacket3 0x504e401e201e0b98⟩,
      ⟨0, 2, extendPacket3 0x70c46c141b1c⟩,
      ⟨0, 3, extendPacket3 0x208a44821084⟩,
      ⟨0, 4, extendPacket3 0x1094208a44160000⟩,
      ⟨0, 5, extendPacket3 0x7088000000940310⟩,
      ⟨1, 2, extendPacket3 0x304f205340530000⟩,
      ⟨1, 3, extendPacket3 0x20534053000d⟩,
      ⟨1, 4, extendPacket3 0x20db201f401f0000⟩,
      ⟨1, 5, extendPacket3 0x604d0000000001b5⟩,
      ⟨2, 3, extendPacket3 0x10500a20000d⟩,
      ⟨2, 4, extendPacket3 0x105008500000⟩,
      ⟨2, 5, extendPacket3 0x2700310⟩,
      ⟨3, 4, extendPacket3 0xd80000⟩,
      ⟨3, 5, extendPacket3 0x2700000⟩,
      ⟨4, 5, extendPacket3 0x940000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xb0023000c0041, extendPacket3 0x35002300340009, extendPacket3 0x891300307805005⟩,
      ⟨extendPacket3 0x24006b0063007c, extendPacket3 0x200030003002c, extendPacket3 0x2850480330030198⟩,
      ⟨extendPacket3 0x7500640075000e, extendPacket3 0x300040005002e, extendPacket3 0xa41780009092094⟩,
      ⟨extendPacket3 0x59002300160075, extendPacket3 0x5002300060001, extendPacket3 0x2a800000140a0909⟩,
      ⟨extendPacket3 0xb002300580034, extendPacket3 0x35002300080008, extendPacket3 0x2a807800⟩], [
      ⟨0, 1, extendPacket3 0x28536ab42417600c⟩,
      ⟨0, 2, extendPacket3 0x1d0a205b4f3526⟩,
      ⟨0, 3, extendPacket3 0x445a093d⟩,
      ⟨0, 4, extendPacket3 0x1d000007140000⟩,
      ⟨0, 5, extendPacket3 0x1d1221052825a2⟩,
      ⟨1, 2, extendPacket3 0x22227220401f01b5⟩,
      ⟨1, 3, extendPacket3 0x6001000d⟩,
      ⟨1, 5, extendPacket3 0x920208a000001b5⟩,
      ⟨2, 3, extendPacket3 0xc81000d⟩,
      ⟨2, 4, extendPacket3 0x888000003510000⟩,
      ⟨2, 5, extendPacket3 0x1a8122100000000⟩,
      ⟨3, 4, extendPacket3 0xd80000⟩,
      ⟨3, 5, extendPacket3 0x2a8000d⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x41002c0064007d, extendPacket3 0x9002400040005, extendPacket3 0x500504c878001089⟩,
      ⟨extendPacket3 0x34001600490046, extendPacket3 0xa00060009000a, extendPacket3 0x7800140a2805120c⟩,
      ⟨extendPacket3 0x65002a002a0049, extendPacket3 0xb000a000a000d, extendPacket3 0x280510c218060285⟩,
      ⟨extendPacket3 0x41002c003b007d, extendPacket3 0x90024000b0005, extendPacket3 0x48030000⟩], [
      ⟨0, 1, extendPacket3 0x785102a8540b0310⟩,
      ⟨0, 2, extendPacket3 0x22222052122c⟩,
      ⟨0, 3, extendPacket3 0x10d8208a004c000d⟩,
      ⟨0, 5, extendPacket3 0x2a800000000⟩,
      ⟨1, 2, extendPacket3 0x262a64441131⟩,
      ⟨1, 3, extendPacket3 0x10942053604d000d⟩,
      ⟨2, 3, extendPacket3 0x105018011084⟩,
      ⟨2, 5, extendPacket3 0x6ec00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410

import Levine.ChartWalshData.SignedPivot3_1145Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x33003300250031, 0x7d007d001a001a], 5, ![
    ⟨extendPacket1 0x1100110079003c, extendPacket1 0x5561556133e10688⟩,
    ⟨extendPacket1 0x3c003c004a004a, extendPacket1 0x688068801a201a2⟩,
    ⟨extendPacket1 0x2a002a00400019, extendPacket1 0x18a218a218442ae1⟩,
    ⟨extendPacket1 0x300030003c0038, extendPacket1 0x170017006887ef0⟩,
    ⟨extendPacket1 0x48004800580040, extendPacket1 0x67c467c467f01844⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110011000a0004, extendPacket1 0x1000100060009, extendPacket1 0x4141414101861860⟩,
      ⟨extendPacket1 0x2a002a000f000a, extendPacket1 0x40004000b0012, extendPacket1 0x8a208a204831860⟩,
      ⟨extendPacket1 0x16001600050004, extendPacket1 0x60006000d0009, extendPacket1 0x1e001e0005050000⟩,
      ⟨extendPacket1 0x70007000a0004, extendPacket1 0x7000700060009, extendPacket1 0x303030300000000⟩,
      ⟨extendPacket1 0x210021000a0004, extendPacket1 0x9000900060009, extendPacket1 0x4411441100000000⟩,
      ⟨extendPacket1 0xc000c000a0004, extendPacket1 0xa000a00060009, extendPacket1 0x78007800000000⟩,
      ⟨extendPacket1 0x1d001d000a0004, extendPacket1 0xb000b00060009, extendPacket1 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket1 0x7fc07fc035f02b1⟩,
      ⟨0, 2, extendPacket1 0x1143114300550cf0⟩,
      ⟨0, 3, extendPacket1 0x545e545e05f61027⟩,
      ⟨0, 4, extendPacket1 0x14480000⟩,
      ⟨1, 2, extendPacket1 0xcb20cb200660aa4⟩,
      ⟨1, 3, extendPacket1 0x33003306321041⟩,
      ⟨2, 3, extendPacket1 0xe800e804d61c2a⟩,
      ⟨2, 4, extendPacket1 0x10631832⟩,
      ⟨3, 4, extendPacket1 0x1041⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1a001a00120019, extendPacket1 0xc000c00120004, extendPacket1 0x19801980660020c1⟩,
      ⟨extendPacket1 0x590059001d001d, extendPacket1 0x1100110019000d, extendPacket1 0x10a410a442091089⟩,
      ⟨extendPacket1 0x74007400450013, extendPacket1 0x12001200090016, extendPacket1 0x210c210c24093003⟩,
      ⟨extendPacket1 0x6500650012006f, extendPacket1 0x13001300120007, extendPacket1 0x2d002d0000004b⟩,
      ⟨extendPacket1 0x73007300120019, extendPacket1 0x15001500120004, extendPacket1 0x2805280500000000⟩], [
      ⟨0, 1, extendPacket1 0x54d054d2044022a⟩,
      ⟨0, 2, extendPacket1 0x1df11df100000066⟩,
      ⟨0, 3, extendPacket1 0x152815282610108f⟩,
      ⟨0, 4, extendPacket1 0x352c352c60010000⟩,
      ⟨1, 2, extendPacket1 0x4b004b000002208⟩,
      ⟨1, 3, extendPacket1 0x483048306011041⟩,
      ⟨1, 4, extendPacket1 0x24d224d240450033⟩,
      ⟨2, 3, extendPacket1 0x864086400001041⟩,
      ⟨2, 4, extendPacket1 0x2835283500003063⟩,
      ⟨3, 4, extendPacket1 0x44081041⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb000b00180017, extendPacket1 0xd000d0014001f, extendPacket1 0x483048333004b00⟩,
      ⟨extendPacket1 0x2d002d00790072, extendPacket1 0x300030001000a, extendPacket1 0x1089108933004b00⟩,
      ⟨extendPacket1 0x26002600180017, extendPacket1 0xe000e0014001f, extendPacket1 0x140a140a00000000⟩], [
      ⟨0, 1, extendPacket1 0x40d040d00000380⟩,
      ⟨0, 2, extendPacket1 0x1003100333780aa4⟩,
      ⟨0, 3, extendPacket1 0x1003100300004023⟩,
      ⟨0, 4, extendPacket1 0x234e0282⟩,
      ⟨1, 2, extendPacket1 0x8e008e00000380⟩,
      ⟨1, 3, extendPacket1 0x8e008e00000000⟩,
      ⟨1, 4, extendPacket1 0x199⟩,
      ⟨2, 3, extendPacket1 0x5004⟩,
      ⟨2, 4, extendPacket1 0x10631832⟩,
      ⟨3, 4, extendPacket1 0x4023⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145

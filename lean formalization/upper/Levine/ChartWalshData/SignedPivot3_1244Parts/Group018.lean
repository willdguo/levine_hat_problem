import Levine.ChartWalshData.SignedPivot3_1244Parts.Group017


namespace Levine.ChartWalshPrice.SignedPivot3_1244

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x72], 6, ![
    ⟨extendPacket1 0x61, extendPacket1 0x4445⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7908⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6742⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x1110⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x1060⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1, extendPacket1 0x11, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x15, extendPacket1 0x55⟩], [
      ⟨0, 1, extendPacket1 0x4172⟩,
      ⟨0, 2, extendPacket1 0x4177⟩,
      ⟨0, 4, extendPacket1 0x4e0⟩,
      ⟨1, 2, extendPacket1 0x4111⟩,
      ⟨1, 3, extendPacket1 0x1141⟩,
      ⟨2, 4, extendPacket1 0x519⟩,
      ⟨3, 4, extendPacket1 0x1141⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x2d00⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x23, extendPacket1 0x2d00⟩], [
      ⟨0, 1, extendPacket1 0x6d90⟩,
      ⟨0, 2, extendPacket1 0x4408⟩,
      ⟨0, 5, extendPacket1 0x4408⟩,
      ⟨1, 2, extendPacket1 0x6913⟩,
      ⟨1, 5, extendPacket1 0x6913⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x35, extendPacket1 0x13, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x3d, extendPacket1 0x17, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x42, extendPacket1 0x18, extendPacket1 0x4242⟩,
      ⟨extendPacket1 0x23, extendPacket1 0x19, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x1b, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x4a, extendPacket1 0x1c, extendPacket1 0x942⟩], [
      ⟨0, 1, extendPacket1 0x4ce3⟩,
      ⟨0, 2, extendPacket1 0x31d⟩,
      ⟨1, 2, extendPacket1 0x5f20⟩,
      ⟨1, 3, extendPacket1 0x7852⟩,
      ⟨2, 3, extendPacket1 0x63⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2a, extendPacket1 0xc, extendPacket1 0x10c2⟩,
      ⟨extendPacket1 0x54, extendPacket1 0x12, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x7a, extendPacket1 0x2c, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x32, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x34, extendPacket1 0x2, extendPacket1 0x7800⟩], [
      ⟨1, 2, extendPacket1 0x1830⟩,
      ⟨1, 3, extendPacket1 0x1830⟩,
      ⟨1, 4, extendPacket1 0x6001⟩,
      ⟨1, 5, extendPacket1 0x8eb⟩,
      ⟨2, 5, extendPacket1 0x1f9⟩,
      ⟨3, 5, extendPacket1 0x63⟩,
      ⟨4, 5, extendPacket1 0x1f9⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x61, extendPacket1 0x1, extendPacket1 0x4444⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x27, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x36, extendPacket1 0x1e0⟩,
      ⟨extendPacket1 0x55, extendPacket1 0x3, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0x486⟩,
      ⟨0, 2, extendPacket1 0x1f9⟩,
      ⟨0, 4, extendPacket1 0x4e0⟩,
      ⟨0, 5, extendPacket1 0x63⟩,
      ⟨1, 2, extendPacket1 0x4111⟩,
      ⟨1, 3, extendPacket1 0x1141⟩,
      ⟨1, 5, extendPacket1 0x4111⟩,
      ⟨2, 4, extendPacket1 0x483⟩,
      ⟨3, 4, extendPacket1 0x1141⟩,
      ⟨4, 5, extendPacket1 0x63⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x69, extendPacket1 0x5, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x5d, extendPacket1 0x7, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x8, extendPacket1 0x4242⟩,
      ⟨extendPacket1 0x16, extendPacket1 0xa, extendPacket1 0xa0a⟩], [
      ⟨0, 1, extendPacket1 0x4d79⟩,
      ⟨0, 2, extendPacket1 0x4172⟩,
      ⟨0, 3, extendPacket1 0x40e8⟩,
      ⟨1, 2, extendPacket1 0xc0b⟩,
      ⟨1, 3, extendPacket1 0x8eb⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x43, extendPacket1 0x9, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x4b, extendPacket1 0xd, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0xe, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x68, extendPacket1 0x14, extendPacket1 0x2a80⟩], [
      ⟨0, 1, extendPacket1 0xdf2⟩,
      ⟨0, 2, extendPacket1 0x4209⟩,
      ⟨1, 2, extendPacket1 0x4592⟩,
      ⟨1, 3, extendPacket1 0x2861⟩,
      ⟨1, 4, extendPacket1 0x2802⟩,
      ⟨2, 3, extendPacket1 0x282⟩,
      ⟨2, 4, extendPacket1 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2b, extendPacket1 0x1d, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x31, extendPacket1 0x21, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x39, extendPacket1 0x25, extendPacket1 0x2805⟩], [
      ⟨0, 1, extendPacket1 0x63⟩,
      ⟨0, 2, extendPacket1 0x5⟩,
      ⟨0, 4, extendPacket1 0x40e8⟩,
      ⟨1, 2, extendPacket1 0x5033⟩,
      ⟨1, 3, extendPacket1 0x6913⟩,
      ⟨1, 4, extendPacket1 0x3920⟩,
      ⟨1, 5, extendPacket1 0x7852⟩,
      ⟨3, 4, extendPacket1 0x1141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1244

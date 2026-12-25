import Levine.ChartWalshData.SignedPivot5_1575Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_1575

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x2f], 8, ![
    ⟨extendPacket1 0x1f1, extendPacket1 0x2201⟩,
    ⟨extendPacket1 0xb2, extendPacket1 0x6402⟩,
    ⟨extendPacket1 0x124, extendPacket1 0xc08⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x7610⟩,
    ⟨extendPacket1 0x68, extendPacket1 0x7ec0⟩,
    ⟨extendPacket1 0x100, extendPacket1 0x7420⟩,
    ⟨extendPacket1 0x1c0, extendPacket1 0x7700⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa2, extendPacket1 0xa, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x134, extendPacket1 0xc, extendPacket1 0xc0c⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x27, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x1f8, extendPacket1 0x38, extendPacket1 0x8c4⟩,
      ⟨extendPacket1 0x6e, extendPacket1 0x3e, extendPacket1 0x6006⟩], [
      ⟨0, 2, extendPacket1 0x57a⟩,
      ⟨0, 5, extendPacket1 0xc0⟩,
      ⟨1, 2, extendPacket1 0x657b⟩,
      ⟨1, 4, extendPacket1 0x662a⟩,
      ⟨1, 5, extendPacket1 0x66ea⟩,
      ⟨2, 3, extendPacket1 0x57a⟩,
      ⟨2, 4, extendPacket1 0xe63⟩,
      ⟨2, 5, extendPacket1 0xbd9⟩,
      ⟨3, 5, extendPacket1 0xc0⟩,
      ⟨4, 5, extendPacket1 0xc0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x71, extendPacket1 0x11, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x16, extendPacket1 0x1212⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x2f, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x5a, extendPacket1 0x6600⟩], [
      ⟨0, 1, extendPacket1 0x4223⟩,
      ⟨0, 2, extendPacket1 0x2173⟩,
      ⟨0, 3, extendPacket1 0x2173⟩,
      ⟨0, 4, extendPacket1 0x175b⟩,
      ⟨0, 5, extendPacket1 0x62b⟩,
      ⟨0, 6, extendPacket1 0x2758⟩,
      ⟨1, 3, extendPacket1 0x657b⟩,
      ⟨1, 4, extendPacket1 0x2173⟩,
      ⟨1, 5, extendPacket1 0x2222⟩,
      ⟨1, 6, extendPacket1 0x4408⟩,
      ⟨2, 4, extendPacket1 0x351⟩,
      ⟨3, 4, extendPacket1 0x1221⟩,
      ⟨4, 5, extendPacket1 0x1221⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x67, extendPacket1 0x7, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0xc3, extendPacket1 0x13, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x68, extendPacket1 0x20, extendPacket1 0x7800⟩], [
      ⟨0, 1, extendPacket1 0x4408⟩,
      ⟨0, 2, extendPacket1 0x2c41⟩,
      ⟨0, 4, extendPacket1 0x1221⟩,
      ⟨0, 5, extendPacket1 0x2222⟩,
      ⟨1, 2, extendPacket1 0x6d33⟩,
      ⟨1, 4, extendPacket1 0x3003⟩,
      ⟨1, 5, extendPacket1 0x4408⟩,
      ⟨2, 5, extendPacket1 0xd32⟩,
      ⟨4, 5, extendPacket1 0x1221⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x132, extendPacket1 0x12, extendPacket1 0x1212⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x43, extendPacket1 0x1221⟩,
      ⟨extendPacket1 0x1c3, extendPacket1 0x53, extendPacket1 0x33⟩], [
      ⟨0, 1, extendPacket1 0x2222⟩,
      ⟨0, 4, extendPacket1 0x175b⟩,
      ⟨0, 6, extendPacket1 0x2758⟩,
      ⟨1, 4, extendPacket1 0x1221⟩,
      ⟨1, 6, extendPacket1 0x3003⟩,
      ⟨4, 6, extendPacket1 0x1170⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1575

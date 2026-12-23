import Levine.ChartWalshData.SignedPivot4_1220Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_1220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xe9], 7, ![
    ⟨extendPacket2 0x72, extendPacket2 0x6022⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x6228⟩,
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1c10⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x640⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x6580⟩], [
    ⟨16, [
      ⟨extendPacket2 0x21, extendPacket2 0xc, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x1b, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x21, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x29, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x3e, extendPacket2 0x2805⟩], [
      ⟨0, 1, extendPacket2 0x22c2⟩,
      ⟨0, 2, extendPacket2 0x7010⟩,
      ⟨0, 3, extendPacket2 0x6001⟩,
      ⟨0, 4, extendPacket2 0x2c4b⟩,
      ⟨0, 5, extendPacket2 0x4612⟩,
      ⟨1, 2, extendPacket2 0x1011⟩,
      ⟨1, 3, extendPacket2 0x262⟩,
      ⟨2, 4, extendPacket2 0x1801⟩,
      ⟨2, 5, extendPacket2 0x1011⟩,
      ⟨3, 5, extendPacket2 0x248⟩,
      ⟨4, 5, extendPacket2 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x23, extendPacket2 0x25, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x32, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x88, extendPacket2 0x40, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x2c, extendPacket2 0x42, extendPacket2 0x2a8⟩], [
      ⟨0, 2, extendPacket2 0x3460⟩,
      ⟨0, 4, extendPacket2 0x40a1⟩,
      ⟨0, 5, extendPacket2 0x2639⟩,
      ⟨0, 6, extendPacket2 0x2121⟩,
      ⟨1, 2, extendPacket2 0x55e0⟩,
      ⟨1, 4, extendPacket2 0x248⟩,
      ⟨1, 5, extendPacket2 0x699⟩,
      ⟨1, 6, extendPacket2 0x3c9⟩,
      ⟨2, 4, extendPacket2 0x14c0⟩,
      ⟨2, 5, extendPacket2 0x5782⟩,
      ⟨2, 6, extendPacket2 0x410a⟩,
      ⟨4, 5, extendPacket2 0x1688⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x4, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x13, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x27, extendPacket2 0x17, extendPacket2 0x4b00⟩], [
      ⟨0, 2, extendPacket2 0x55e0⟩,
      ⟨0, 4, extendPacket2 0x40a1⟩,
      ⟨1, 2, extendPacket2 0x55e0⟩,
      ⟨1, 4, extendPacket2 0x262⟩,
      ⟨2, 4, extendPacket2 0x1980⟩,
      ⟨2, 5, extendPacket2 0x1688⟩,
      ⟨4, 5, extendPacket2 0x1688⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x14, extendPacket2 0x3a, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x46, extendPacket2 0x5028⟩], [
      ⟨0, 2, extendPacket2 0x20a0⟩,
      ⟨0, 4, extendPacket2 0x40a1⟩,
      ⟨1, 2, extendPacket2 0x248⟩,
      ⟨1, 3, extendPacket2 0x2a⟩,
      ⟨1, 4, extendPacket2 0x248⟩,
      ⟨1, 5, extendPacket2 0x2a⟩,
      ⟨1, 6, extendPacket2 0x2a⟩,
      ⟨2, 3, extendPacket2 0x509a⟩,
      ⟨2, 4, extendPacket2 0x14c0⟩,
      ⟨2, 5, extendPacket2 0x4612⟩,
      ⟨2, 6, extendPacket2 0x7010⟩,
      ⟨4, 5, extendPacket2 0x1688⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1220

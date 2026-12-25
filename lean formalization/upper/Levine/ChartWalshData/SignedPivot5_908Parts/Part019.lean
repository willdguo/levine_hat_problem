import Levine.ChartWalshData.SignedPivot5_908Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x1b6, 0x1b8], 7, ![
    ⟨extendPacket1 0x71, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0x5a, extendPacket1 0x18a2⟩,
    ⟨extendPacket1 0x110, extendPacket1 0x2a04⟩,
    ⟨extendPacket1 0x6c, extendPacket1 0x6a8⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x3e40⟩,
    ⟨extendPacket1 0x120, extendPacket1 0x2a10⟩,
    ⟨extendPacket1 0x1c0, extendPacket1 0x3f00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x47, extendPacket1 0xb, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x2e, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0x1c1, extendPacket1 0x35, extendPacket1 0x2850⟩,
      ⟨extendPacket1 0x1c0, extendPacket1 0x40, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x31, extendPacket1 0x51, extendPacket1 0x4141⟩], [
      ⟨0, 1, extendPacket1 0x497d⟩,
      ⟨0, 2, extendPacket1 0x3602⟩,
      ⟨0, 3, extendPacket1 0x402b⟩,
      ⟨0, 4, extendPacket1 0x4001⟩,
      ⟨0, 5, extendPacket1 0x35c⟩,
      ⟨0, 6, extendPacket1 0x435d⟩,
      ⟨1, 2, extendPacket1 0xa20⟩,
      ⟨1, 3, extendPacket1 0x1815⟩,
      ⟨1, 5, extendPacket1 0x1815⟩,
      ⟨1, 6, extendPacket1 0x1815⟩,
      ⟨2, 3, extendPacket1 0x2a⟩,
      ⟨2, 4, extendPacket1 0x2d4b⟩,
      ⟨2, 5, extendPacket1 0x2802⟩,
      ⟨2, 6, extendPacket1 0x2802⟩,
      ⟨3, 5, extendPacket1 0x35c⟩,
      ⟨4, 5, extendPacket1 0x35c⟩,
      ⟨4, 6, extendPacket1 0x35c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x5a, extendPacket1 0x2, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0x8, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x17c, extendPacket1 0xc, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x17a, extendPacket1 0x22, extendPacket1 0x2222⟩], [
      ⟨1, 2, extendPacket1 0x2828⟩,
      ⟨1, 3, extendPacket1 0xa80⟩,
      ⟨1, 5, extendPacket1 0x2a⟩,
      ⟨2, 3, extendPacket1 0x2208⟩,
      ⟨2, 5, extendPacket1 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1c7, extendPacket1 0x1b, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x41, extendPacket1 0x25, extendPacket1 0x1414⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x27, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x2d, extendPacket1 0x2d, extendPacket1 0x2d⟩], [
      ⟨0, 1, extendPacket1 0x1169⟩,
      ⟨0, 2, extendPacket1 0x140a⟩,
      ⟨0, 3, extendPacket1 0x563⟩,
      ⟨0, 4, extendPacket1 0x140a⟩,
      ⟨0, 5, extendPacket1 0x140a⟩,
      ⟨1, 2, extendPacket1 0x2a⟩,
      ⟨1, 3, extendPacket1 0x1e2a⟩,
      ⟨1, 4, extendPacket1 0x2a⟩,
      ⟨1, 5, extendPacket1 0x376⟩,
      ⟨2, 3, extendPacket1 0x97c⟩,
      ⟨3, 4, extendPacket1 0x2a⟩,
      ⟨3, 5, extendPacket1 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2b, extendPacket1 0x3, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x9, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x36, extendPacket1 0xa, extendPacket1 0x140a⟩], [
      ⟨0, 1, extendPacket1 0x1143⟩,
      ⟨0, 3, extendPacket1 0x549⟩,
      ⟨1, 3, extendPacket1 0x8a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_908

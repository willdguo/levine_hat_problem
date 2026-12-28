import Levine.ChartWalshData.SignedPivot4_1813Parts.Part056

namespace Levine.ChartWalshPrice.SignedPivot4_1813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 1 0

def packet10 : Section.Packet :=
  ⟨1, masks 8 1 [0xf500f5, 0x9b0099], 6, ![
    ⟨extendPacket10 0x71005a, extendPacket10 0x50011cc2⟩,
    ⟨extendPacket10 0x520071, extendPacket10 0x63425001⟩,
    ⟨extendPacket10 0x900090, extendPacket10 0x62046204⟩,
    ⟨extendPacket10 0x240024, extendPacket10 0x78087808⟩,
    ⟨extendPacket10 0x600060, extendPacket10 0x5500550⟩,
    ⟨extendPacket10 0xc800c8, extendPacket10 0x18a018a0⟩], [
    ⟨16, [
      ⟨extendPacket10 0x7000f, extendPacket10 0xb000b, extendPacket10 0xa0a140a⟩,
      ⟨extendPacket10 0xb400b4, extendPacket10 0xc000c, extendPacket10 0x120c120c⟩,
      ⟨extendPacket10 0xa0002, extendPacket10 0x260025, extendPacket10 0x18060606⟩], [
      ⟨0, 1, extendPacket10 0x2065c1e⟩,
      ⟨0, 2, extendPacket10 0x7e16⟩,
      ⟨0, 3, extendPacket10 0x828241e⟩,
      ⟨0, 5, extendPacket10 0x412⟩,
      ⟨1, 2, extendPacket10 0x2060000⟩,
      ⟨1, 3, extendPacket10 0x122f082a⟩,
      ⟨1, 5, extendPacket10 0x2060000⟩,
      ⟨2, 3, extendPacket10 0xa2e0a2e⟩,
      ⟨2, 5, extendPacket10 0x2060204⟩,
      ⟨3, 5, extendPacket10 0x18010000⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x110011, extendPacket10 0x110012, extendPacket10 0x11114411⟩,
      ⟨extendPacket10 0x16001e, extendPacket10 0x1a0019, extendPacket10 0x12124092⟩,
      ⟨extendPacket10 0x23002b, extendPacket10 0x30003, extendPacket10 0x3030483⟩], [
      ⟨0, 1, extendPacket10 0x425b10db⟩,
      ⟨0, 2, extendPacket10 0x6001⟩,
      ⟨0, 3, extendPacket10 0x502630d7⟩,
      ⟨0, 4, extendPacket10 0x405d149b⟩,
      ⟨1, 3, extendPacket10 0x52725026⟩,
      ⟨1, 4, extendPacket10 0x431b1079⟩,
      ⟨3, 4, extendPacket10 0x520052⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1813

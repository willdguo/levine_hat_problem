import Levine.ChartWalshData.SignedPivot4_1888Parts.Part056

namespace Levine.ChartWalshPrice.SignedPivot4_1888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [0xaa], 7, ![
    ⟨extendPacket10 0xf1, extendPacket10 0x2421⟩,
    ⟨extendPacket10 0xa4, extendPacket10 0x1c08⟩,
    ⟨extendPacket10 0x92, extendPacket10 0x262⟩,
    ⟨extendPacket10 0x10, extendPacket10 0x4⟩,
    ⟨extendPacket10 0xa0, extendPacket10 0x6470⟩,
    ⟨extendPacket10 0x40, extendPacket10 0x1500⟩,
    ⟨extendPacket10 0xc8, extendPacket10 0xe80⟩], [
    ⟨16, [
      ⟨extendPacket10 0x4, extendPacket10 0x12, extendPacket10 0x2828⟩,
      ⟨extendPacket10 0xb1, extendPacket10 0x21, extendPacket10 0x2121⟩,
      ⟨extendPacket10 0x15, extendPacket10 0x23, extendPacket10 0x909⟩], [
      ⟨0, 1, extendPacket10 0x3c3b⟩,
      ⟨0, 4, extendPacket10 0x2022⟩,
      ⟨0, 5, extendPacket10 0x3480⟩,
      ⟨1, 4, extendPacket10 0x888⟩,
      ⟨1, 5, extendPacket10 0x599⟩,
      ⟨2, 5, extendPacket10 0x2b1⟩,
      ⟨5, 6, extendPacket10 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x5, extendPacket10 0x2b, extendPacket10 0x2409⟩,
      ⟨extendPacket10 0x11, extendPacket10 0x31, extendPacket10 0x1441⟩,
      ⟨extendPacket10 0x1f, extendPacket10 0x4f, extendPacket10 0x3048⟩], [
      ⟨0, 1, extendPacket10 0x1491⟩,
      ⟨0, 2, extendPacket10 0x2070⟩,
      ⟨0, 3, extendPacket10 0x33⟩,
      ⟨0, 4, extendPacket10 0x61⟩,
      ⟨0, 5, extendPacket10 0x3480⟩,
      ⟨0, 6, extendPacket10 0x2022⟩,
      ⟨1, 2, extendPacket10 0x1169⟩,
      ⟨1, 3, extendPacket10 0x1491⟩,
      ⟨1, 4, extendPacket10 0x14a2⟩,
      ⟨1, 5, extendPacket10 0x1c19⟩,
      ⟨1, 6, extendPacket10 0x1108⟩,
      ⟨2, 3, extendPacket10 0x61⟩,
      ⟨2, 4, extendPacket10 0x61⟩,
      ⟨2, 5, extendPacket10 0x2d0⟩,
      ⟨2, 6, extendPacket10 0x61⟩,
      ⟨5, 6, extendPacket10 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x14, extendPacket10 0x1a, extendPacket10 0x3048⟩,
      ⟨extendPacket10 0xf, extendPacket10 0x47, extendPacket10 0x3048⟩], [
      ⟨0, 1, extendPacket10 0x1108⟩,
      ⟨0, 2, extendPacket10 0x2070⟩,
      ⟨0, 3, extendPacket10 0x2022⟩,
      ⟨0, 4, extendPacket10 0x2022⟩,
      ⟨0, 6, extendPacket10 0x2022⟩,
      ⟨1, 2, extendPacket10 0x1108⟩,
      ⟨1, 3, extendPacket10 0x1108⟩,
      ⟨1, 4, extendPacket10 0x1108⟩,
      ⟨1, 6, extendPacket10 0x1108⟩,
      ⟨2, 3, extendPacket10 0x61⟩,
      ⟨2, 4, extendPacket10 0x61⟩,
      ⟨2, 6, extendPacket10 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x1, extendPacket10 0x39, extendPacket10 0x5500⟩,
      ⟨extendPacket10 0x1e, extendPacket10 0x76, extendPacket10 0x410a⟩,
      ⟨extendPacket10 0x36, extendPacket10 0x6, extendPacket10 0x140a⟩], [
      ⟨0, 2, extendPacket10 0x5f8⟩,
      ⟨0, 3, extendPacket10 0x5aa⟩,
      ⟨0, 4, extendPacket10 0x45e8⟩,
      ⟨0, 5, extendPacket10 0x1108⟩,
      ⟨1, 2, extendPacket10 0x1620⟩,
      ⟨1, 3, extendPacket10 0x1491⟩,
      ⟨1, 4, extendPacket10 0x512b⟩,
      ⟨1, 5, extendPacket10 0x1108⟩,
      ⟨1, 6, extendPacket10 0x71b⟩,
      ⟨2, 4, extendPacket10 0x4023⟩,
      ⟨2, 5, extendPacket10 0x71b⟩,
      ⟨2, 6, extendPacket10 0x33⟩,
      ⟨3, 4, extendPacket10 0x4023⟩,
      ⟨3, 5, extendPacket10 0x599⟩,
      ⟨4, 6, extendPacket10 0x4023⟩,
      ⟨5, 6, extendPacket10 0x71b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1888

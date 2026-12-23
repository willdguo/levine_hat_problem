import Levine.ChartWalshData.SignedPivot3_486Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot3_486

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x27, 0x2b], 5, ![
    ⟨extendPacket1 0x31, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0x62, extendPacket1 0x4d62⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x2a44⟩,
    ⟨extendPacket1 0x7c, extendPacket1 0x2ce8⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x2a50⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22, extendPacket1 0x6, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x7, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0xa, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0xb, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x15c⟩,
      ⟨0, 2, extendPacket1 0x4249⟩,
      ⟨0, 3, extendPacket1 0x483⟩,
      ⟨1, 2, extendPacket1 0x254b⟩,
      ⟨1, 3, extendPacket1 0x6143⟩,
      ⟨2, 3, extendPacket1 0x2042⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_486

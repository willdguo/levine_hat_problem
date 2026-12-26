import Levine.ChartWalshData.SignedPivot4_472Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x24], 7, ![
    ⟨extendPacket5 0x51, extendPacket5 0x5401⟩,
    ⟨extendPacket5 0x92, extendPacket5 0x5622⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0xa4, extendPacket5 0x4808⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x3110⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x3040⟩], [
    ⟨16, [
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x36, extendPacket5 0x12, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x5058⟩,
      ⟨0, 2, extendPacket5 0x5058⟩,
      ⟨0, 4, extendPacket5 0x1450⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 4, extendPacket5 0x4a81⟩,
      ⟨2, 4, extendPacket5 0x4803⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x18, extendPacket5 0xc, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x3e, extendPacket5 0x16, extendPacket5 0x6180⟩], [
      ⟨0, 3, extendPacket5 0x4408⟩,
      ⟨1, 2, extendPacket5 0x29c8⟩,
      ⟨1, 3, extendPacket5 0x601⟩,
      ⟨1, 4, extendPacket5 0x4a81⟩,
      ⟨2, 3, extendPacket5 0x23c2⟩,
      ⟨2, 4, extendPacket5 0x23c2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_472

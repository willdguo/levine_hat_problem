import Levine.ChartWalshData.SignedPivot4_472Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x920064, 0xfc0078], 3, ![
    ⟨extendPacket3 0x10001, extendPacket3 0x55555555⟩,
    ⟨extendPacket3 0x4500d7, extendPacket3 0x2c7d7a5f⟩,
    ⟨extendPacket3 0xfc0061, extendPacket3 0x36dc5435⟩], [
    ⟨8, [
      ⟨extendPacket3 0x450001, extendPacket3 0x20001, extendPacket3 0x28281111⟩,
      ⟨extendPacket3 0x4400b7, extendPacket3 0x30007, extendPacket3 0x28281111⟩], [
      ⟨0, 1, extendPacket3 0x18ea0531⟩,
      ⟨0, 2, extendPacket3 0x20612151⟩,
      ⟨1, 2, extendPacket3 0x114315c0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_472

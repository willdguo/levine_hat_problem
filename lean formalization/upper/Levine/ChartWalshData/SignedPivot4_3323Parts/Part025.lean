import Levine.ChartWalshData.SignedPivot4_3323Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xd2, 0x24], 6, ![
    ⟨extendPacket2 0x91, extendPacket2 0x641⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x42, extendPacket2 0x6062⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x7e08⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x610⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x5504⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x2, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x29, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x2b, extendPacket2 0x285⟩], [
      ⟨0, 1, extendPacket2 0x49d⟩,
      ⟨0, 3, extendPacket2 0x604⟩,
      ⟨0, 5, extendPacket2 0x780⟩,
      ⟨1, 3, extendPacket2 0x184⟩,
      ⟨1, 5, extendPacket2 0x184⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1, extendPacket2 0x31, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x33, extendPacket2 0x55⟩], [
      ⟨0, 1, extendPacket2 0x647⟩,
      ⟨0, 4, extendPacket2 0x604⟩,
      ⟨1, 4, extendPacket2 0x31d⟩,
      ⟨1, 5, extendPacket2 0x604⟩,
      ⟨4, 5, extendPacket2 0x780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323

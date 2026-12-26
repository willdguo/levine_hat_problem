import Levine.ChartWalshData.SignedPivot4_633Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_633

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x8e], 3, ![
    ⟨extendPacket2 0x1, extendPacket2 0x5555⟩,
    ⟨extendPacket2 0x6, extendPacket2 0x1e1e⟩,
    ⟨extendPacket2 0xa, extendPacket2 0x19e6⟩], [
    ⟨16, [
      ⟨extendPacket2 0x7, extendPacket2 0x3, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x4, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x6, extendPacket2 0x2a8⟩], [
      ⟨0, 1, extendPacket2 0x332a⟩,
      ⟨0, 2, extendPacket2 0x1c08⟩,
      ⟨1, 2, extendPacket2 0x1fab⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb, extendPacket2 0x5, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x7, extendPacket2 0x40a1⟩], [
      ⟨0, 1, extendPacket2 0x7921⟩,
      ⟨0, 2, extendPacket2 0x1c08⟩,
      ⟨1, 2, extendPacket2 0x35a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_633

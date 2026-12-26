import Levine.ChartWalshData.SignedPivot4_704Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_704

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xe], 3, ![
    ⟨extendPacket4 0x1, extendPacket4 0x5555⟩,
    ⟨extendPacket4 0x6, extendPacket4 0x1e1e⟩,
    ⟨extendPacket4 0xa, extendPacket4 0x19e6⟩], [
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x3, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x4, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x6, extendPacket4 0x2a8⟩], [
      ⟨0, 1, extendPacket4 0x3b28⟩,
      ⟨0, 2, extendPacket4 0x140a⟩,
      ⟨1, 2, extendPacket4 0x3fab⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x5, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x7, extendPacket4 0x40a1⟩], [
      ⟨0, 1, extendPacket4 0x5123⟩,
      ⟨0, 2, extendPacket4 0x140a⟩,
      ⟨1, 2, extendPacket4 0x35a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_704

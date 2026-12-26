import Levine.ChartWalshData.SignedPivot5_757Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot5_757

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 9 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 9 0 [0x3e], 3, ![
    ⟨extendPacket6 0x1, extendPacket6 0x5555⟩,
    ⟨extendPacket6 0x187, extendPacket6 0x3d4b⟩,
    ⟨extendPacket6 0x1ca, extendPacket6 0x6ea6⟩], [
    ⟨8, [
      ⟨extendPacket6 0x1ca, extendPacket6 0x4, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x1cb, extendPacket6 0x5, extendPacket6 0x3030⟩,
      ⟨extendPacket6 0x4d, extendPacket6 0x6, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x4c, extendPacket6 0x7, extendPacket6 0x4b0⟩], [
      ⟨0, 1, extendPacket6 0x5096⟩,
      ⟨0, 2, extendPacket6 0x25c3⟩,
      ⟨1, 2, extendPacket6 0x775⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1, extendPacket6 0x1, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0x187, extendPacket6 0x2, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x186, extendPacket6 0x3, extendPacket6 0x6018⟩], [
      ⟨0, 1, extendPacket6 0x681d⟩,
      ⟨0, 2, extendPacket6 0x1d48⟩,
      ⟨1, 2, extendPacket6 0x1554⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_757

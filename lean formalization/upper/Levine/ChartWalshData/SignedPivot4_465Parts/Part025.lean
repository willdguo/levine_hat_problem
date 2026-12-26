import Levine.ChartWalshData.SignedPivot4_465Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x1200a2, 0xb5001d], 3, ![
    ⟨extendPacket2 0x50005, extendPacket2 0x2d2d2d2d⟩,
    ⟨extendPacket2 0x6c006e, extendPacket2 0x69860fe⟩,
    ⟨extendPacket2 0xd000c, extendPacket2 0x52ad07f8⟩], [
    ⟨16, [
      ⟨extendPacket2 0x50005, extendPacket2 0x10001, extendPacket2 0x2d002805⟩,
      ⟨extendPacket2 0x80009, extendPacket2 0x50005, extendPacket2 0x2d002805⟩], [
      ⟨0, 1, extendPacket2 0x108916a0⟩,
      ⟨0, 2, extendPacket2 0x29c838a3⟩,
      ⟨1, 2, extendPacket2 0x5490425⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x69006e, extendPacket2 0x30002, extendPacket2 0x2a806006⟩,
      ⟨extendPacket2 0xd0062, extendPacket2 0x40006, extendPacket2 0x52806006⟩,
      ⟨extendPacket2 0x64006e, extendPacket2 0x70002, extendPacket2 0x78000000⟩], [
      ⟨0, 1, extendPacket2 0x120b16a0⟩,
      ⟨0, 2, extendPacket2 0x7cda20a2⟩,
      ⟨1, 2, extendPacket2 0x57c94c26⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_465

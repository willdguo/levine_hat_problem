import Levine.ChartWalshData.SignedPivot5_894Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_894

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0x1320032], 3, ![
    ⟨extendPacket3 0x4c004c, extendPacket3 0x6b806b8⟩,
    ⟨extendPacket3 0xa200a2, extendPacket3 0x72767276⟩,
    ⟨extendPacket3 0x340034, extendPacket3 0x786c786c⟩], [
    ⟨16, [
      ⟨extendPacket3 0x4c004c, extendPacket3 0x10001, extendPacket3 0x2a802a8⟩,
      ⟨extendPacket3 0x960096, extendPacket3 0x60006, extendPacket3 0xa0a0a0a⟩,
      ⟨extendPacket3 0xda00da, extendPacket3 0x70007, extendPacket3 0x8a208a2⟩], [
      ⟨0, 1, extendPacket3 0x2820282⟩,
      ⟨0, 2, extendPacket3 0x8880888⟩,
      ⟨1, 2, extendPacket3 0x2a802a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xa200a2, extendPacket3 0x20002, extendPacket3 0x22222222⟩,
      ⟨extendPacket3 0xee00ee, extendPacket3 0x30003, extendPacket3 0x208a208a⟩,
      ⟨extendPacket3 0x340034, extendPacket3 0x40004, extendPacket3 0x28282828⟩,
      ⟨extendPacket3 0x780078, extendPacket3 0x50005, extendPacket3 0x2a802a80⟩], [
      ⟨0, 1, extendPacket3 0x2820282⟩,
      ⟨0, 2, extendPacket3 0x8880888⟩,
      ⟨1, 2, extendPacket3 0x2a802a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_894

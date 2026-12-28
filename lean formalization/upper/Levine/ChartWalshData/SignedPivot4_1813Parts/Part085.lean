import Levine.ChartWalshData.SignedPivot4_1813Parts.Part084

namespace Levine.ChartWalshPrice.SignedPivot4_1813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket17 := widen 8 0 0

def packet17 : Section.Packet :=
  ⟨0, masks 8 0 [0x63], 3, ![
    ⟨extendPacket17 0x3, extendPacket17 0x3333⟩,
    ⟨extendPacket17 0x4, extendPacket17 0x7878⟩,
    ⟨extendPacket17 0x8, extendPacket17 0x7f80⟩], [
    ⟨16, [
      ⟨extendPacket17 0x7, extendPacket17 0x3, extendPacket17 0x4b00⟩,
      ⟨extendPacket17 0x8, extendPacket17 0x4, extendPacket17 0x780⟩,
      ⟨extendPacket17 0xb, extendPacket17 0x5, extendPacket17 0x4c80⟩], [
      ⟨0, 1, extendPacket17 0x2a80⟩,
      ⟨0, 2, extendPacket17 0x2fd0⟩,
      ⟨1, 2, extendPacket17 0x6912⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0xc, extendPacket17 0x6, extendPacket17 0x4c8⟩,
      ⟨extendPacket17 0xf, extendPacket17 0x7, extendPacket17 0x4c8⟩], [
      ⟨0, 1, extendPacket17 0x19c8⟩,
      ⟨0, 2, extendPacket17 0x1c98⟩,
      ⟨1, 2, extendPacket17 0x1112⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0x3, extendPacket17 0x1, extendPacket17 0x3030⟩,
      ⟨extendPacket17 0x4, extendPacket17 0x2, extendPacket17 0x3030⟩], [
      ⟨0, 1, extendPacket17 0x5630⟩,
      ⟨0, 2, extendPacket17 0x6028⟩,
      ⟨1, 2, extendPacket17 0x2221⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1813

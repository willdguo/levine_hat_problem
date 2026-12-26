import Levine.ChartWalshData.SignedPivot5_1283Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0xdb00e5], 3, ![
    ⟨extendPacket3 0x30002, extendPacket3 0x33336666⟩,
    ⟨extendPacket3 0x4100d8, extendPacket3 0x550578d4⟩,
    ⟨extendPacket3 0x810017, extendPacket3 0x52554b4f⟩], [
    ⟨16, [
      ⟨extendPacket3 0x30017, extendPacket3 0x10004, extendPacket3 0x30030909⟩,
      ⟨extendPacket3 0x410015, extendPacket3 0x20005, extendPacket3 0x50050909⟩,
      ⟨extendPacket3 0x420017, extendPacket3 0x30004, extendPacket3 0x60060000⟩], [
      ⟨0, 1, extendPacket3 0x324e4b00⟩,
      ⟨0, 2, extendPacket3 0x45897119⟩,
      ⟨1, 2, extendPacket3 0x23896600⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x8100cf, extendPacket3 0x40006, extendPacket3 0x50051111⟩,
      ⟨extendPacket3 0x8200cd, extendPacket3 0x50007, extendPacket3 0x60061111⟩,
      ⟨extendPacket3 0xc300cf, extendPacket3 0x70006, extendPacket3 0x30030000⟩], [
      ⟨0, 1, extendPacket3 0x324e5a18⟩,
      ⟨0, 2, extendPacket3 0x45897991⟩,
      ⟨1, 2, extendPacket3 0x23896600⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1283

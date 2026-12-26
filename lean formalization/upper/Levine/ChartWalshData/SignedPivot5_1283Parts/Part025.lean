import Levine.ChartWalshData.SignedPivot5_1283Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x15200d7], 3, ![
    ⟨extendPacket2 0x10003, extendPacket2 0x55553333⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x120011, extendPacket2 0x66625551⟩], [
    ⟨16, [
      ⟨extendPacket2 0x120011, extendPacket2 0x40004, extendPacket2 0x60605500⟩,
      ⟨extendPacket2 0x130012, extendPacket2 0x50005, extendPacket2 0x21214422⟩,
      ⟨extendPacket2 0x1a001a, extendPacket2 0x60007, extendPacket2 0x1e01122⟩,
      ⟨extendPacket2 0x1b0011, extendPacket2 0x70004, extendPacket2 0x40a10000⟩], [
      ⟨0, 1, extendPacket2 0x4589507a⟩,
      ⟨0, 2, extendPacket2 0x25882588⟩,
      ⟨1, 2, extendPacket2 0x54c2134⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x10003, extendPacket2 0x10001, extendPacket2 0x50051122⟩,
      ⟨extendPacket2 0x80008, extendPacket2 0x20002, extendPacket2 0x52805500⟩,
      ⟨extendPacket2 0x9000b, extendPacket2 0x30003, extendPacket2 0x2854422⟩], [
      ⟨0, 1, extendPacket2 0x76c7507a⟩,
      ⟨0, 2, extendPacket2 0x25882588⟩,
      ⟨1, 2, extendPacket2 0x54c2134⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1283

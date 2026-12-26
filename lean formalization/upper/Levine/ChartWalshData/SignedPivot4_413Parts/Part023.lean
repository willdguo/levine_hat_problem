import Levine.ChartWalshData.SignedPivot4_413Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot4_413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x28], 7, ![
    ⟨extendPacket2 0xb9, extendPacket2 0xea1⟩,
    ⟨extendPacket2 0x92, extendPacket2 0x4222⟩,
    ⟨extendPacket2 0x6c, extendPacket2 0x688⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0xe8, extendPacket2 0x5ab0⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x2440⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x2500⟩], [
    ⟨16, [
      ⟨extendPacket2 0x47, extendPacket2 0x7, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x82, extendPacket2 0xa, extendPacket2 0x4224⟩,
      ⟨extendPacket2 0xc5, extendPacket2 0xd, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x41, extendPacket2 0x19, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x1e, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x423a⟩,
      ⟨0, 2, extendPacket2 0x33⟩,
      ⟨0, 3, extendPacket2 0xaa0⟩,
      ⟨0, 4, extendPacket2 0x1801⟩,
      ⟨1, 2, extendPacket2 0x228⟩,
      ⟨1, 3, extendPacket2 0x33⟩,
      ⟨1, 4, extendPacket2 0x5002⟩,
      ⟨2, 3, extendPacket2 0x99⟩,
      ⟨2, 4, extendPacket2 0x1023⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2b, extendPacket2 0x3, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x3d, extendPacket2 0x15, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x16, extendPacket2 0x140a⟩], [
      ⟨0, 1, extendPacket2 0x42a3⟩,
      ⟨0, 2, extendPacket2 0x7cb⟩,
      ⟨0, 4, extendPacket2 0x55e1⟩,
      ⟨1, 2, extendPacket2 0x21b⟩,
      ⟨1, 4, extendPacket2 0x1023⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_413

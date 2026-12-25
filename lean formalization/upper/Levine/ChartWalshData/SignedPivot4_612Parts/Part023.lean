import Levine.ChartWalshData.SignedPivot4_612Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot4_612

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x82], 7, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7828⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x110⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x140⟩,
    ⟨extendPacket2 0xb2, extendPacket2 0x5022⟩], [
    ⟨16, [
      ⟨extendPacket2 0x39, extendPacket2 0x5, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x11, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x14, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x6c, extendPacket2 0x16, extendPacket2 0x618⟩,
      ⟨extendPacket2 0x45, extendPacket2 0x1b, extendPacket2 0x2409⟩], [
      ⟨0, 1, extendPacket2 0x959⟩,
      ⟨0, 2, extendPacket2 0x43da⟩,
      ⟨0, 3, extendPacket2 0x481⟩,
      ⟨0, 4, extendPacket2 0x550⟩,
      ⟨1, 2, extendPacket2 0x2208⟩,
      ⟨1, 3, extendPacket2 0x2088⟩,
      ⟨1, 4, extendPacket2 0x29d1⟩,
      ⟨2, 4, extendPacket2 0x7d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x15, extendPacket2 0x3, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x7, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x19d2⟩,
      ⟨0, 2, extendPacket2 0x1d1⟩,
      ⟨1, 2, extendPacket2 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5, extendPacket2 0xb, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x18, extendPacket2 0xc, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0xd, extendPacket2 0xf, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x19d2⟩,
      ⟨0, 2, extendPacket2 0x1d1⟩,
      ⟨1, 2, extendPacket2 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_612

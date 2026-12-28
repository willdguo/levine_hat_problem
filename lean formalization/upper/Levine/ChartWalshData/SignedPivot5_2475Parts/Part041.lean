import Levine.ChartWalshData.SignedPivot5_2475Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot5_2475

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 9 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket6 0x31, extendPacket6 0x5501⟩,
    ⟨extendPacket6 0xf2, extendPacket6 0x4102⟩,
    ⟨extendPacket6 0x124, extendPacket6 0x2808⟩,
    ⟨extendPacket6 0x88, extendPacket6 0x5980⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x140, extendPacket6 0x5110⟩,
    ⟨extendPacket6 0x100, extendPacket6 0x5020⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x2600⟩,
    ⟨extendPacket6 0x160, extendPacket6 0x5140⟩], [
    ⟨16, [
      ⟨extendPacket6 0x6a, extendPacket6 0x1a, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0xfc, extendPacket6 0x3c, extendPacket6 0x2094⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x45, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x121, extendPacket6 0x51, extendPacket6 0x505⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x55, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x198, extendPacket6 0x58, extendPacket6 0x924⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x6b, extendPacket6 0x4b0⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x7a, extendPacket6 0x1806⟩], [
      ⟨0, 1, extendPacket6 0x57d0⟩,
      ⟨0, 2, extendPacket6 0x2b53⟩,
      ⟨0, 3, extendPacket6 0x7d2⟩,
      ⟨0, 4, extendPacket6 0x7d2⟩,
      ⟨0, 5, extendPacket6 0x7d2⟩,
      ⟨0, 6, extendPacket6 0x4120⟩,
      ⟨1, 3, extendPacket6 0x10f1⟩,
      ⟨1, 5, extendPacket6 0x1d3⟩,
      ⟨1, 6, extendPacket6 0x40f3⟩,
      ⟨2, 3, extendPacket6 0x2a80⟩,
      ⟨2, 4, extendPacket6 0x2208⟩,
      ⟨2, 5, extendPacket6 0x2b53⟩,
      ⟨2, 6, extendPacket6 0x2a80⟩,
      ⟨3, 4, extendPacket6 0x888⟩,
      ⟨3, 6, extendPacket6 0x1d3⟩,
      ⟨4, 5, extendPacket6 0x1d3⟩,
      ⟨5, 6, extendPacket6 0x10f1⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x31, extendPacket6 0x1, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x19d, extendPacket6 0xd, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x15e, extendPacket6 0xe, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x2e, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x2f, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x40f3⟩,
      ⟨0, 2, extendPacket6 0x5f58⟩,
      ⟨0, 3, extendPacket6 0x5f58⟩,
      ⟨0, 5, extendPacket6 0x5603⟩,
      ⟨1, 2, extendPacket6 0x2208⟩,
      ⟨1, 5, extendPacket6 0x1122⟩,
      ⟨2, 5, extendPacket6 0x2a80⟩,
      ⟨3, 5, extendPacket6 0x888⟩,
      ⟨5, 7, extendPacket6 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x17a, extendPacket6 0x4a, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x1e2, extendPacket6 0x52, extendPacket6 0x1122⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x7b, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x43, extendPacket6 0x83, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x88, extendPacket6 0x6180⟩], [
      ⟨0, 2, extendPacket6 0x2a80⟩,
      ⟨0, 3, extendPacket6 0x1723⟩,
      ⟨0, 4, extendPacket6 0x40f3⟩,
      ⟨0, 5, extendPacket6 0x4721⟩,
      ⟨0, 6, extendPacket6 0x1d3⟩,
      ⟨0, 7, extendPacket6 0x51d1⟩,
      ⟨1, 2, extendPacket6 0x2a80⟩,
      ⟨1, 3, extendPacket6 0x888⟩,
      ⟨1, 5, extendPacket6 0x1122⟩,
      ⟨1, 6, extendPacket6 0x5002⟩,
      ⟨1, 7, extendPacket6 0x1d3⟩,
      ⟨2, 5, extendPacket6 0x2a80⟩,
      ⟨3, 4, extendPacket6 0x95b⟩,
      ⟨3, 6, extendPacket6 0x10f1⟩,
      ⟨3, 7, extendPacket6 0x25da⟩,
      ⟨4, 6, extendPacket6 0x10f1⟩,
      ⟨5, 7, extendPacket6 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x21, extendPacket6 0x11, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x1f2, extendPacket6 0x42, extendPacket6 0x1122⟩,
      ⟨extendPacket6 0x1c3, extendPacket6 0x43, extendPacket6 0x4422⟩], [
      ⟨0, 1, extendPacket6 0x7d2⟩,
      ⟨0, 4, extendPacket6 0x57d0⟩,
      ⟨0, 6, extendPacket6 0x16f0⟩,
      ⟨1, 6, extendPacket6 0x51d1⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x88, extendPacket6 0x8, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x24, extendPacket6 0x44, extendPacket6 0x7800⟩], [
      ⟨0, 1, extendPacket6 0x4120⟩,
      ⟨0, 2, extendPacket6 0x1122⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 4, extendPacket6 0x4120⟩,
      ⟨0, 5, extendPacket6 0x4120⟩,
      ⟨0, 6, extendPacket6 0x5002⟩,
      ⟨1, 2, extendPacket6 0x2a80⟩,
      ⟨1, 3, extendPacket6 0x888⟩,
      ⟨2, 3, extendPacket6 0x2a80⟩,
      ⟨2, 4, extendPacket6 0x2a80⟩,
      ⟨2, 5, extendPacket6 0x2a80⟩,
      ⟨2, 6, extendPacket6 0x2a80⟩,
      ⟨3, 4, extendPacket6 0x888⟩,
      ⟨3, 5, extendPacket6 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2475

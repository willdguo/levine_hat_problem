import Levine.ChartWalshData.SignedPivot5_211Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_211

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0xf2], 8, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0x1a4, extendPacket2 0x6548⟩,
    ⟨extendPacket2 0x108, extendPacket2 0x6780⟩,
    ⟨extendPacket2 0xd2, extendPacket2 0x6302⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x44⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x50⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x560⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x1800⟩], [
    ⟨16, [
      ⟨extendPacket2 0x61, extendPacket2 0x11, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x126, extendPacket2 0x1a, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x1e, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x51, extendPacket2 0x21, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x116, extendPacket2 0x2a, extendPacket2 0x618⟩], [
      ⟨0, 1, extendPacket2 0x4120⟩,
      ⟨0, 2, extendPacket2 0x4274⟩,
      ⟨0, 3, extendPacket2 0x46a0⟩,
      ⟨0, 4, extendPacket2 0x1cd5⟩,
      ⟨0, 5, extendPacket2 0x1cd5⟩,
      ⟨1, 2, extendPacket2 0x7d⟩,
      ⟨1, 4, extendPacket2 0x7d⟩,
      ⟨1, 5, extendPacket2 0x7d⟩,
      ⟨2, 3, extendPacket2 0x502⟩,
      ⟨2, 4, extendPacket2 0x329⟩,
      ⟨2, 5, extendPacket2 0x329⟩,
      ⟨3, 4, extendPacket2 0x7d⟩,
      ⟨3, 5, extendPacket2 0x7d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x108, extendPacket2 0x4, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x4f, extendPacket2 0xf, extendPacket2 0x3480⟩], [
      ⟨0, 1, extendPacket2 0x3c22⟩,
      ⟨0, 2, extendPacket2 0x5edc⟩,
      ⟨0, 3, extendPacket2 0x1b28⟩,
      ⟨1, 2, extendPacket2 0x1d6⟩,
      ⟨1, 3, extendPacket2 0x2121⟩,
      ⟨2, 3, extendPacket2 0x4a9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_211

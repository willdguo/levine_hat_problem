import Levine.ChartWalshData.SignedPivot4_1093Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_1093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x44], 7, ![
    ⟨extendPacket6 0x31, extendPacket6 0x5501⟩,
    ⟨extendPacket6 0x92, extendPacket6 0x4c62⟩,
    ⟨extendPacket6 0x88, extendPacket6 0x5580⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x50⟩,
    ⟨extendPacket6 0x44, extendPacket6 0x7d68⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x2a00⟩], [
    ⟨16, [
      ⟨extendPacket6 0x31, extendPacket6 0x1, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x6, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x2b, extendPacket6 0x7, extendPacket6 0x483⟩,
      ⟨extendPacket6 0xb1, extendPacket6 0x41, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x43, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x1e08⟩,
      ⟨0, 2, extendPacket6 0x158b⟩,
      ⟨0, 6, extendPacket6 0x408b⟩,
      ⟨1, 2, extendPacket6 0xa0a⟩,
      ⟨1, 6, extendPacket6 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x88, extendPacket6 0x4, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0xb3, extendPacket6 0xb, extendPacket6 0x1122⟩,
      ⟨extendPacket6 0xa, extendPacket6 0xe, extendPacket6 0x1e0⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x42, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x44, extendPacket6 0x780⟩], [
      ⟨0, 1, extendPacket6 0x552a⟩,
      ⟨0, 2, extendPacket6 0x5500⟩,
      ⟨0, 3, extendPacket6 0x1100⟩,
      ⟨0, 6, extendPacket6 0x4400⟩,
      ⟨1, 2, extendPacket6 0xef1⟩,
      ⟨1, 3, extendPacket6 0x5a⟩,
      ⟨1, 5, extendPacket6 0x2381⟩,
      ⟨1, 6, extendPacket6 0x2252⟩,
      ⟨2, 3, extendPacket6 0x189⟩,
      ⟨2, 6, extendPacket6 0xb83⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xb2, extendPacket6 0x12, extendPacket6 0x4830⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x17, extendPacket6 0x4b0⟩,
      ⟨extendPacket6 0x39, extendPacket6 0x45, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x4a, extendPacket6 0x6600⟩], [
      ⟨0, 1, extendPacket6 0x558⟩,
      ⟨0, 3, extendPacket6 0x4400⟩,
      ⟨0, 4, extendPacket6 0x4158⟩,
      ⟨0, 5, extendPacket6 0x2222⟩,
      ⟨0, 6, extendPacket6 0x4b08⟩,
      ⟨1, 2, extendPacket6 0x4d1⟩,
      ⟨1, 3, extendPacket6 0xa20⟩,
      ⟨1, 4, extendPacket6 0xe81⟩,
      ⟨1, 5, extendPacket6 0x2381⟩,
      ⟨1, 6, extendPacket6 0xe81⟩,
      ⟨2, 4, extendPacket6 0x1d3⟩,
      ⟨2, 5, extendPacket6 0x2222⟩,
      ⟨2, 6, extendPacket6 0xb83⟩,
      ⟨3, 5, extendPacket6 0x2222⟩,
      ⟨3, 6, extendPacket6 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1b, extendPacket6 0x1f, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0x29, extendPacket6 0x4d, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0xbb, extendPacket6 0x4f, extendPacket6 0x6600⟩], [
      ⟨0, 4, extendPacket6 0x4102⟩,
      ⟨0, 6, extendPacket6 0x4102⟩,
      ⟨1, 2, extendPacket6 0x189⟩,
      ⟨1, 4, extendPacket6 0xe81⟩,
      ⟨1, 5, extendPacket6 0x2381⟩,
      ⟨1, 6, extendPacket6 0xe81⟩,
      ⟨2, 4, extendPacket6 0x189⟩,
      ⟨2, 6, extendPacket6 0x189⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2a, extendPacket6 0x1e, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x4c, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x1100⟩,
      ⟨0, 4, extendPacket6 0x1402⟩,
      ⟨0, 6, extendPacket6 0x1402⟩,
      ⟨1, 2, extendPacket6 0x189⟩,
      ⟨1, 4, extendPacket6 0xe81⟩,
      ⟨1, 5, extendPacket6 0x2381⟩,
      ⟨1, 6, extendPacket6 0x2c89⟩,
      ⟨2, 4, extendPacket6 0x189⟩,
      ⟨2, 6, extendPacket6 0x189⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1093

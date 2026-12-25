import Levine.ChartWalshData.SignedPivot4_600Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot4_600

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xa], 7, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0x24, extendPacket3 0x7828⟩,
    ⟨extendPacket3 0x7a, extendPacket3 0x18a2⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x110⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x140⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x2e00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x31, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x3, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x9, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x5, extendPacket3 0xb, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0x6a, extendPacket3 0xc, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x4e, extendPacket3 0xe, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x6821⟩,
      ⟨0, 2, extendPacket3 0x5028⟩,
      ⟨0, 3, extendPacket3 0x5752⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 3, extendPacket3 0x2828⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5e, extendPacket3 0x6, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x16, extendPacket3 0x4092⟩,
      ⟨extendPacket3 0x61, extendPacket3 0x19, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x45, extendPacket3 0x1b, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x1c, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x1e, extendPacket3 0x1e⟩], [
      ⟨0, 1, extendPacket3 0x6821⟩,
      ⟨0, 2, extendPacket3 0x5028⟩,
      ⟨0, 3, extendPacket3 0x4158⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 3, extendPacket3 0x2208⟩,
      ⟨1, 4, extendPacket3 0x2208⟩,
      ⟨2, 4, extendPacket3 0x82⟩,
      ⟨3, 4, extendPacket3 0x151⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7a, extendPacket3 0x4, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x71, extendPacket3 0x11, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x64, extendPacket3 0x12, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x15, extendPacket3 0x4b0⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x17, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x6201⟩,
      ⟨0, 2, extendPacket3 0x17f3⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0xa20⟩,
      ⟨2, 4, extendPacket3 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x24, extendPacket3 0x2, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x4b, extendPacket3 0x5, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x6f, extendPacket3 0x7, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x6821⟩,
      ⟨0, 2, extendPacket3 0x5028⟩,
      ⟨1, 2, extendPacket3 0x2802⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_600

import Levine.ChartWalshData.SignedPivot4_260Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_260

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket8 0x71, extendPacket8 0x5601⟩,
    ⟨extendPacket8 0x92, extendPacket8 0x7e02⟩,
    ⟨extendPacket8 0xa4, extendPacket8 0x6008⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x10⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x340⟩,
    ⟨extendPacket8 0xc0, extendPacket8 0x1b20⟩], [
    ⟨16, [
      ⟨extendPacket8 0x47, extendPacket8 0x7, extendPacket8 0x4803⟩,
      ⟨extendPacket8 0x3e, extendPacket8 0xe, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x26, extendPacket8 0x16, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x47, extendPacket8 0x303⟩], [
      ⟨0, 1, extendPacket8 0x6a40⟩,
      ⟨0, 2, extendPacket8 0x62e2⟩,
      ⟨0, 3, extendPacket8 0x4268⟩,
      ⟨0, 6, extendPacket8 0x303⟩,
      ⟨1, 2, extendPacket8 0x6001⟩,
      ⟨1, 3, extendPacket8 0x216a⟩,
      ⟨1, 4, extendPacket8 0x2acb⟩,
      ⟨1, 6, extendPacket8 0x303⟩,
      ⟨2, 3, extendPacket8 0x2269⟩,
      ⟨2, 4, extendPacket8 0x208a⟩,
      ⟨3, 6, extendPacket8 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x36, extendPacket8 0x6, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x8, extendPacket8 0x8, extendPacket8 0x4b00⟩,
      ⟨extendPacket8 0x31, extendPacket8 0x41, extendPacket8 0x5500⟩], [
      ⟨0, 1, extendPacket8 0x1420⟩,
      ⟨0, 2, extendPacket8 0x1420⟩,
      ⟨0, 3, extendPacket8 0x4268⟩,
      ⟨0, 6, extendPacket8 0x57a8⟩,
      ⟨1, 2, extendPacket8 0xa41⟩,
      ⟨1, 3, extendPacket8 0xa41⟩,
      ⟨3, 6, extendPacket8 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2e, extendPacket8 0x1e, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x26, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0xf, extendPacket8 0x4f, extendPacket8 0x3480⟩], [
      ⟨0, 1, extendPacket8 0x4268⟩,
      ⟨0, 2, extendPacket8 0x62e2⟩,
      ⟨0, 3, extendPacket8 0x15c0⟩,
      ⟨0, 5, extendPacket8 0x1420⟩,
      ⟨0, 6, extendPacket8 0x13a0⟩,
      ⟨1, 2, extendPacket8 0x6001⟩,
      ⟨1, 3, extendPacket8 0x216a⟩,
      ⟨1, 4, extendPacket8 0x2e3⟩,
      ⟨1, 5, extendPacket8 0x208a⟩,
      ⟨1, 6, extendPacket8 0x2389⟩,
      ⟨2, 3, extendPacket8 0x2269⟩,
      ⟨2, 4, extendPacket8 0x208a⟩,
      ⟨2, 5, extendPacket8 0x208a⟩,
      ⟨3, 4, extendPacket8 0x2e3⟩,
      ⟨3, 6, extendPacket8 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1e, extendPacket8 0x2e, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x36, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x17, extendPacket8 0x57, extendPacket8 0x4b00⟩], [
      ⟨0, 1, extendPacket8 0x6a40⟩,
      ⟨0, 2, extendPacket8 0x62e2⟩,
      ⟨0, 3, extendPacket8 0x4268⟩,
      ⟨0, 4, extendPacket8 0x4268⟩,
      ⟨0, 5, extendPacket8 0x4268⟩,
      ⟨0, 6, extendPacket8 0x4388⟩,
      ⟨1, 2, extendPacket8 0x6001⟩,
      ⟨1, 3, extendPacket8 0x216a⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨1, 5, extendPacket8 0xa41⟩,
      ⟨1, 6, extendPacket8 0xba1⟩,
      ⟨2, 3, extendPacket8 0x2269⟩,
      ⟨2, 4, extendPacket8 0x208a⟩,
      ⟨3, 4, extendPacket8 0x303⟩,
      ⟨3, 5, extendPacket8 0x303⟩,
      ⟨3, 6, extendPacket8 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x18, extendPacket8 0x18, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x39, extendPacket8 0x49, extendPacket8 0x2a80⟩], [
      ⟨0, 1, extendPacket8 0x2828⟩,
      ⟨0, 3, extendPacket8 0x1e0⟩,
      ⟨0, 6, extendPacket8 0x780⟩,
      ⟨1, 4, extendPacket8 0x2828⟩,
      ⟨1, 6, extendPacket8 0x2828⟩,
      ⟨3, 4, extendPacket8 0x2e3⟩,
      ⟨3, 6, extendPacket8 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x28, extendPacket8 0x28, extendPacket8 0x5500⟩,
      ⟨extendPacket8 0x21, extendPacket8 0x51, extendPacket8 0x5500⟩], [
      ⟨0, 3, extendPacket8 0x5648⟩,
      ⟨0, 4, extendPacket8 0x5648⟩,
      ⟨0, 5, extendPacket8 0x5648⟩,
      ⟨0, 6, extendPacket8 0x57a8⟩,
      ⟨3, 4, extendPacket8 0x303⟩,
      ⟨3, 5, extendPacket8 0x303⟩,
      ⟨3, 6, extendPacket8 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x38, extendPacket8 0x38, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x29, extendPacket8 0x59, extendPacket8 0x2a80⟩], [
      ⟨0, 1, extendPacket8 0x2828⟩,
      ⟨0, 3, extendPacket8 0x1e0⟩,
      ⟨0, 6, extendPacket8 0x780⟩,
      ⟨1, 5, extendPacket8 0x2828⟩,
      ⟨1, 6, extendPacket8 0x2828⟩,
      ⟨3, 5, extendPacket8 0x2e3⟩,
      ⟨3, 6, extendPacket8 0x483⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_260

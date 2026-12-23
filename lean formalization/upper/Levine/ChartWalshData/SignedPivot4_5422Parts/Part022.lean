import Levine.ChartWalshData.SignedPivot4_5422Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot4_5422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0xb1, extendPacket2 0x1c01⟩,
    ⟨extendPacket2 0x62, extendPacket2 0x4102⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x5f08⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x4804⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x4810⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x2620⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x4940⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x11, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x86, extendPacket2 0x26, extendPacket2 0x1212⟩,
      ⟨extendPacket2 0x72, extendPacket2 0x32, extendPacket2 0x4114⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x38, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x85, extendPacket2 0x45, extendPacket2 0x2409⟩], [
      ⟨0, 1, extendPacket2 0x5534⟩,
      ⟨0, 2, extendPacket2 0x1cfd⟩,
      ⟨0, 3, extendPacket2 0x216a⟩,
      ⟨0, 4, extendPacket2 0x1cfd⟩,
      ⟨0, 5, extendPacket2 0x1420⟩,
      ⟨0, 6, extendPacket2 0x8dd⟩,
      ⟨1, 2, extendPacket2 0x4a9⟩,
      ⟨1, 3, extendPacket2 0x23c2⟩,
      ⟨1, 4, extendPacket2 0x8dd⟩,
      ⟨1, 5, extendPacket2 0x4803⟩,
      ⟨2, 3, extendPacket2 0x4a9⟩,
      ⟨2, 4, extendPacket2 0x362⟩,
      ⟨2, 5, extendPacket2 0x917⟩,
      ⟨2, 6, extendPacket2 0xedc⟩,
      ⟨3, 4, extendPacket2 0x1ca⟩,
      ⟨3, 5, extendPacket2 0x1ca⟩,
      ⟨3, 6, extendPacket2 0x2208⟩,
      ⟨4, 5, extendPacket2 0x8dd⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc5, extendPacket2 0x5, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x8, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x21, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x8e, extendPacket2 0x2e, extendPacket2 0x2112⟩], [
      ⟨0, 2, extendPacket2 0x8dd⟩,
      ⟨0, 4, extendPacket2 0x4caa⟩,
      ⟨0, 5, extendPacket2 0x4477⟩,
      ⟨0, 6, extendPacket2 0xedc⟩,
      ⟨1, 2, extendPacket2 0x2a8⟩,
      ⟨1, 3, extendPacket2 0x216a⟩,
      ⟨1, 4, extendPacket2 0x49c9⟩,
      ⟨1, 5, extendPacket2 0x40de⟩,
      ⟨2, 3, extendPacket2 0x563⟩,
      ⟨2, 4, extendPacket2 0x4d60⟩,
      ⟨2, 5, extendPacket2 0x917⟩,
      ⟨2, 6, extendPacket2 0x2cd4⟩,
      ⟨3, 5, extendPacket2 0x287d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6c, extendPacket2 0x3c, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0x8d, extendPacket2 0x4d, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0xc8, extendPacket2 0x58, extendPacket2 0x10a4⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x63, extendPacket2 0x330⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x65, extendPacket2 0x2121⟩], [
      ⟨0, 1, extendPacket2 0x4114⟩,
      ⟨0, 2, extendPacket2 0x1b36⟩,
      ⟨0, 3, extendPacket2 0x287d⟩,
      ⟨0, 4, extendPacket2 0x588a⟩,
      ⟨0, 5, extendPacket2 0x8dd⟩,
      ⟨0, 6, extendPacket2 0x2a8⟩,
      ⟨1, 2, extendPacket2 0x4114⟩,
      ⟨1, 4, extendPacket2 0x49c9⟩,
      ⟨1, 5, extendPacket2 0x8dd⟩,
      ⟨1, 6, extendPacket2 0x2a8⟩,
      ⟨2, 3, extendPacket2 0x20a0⟩,
      ⟨2, 4, extendPacket2 0x4276⟩,
      ⟨2, 5, extendPacket2 0xa75⟩,
      ⟨2, 6, extendPacket2 0x23c2⟩,
      ⟨3, 4, extendPacket2 0x216a⟩,
      ⟨3, 5, extendPacket2 0x8dd⟩,
      ⟨3, 6, extendPacket2 0x23c2⟩,
      ⟨4, 5, extendPacket2 0x8dd⟩,
      ⟨4, 6, extendPacket2 0xa75⟩,
      ⟨5, 6, extendPacket2 0x8dd⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9b, extendPacket2 0x4b, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x3c, extendPacket2 0x4c, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x53, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x55, extendPacket2 0x528⟩], [
      ⟨0, 2, extendPacket2 0x2a8⟩,
      ⟨0, 3, extendPacket2 0x4a9⟩,
      ⟨0, 4, extendPacket2 0x4a9⟩,
      ⟨0, 6, extendPacket2 0xc74⟩,
      ⟨1, 2, extendPacket2 0x601⟩,
      ⟨1, 3, extendPacket2 0x1ca⟩,
      ⟨1, 4, extendPacket2 0x1ca⟩,
      ⟨2, 3, extendPacket2 0x1ca⟩,
      ⟨2, 4, extendPacket2 0x1ca⟩,
      ⟨2, 6, extendPacket2 0xf16⟩,
      ⟨3, 6, extendPacket2 0x362⟩,
      ⟨4, 6, extendPacket2 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x83, extendPacket2 0x73, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x81, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x65, extendPacket2 0x85, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x87, extendPacket2 0x4803⟩], [
      ⟨0, 2, extendPacket2 0xf16⟩,
      ⟨0, 4, extendPacket2 0x4a9⟩,
      ⟨0, 5, extendPacket2 0x4a9⟩,
      ⟨0, 6, extendPacket2 0x601⟩,
      ⟨0, 7, extendPacket2 0x917⟩,
      ⟨1, 2, extendPacket2 0x4276⟩,
      ⟨1, 4, extendPacket2 0x1ca⟩,
      ⟨1, 5, extendPacket2 0x1ca⟩,
      ⟨1, 6, extendPacket2 0x1ca⟩,
      ⟨1, 7, extendPacket2 0x917⟩,
      ⟨2, 4, extendPacket2 0x601⟩,
      ⟨2, 5, extendPacket2 0x601⟩,
      ⟨2, 6, extendPacket2 0x601⟩,
      ⟨2, 7, extendPacket2 0xa75⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x88, extendPacket2 0x18, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x36, extendPacket2 0x606⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x3e, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x4114⟩,
      ⟨0, 2, extendPacket2 0x362⟩,
      ⟨0, 3, extendPacket2 0xc74⟩,
      ⟨0, 4, extendPacket2 0x4caa⟩,
      ⟨0, 6, extendPacket2 0xedc⟩,
      ⟨1, 2, extendPacket2 0x601⟩,
      ⟨1, 3, extendPacket2 0x1ca⟩,
      ⟨2, 3, extendPacket2 0x23c2⟩,
      ⟨2, 4, extendPacket2 0x563⟩,
      ⟨2, 5, extendPacket2 0x601⟩,
      ⟨2, 6, extendPacket2 0x2cd4⟩,
      ⟨3, 4, extendPacket2 0x917⟩,
      ⟨3, 5, extendPacket2 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a, extendPacket2 0x4a, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x5b, extendPacket2 0x8a2⟩], [
      ⟨0, 1, extendPacket2 0x40de⟩,
      ⟨0, 2, extendPacket2 0x362⟩,
      ⟨0, 3, extendPacket2 0x1ca⟩,
      ⟨0, 4, extendPacket2 0x4caa⟩,
      ⟨0, 6, extendPacket2 0x2a8⟩,
      ⟨1, 4, extendPacket2 0x1ca⟩,
      ⟨2, 4, extendPacket2 0x601⟩,
      ⟨3, 4, extendPacket2 0x1ca⟩,
      ⟨4, 6, extendPacket2 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd, extendPacket2 0x5d, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x6b, extendPacket2 0x40a1⟩], [
      ⟨0, 1, extendPacket2 0x49c9⟩,
      ⟨0, 2, extendPacket2 0x917⟩,
      ⟨0, 4, extendPacket2 0x4803⟩,
      ⟨0, 5, extendPacket2 0x4a9⟩,
      ⟨1, 3, extendPacket2 0x2a8⟩,
      ⟨1, 5, extendPacket2 0x49c9⟩,
      ⟨1, 6, extendPacket2 0x2a8⟩,
      ⟨2, 3, extendPacket2 0x20a0⟩,
      ⟨2, 4, extendPacket2 0x4b61⟩,
      ⟨2, 5, extendPacket2 0x601⟩,
      ⟨2, 6, extendPacket2 0x20a0⟩,
      ⟨3, 4, extendPacket2 0x1ca⟩,
      ⟨3, 5, extendPacket2 0x1ca⟩,
      ⟨4, 6, extendPacket2 0x2a8⟩,
      ⟨5, 6, extendPacket2 0x2a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5422

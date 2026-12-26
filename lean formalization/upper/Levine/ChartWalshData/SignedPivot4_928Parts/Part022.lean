import Levine.ChartWalshData.SignedPivot4_928Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot4_928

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
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x72, extendPacket2 0x6522⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x4028⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x4780⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x310⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x340⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x88, extendPacket2 0x8, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0xd, extendPacket2 0x5280⟩], [
      ⟨0, 2, extendPacket2 0x19d2⟩,
      ⟨0, 3, extendPacket2 0x1c82⟩,
      ⟨0, 5, extendPacket2 0x780⟩,
      ⟨1, 3, extendPacket2 0x329⟩,
      ⟨1, 5, extendPacket2 0x780⟩,
      ⟨2, 3, extendPacket2 0x43a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2c, extendPacket2 0xc, extendPacket2 0x528⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x11, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x1d, extendPacket2 0x5028⟩], [
      ⟨0, 2, extendPacket2 0x1ca8⟩,
      ⟨0, 3, extendPacket2 0x1e52⟩,
      ⟨0, 4, extendPacket2 0x550⟩,
      ⟨0, 5, extendPacket2 0x780⟩,
      ⟨1, 3, extendPacket2 0x329⟩,
      ⟨1, 5, extendPacket2 0x780⟩,
      ⟨2, 3, extendPacket2 0x4172⟩,
      ⟨2, 4, extendPacket2 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x43, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x2e, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x2f, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x2802⟩,
      ⟨0, 2, extendPacket2 0x5959⟩,
      ⟨0, 3, extendPacket2 0x5b89⟩,
      ⟨0, 5, extendPacket2 0x1f81⟩,
      ⟨1, 2, extendPacket2 0x2802⟩,
      ⟨1, 3, extendPacket2 0x2b2b⟩,
      ⟨1, 5, extendPacket2 0x2f82⟩,
      ⟨2, 3, extendPacket2 0x4172⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe, extendPacket2 0x3e, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x23, extendPacket2 0x43, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x4f, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x2802⟩,
      ⟨0, 2, extendPacket2 0x5959⟩,
      ⟨0, 3, extendPacket2 0x5b89⟩,
      ⟨0, 6, extendPacket2 0x780⟩,
      ⟨1, 2, extendPacket2 0x2802⟩,
      ⟨1, 3, extendPacket2 0x2b2b⟩,
      ⟨1, 4, extendPacket2 0x29fb⟩,
      ⟨1, 5, extendPacket2 0x2cab⟩,
      ⟨1, 6, extendPacket2 0x2b2b⟩,
      ⟨2, 3, extendPacket2 0x4172⟩,
      ⟨2, 4, extendPacket2 0x2a⟩,
      ⟨2, 5, extendPacket2 0x2a⟩,
      ⟨2, 6, extendPacket2 0x2a⟩,
      ⟨3, 4, extendPacket2 0x1d3⟩,
      ⟨3, 5, extendPacket2 0x483⟩,
      ⟨3, 6, extendPacket2 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4c, extendPacket2 0x4c, extendPacket2 0x4c8⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x52, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x5e, extendPacket2 0x208a⟩], [
      ⟨0, 1, extendPacket2 0x4408⟩,
      ⟨0, 2, extendPacket2 0x550⟩,
      ⟨0, 3, extendPacket2 0x4408⟩,
      ⟨0, 4, extendPacket2 0x550⟩,
      ⟨0, 5, extendPacket2 0x780⟩,
      ⟨0, 6, extendPacket2 0x780⟩,
      ⟨1, 2, extendPacket2 0x695a⟩,
      ⟨1, 3, extendPacket2 0x29fb⟩,
      ⟨1, 4, extendPacket2 0x1f9⟩,
      ⟨1, 5, extendPacket2 0x780⟩,
      ⟨1, 6, extendPacket2 0x2d0⟩,
      ⟨2, 3, extendPacket2 0x4172⟩,
      ⟨2, 4, extendPacket2 0x2a⟩,
      ⟨2, 6, extendPacket2 0x1d3⟩,
      ⟨3, 4, extendPacket2 0x1d3⟩,
      ⟨3, 6, extendPacket2 0x550⟩,
      ⟨4, 6, extendPacket2 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3, extendPacket2 0x23, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x32, extendPacket2 0x2222⟩], [
      ⟨0, 1, extendPacket2 0x2802⟩,
      ⟨0, 2, extendPacket2 0x4172⟩,
      ⟨0, 3, extendPacket2 0x4158⟩,
      ⟨0, 5, extendPacket2 0x780⟩,
      ⟨1, 3, extendPacket2 0x329⟩,
      ⟨1, 4, extendPacket2 0x29fb⟩,
      ⟨1, 5, extendPacket2 0x780⟩,
      ⟨2, 3, extendPacket2 0x4172⟩,
      ⟨3, 4, extendPacket2 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x13, extendPacket2 0x33, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x42, extendPacket2 0x2222⟩], [
      ⟨0, 1, extendPacket2 0x2802⟩,
      ⟨0, 2, extendPacket2 0x4172⟩,
      ⟨0, 3, extendPacket2 0x4158⟩,
      ⟨0, 5, extendPacket2 0x780⟩,
      ⟨1, 3, extendPacket2 0x329⟩,
      ⟨1, 4, extendPacket2 0x29fb⟩,
      ⟨1, 5, extendPacket2 0x2cab⟩,
      ⟨1, 6, extendPacket2 0x2b2b⟩,
      ⟨2, 3, extendPacket2 0x4172⟩,
      ⟨3, 4, extendPacket2 0x303⟩,
      ⟨3, 5, extendPacket2 0x303⟩,
      ⟨3, 6, extendPacket2 0x303⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_928

import Levine.ChartWalshData.SignedPivot4_1011Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_1011

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0x71, extendPacket4 0x5001⟩,
    ⟨extendPacket4 0xf2, extendPacket4 0x7202⟩,
    ⟨extendPacket4 0xc4, extendPacket4 0x6c48⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x7a80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x50⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x500⟩,
    ⟨extendPacket4 0xe0, extendPacket4 0x1460⟩], [
    ⟨16, [
      ⟨extendPacket4 0x39, extendPacket4 0x9, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x61, extendPacket4 0x11, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x19, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x4e, extendPacket4 0x3e, extendPacket4 0x6006⟩], [
      ⟨0, 1, extendPacket4 0x7220⟩,
      ⟨0, 2, extendPacket4 0x58a0⟩,
      ⟨0, 3, extendPacket4 0x4209⟩,
      ⟨0, 5, extendPacket4 0x5028⟩,
      ⟨1, 3, extendPacket4 0x2802⟩,
      ⟨2, 3, extendPacket4 0x2802⟩,
      ⟨2, 4, extendPacket4 0x2802⟩,
      ⟨2, 5, extendPacket4 0x2802⟩,
      ⟨3, 4, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x21, extendPacket4 0x5050⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x29, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x47, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0x4f, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x7220⟩,
      ⟨0, 2, extendPacket4 0x70a2⟩,
      ⟨0, 3, extendPacket4 0x1221⟩,
      ⟨0, 5, extendPacket4 0x5028⟩,
      ⟨0, 6, extendPacket4 0x5028⟩,
      ⟨1, 3, extendPacket4 0x2802⟩,
      ⟨2, 3, extendPacket4 0x2802⟩,
      ⟨2, 5, extendPacket4 0x2802⟩,
      ⟨2, 6, extendPacket4 0x2802⟩,
      ⟨3, 5, extendPacket4 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x41, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x48, extendPacket4 0x7f80⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x67, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x6e, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x282⟩,
      ⟨0, 2, extendPacket4 0x888⟩,
      ⟨0, 3, extendPacket4 0x5028⟩,
      ⟨0, 6, extendPacket4 0x528⟩,
      ⟨1, 2, extendPacket4 0x2a80⟩,
      ⟨1, 3, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x2802⟩,
      ⟨3, 5, extendPacket4 0x282⟩,
      ⟨3, 6, extendPacket4 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x47, extendPacket4 0x7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x8, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x7220⟩,
      ⟨0, 2, extendPacket4 0x58a0⟩,
      ⟨0, 3, extendPacket4 0x4209⟩,
      ⟨1, 3, extendPacket4 0x2802⟩,
      ⟨2, 3, extendPacket4 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9, extendPacket4 0x39, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x57, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x5e, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x282⟩,
      ⟨0, 2, extendPacket4 0x208a⟩,
      ⟨0, 3, extendPacket4 0x282⟩,
      ⟨1, 2, extendPacket4 0x2a80⟩,
      ⟨1, 3, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x2802⟩,
      ⟨2, 6, extendPacket4 0x2802⟩,
      ⟨3, 5, extendPacket4 0x282⟩,
      ⟨3, 6, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0x58, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x61, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x49, extendPacket4 0x79, extendPacket4 0x891⟩], [
      ⟨0, 2, extendPacket4 0xda0⟩,
      ⟨0, 3, extendPacket4 0x10a3⟩,
      ⟨0, 4, extendPacket4 0x10a3⟩,
      ⟨0, 6, extendPacket4 0x528⟩,
      ⟨1, 5, extendPacket4 0x1221⟩,
      ⟨2, 3, extendPacket4 0x550⟩,
      ⟨2, 4, extendPacket4 0x550⟩,
      ⟨2, 5, extendPacket4 0xda0⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨3, 6, extendPacket4 0x528⟩,
      ⟨4, 5, extendPacket4 0x78⟩,
      ⟨4, 6, extendPacket4 0x528⟩,
      ⟨5, 6, extendPacket4 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x26, extendPacket4 0x16, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x140a⟩], [
      ⟨0, 1, extendPacket4 0x70a2⟩,
      ⟨0, 2, extendPacket4 0x758a⟩,
      ⟨1, 2, extendPacket4 0x58a0⟩,
      ⟨1, 3, extendPacket4 0x182b⟩,
      ⟨2, 3, extendPacket4 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x140a⟩], [
      ⟨0, 1, extendPacket4 0x70a2⟩,
      ⟨0, 2, extendPacket4 0x758a⟩,
      ⟨1, 2, extendPacket4 0x58a0⟩,
      ⟨1, 3, extendPacket4 0x182b⟩,
      ⟨2, 3, extendPacket4 0x528⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1011

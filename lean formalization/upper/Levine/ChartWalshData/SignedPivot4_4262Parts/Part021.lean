import Levine.ChartWalshData.SignedPivot4_4262Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_4262

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xf2, 0xac], 6, ![
    ⟨extendPacket1 0x39, extendPacket1 0x2b81⟩,
    ⟨extendPacket1 0x5c, extendPacket1 0x588⟩,
    ⟨extendPacket1 0x42, extendPacket1 0x6402⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x504⟩,
    ⟨extendPacket1 0x98, extendPacket1 0x7bd0⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x79a0⟩], [
    ⟨16, [
      ⟨extendPacket1 0xe2, extendPacket1 0xc, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0xa1, extendPacket1 0x11, extendPacket1 0x5050⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0xf1, extendPacket1 0x21, extendPacket1 0x1221⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x2b, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x2d, extendPacket1 0x303⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x32, extendPacket1 0x198⟩], [
      ⟨0, 1, extendPacket1 0x58a⟩,
      ⟨0, 2, extendPacket1 0x431e⟩,
      ⟨0, 3, extendPacket1 0x61f⟩,
      ⟨0, 4, extendPacket1 0x21b7⟩,
      ⟨0, 5, extendPacket1 0x395⟩,
      ⟨1, 2, extendPacket1 0x2484⟩,
      ⟨1, 3, extendPacket1 0x40e⟩,
      ⟨1, 4, extendPacket1 0x45e⟩,
      ⟨1, 5, extendPacket1 0x4b7⟩,
      ⟨2, 3, extendPacket1 0x443c⟩,
      ⟨2, 4, extendPacket1 0x446c⟩,
      ⟨2, 5, extendPacket1 0x40e⟩,
      ⟨3, 4, extendPacket1 0xe9⟩,
      ⟨3, 5, extendPacket1 0x13d⟩,
      ⟨4, 5, extendPacket1 0x1298⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x7, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x19, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x1e, extendPacket1 0x606⟩], [
      ⟨0, 1, extendPacket1 0x79b⟩,
      ⟨0, 2, extendPacket1 0x13d⟩,
      ⟨0, 3, extendPacket1 0x395⟩,
      ⟨0, 4, extendPacket1 0x43a7⟩,
      ⟨1, 3, extendPacket1 0x4b7⟩,
      ⟨1, 4, extendPacket1 0x6a6⟩,
      ⟨2, 3, extendPacket1 0x40e⟩,
      ⟨2, 4, extendPacket1 0x40e⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2a, extendPacket1 0x2c, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x34, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x99, extendPacket1 0x9, extendPacket1 0x285⟩,
      ⟨extendPacket1 0xc5, extendPacket1 0xb, extendPacket1 0x2805⟩], [
      ⟨0, 1, extendPacket1 0xe97⟩,
      ⟨0, 2, extendPacket1 0x2f20⟩,
      ⟨0, 3, extendPacket1 0x2222⟩,
      ⟨0, 4, extendPacket1 0x2222⟩,
      ⟨0, 5, extendPacket1 0x2802⟩,
      ⟨1, 2, extendPacket1 0x2484⟩,
      ⟨1, 3, extendPacket1 0x4b7⟩,
      ⟨1, 4, extendPacket1 0x6a6⟩,
      ⟨2, 3, extendPacket1 0x533⟩,
      ⟨2, 4, extendPacket1 0x40e⟩,
      ⟨3, 5, extendPacket1 0xb9⟩,
      ⟨4, 5, extendPacket1 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2b, extendPacket1 0x35, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x65, extendPacket1 0x3, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0xbe, extendPacket1 0xe, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x25b9⟩,
      ⟨0, 2, extendPacket1 0x21b7⟩,
      ⟨0, 3, extendPacket1 0x2500⟩,
      ⟨0, 4, extendPacket1 0x1089⟩,
      ⟨0, 5, extendPacket1 0x1089⟩,
      ⟨1, 2, extendPacket1 0x208a⟩,
      ⟨1, 3, extendPacket1 0x58a⟩,
      ⟨2, 3, extendPacket1 0x533⟩,
      ⟨2, 4, extendPacket1 0x40e⟩,
      ⟨2, 5, extendPacket1 0x40e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4262

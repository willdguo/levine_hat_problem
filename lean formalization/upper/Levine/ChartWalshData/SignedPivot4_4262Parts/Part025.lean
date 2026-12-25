import Levine.ChartWalshData.SignedPivot4_4262Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_4262

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xc3], 7, ![
    ⟨extendPacket2 0x81, extendPacket2 0x5111⟩,
    ⟨extendPacket2 0xe4, extendPacket2 0x7f18⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x140⟩,
    ⟨extendPacket2 0x42, extendPacket2 0x6402⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x620⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1f, extendPacket2 0x3f, extendPacket2 0x34cb⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x42, extendPacket2 0x3030⟩,
      ⟨extendPacket2 0xe0, extendPacket2 0x50, extendPacket2 0x660⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x56, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x61, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x25e9⟩,
      ⟨0, 2, extendPacket2 0x13f5⟩,
      ⟨0, 3, extendPacket2 0x1089⟩,
      ⟨0, 4, extendPacket2 0x115d⟩,
      ⟨0, 5, extendPacket2 0x1094⟩,
      ⟨0, 6, extendPacket2 0x1089⟩,
      ⟨1, 2, extendPacket2 0x2143⟩,
      ⟨1, 3, extendPacket2 0x208a⟩,
      ⟨1, 4, extendPacket2 0x2741⟩,
      ⟨1, 5, extendPacket2 0x223f⟩,
      ⟨1, 6, extendPacket2 0x4aa⟩,
      ⟨2, 3, extendPacket2 0x1c9⟩,
      ⟨2, 4, extendPacket2 0x361⟩,
      ⟨2, 5, extendPacket2 0x4aa⟩,
      ⟨2, 6, extendPacket2 0x1c9⟩,
      ⟨3, 4, extendPacket2 0x1c9⟩,
      ⟨3, 5, extendPacket2 0x4aa⟩,
      ⟨4, 5, extendPacket2 0x563⟩,
      ⟨4, 6, extendPacket2 0x361⟩,
      ⟨5, 6, extendPacket2 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x81, extendPacket2 0x1, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x18, extendPacket2 0xc, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0xcc, extendPacket2 0x16, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x33, extendPacket2 0x909⟩], [
      ⟨0, 1, extendPacket2 0xa3d⟩,
      ⟨0, 2, extendPacket2 0x123c⟩,
      ⟨0, 3, extendPacket2 0x1140⟩,
      ⟨0, 4, extendPacket2 0x1d⟩,
      ⟨0, 5, extendPacket2 0x1c9⟩,
      ⟨1, 2, extendPacket2 0x888⟩,
      ⟨1, 3, extendPacket2 0x941⟩,
      ⟨1, 4, extendPacket2 0xa20⟩,
      ⟨1, 5, extendPacket2 0x888⟩,
      ⟨2, 3, extendPacket2 0x1c9⟩,
      ⟨2, 4, extendPacket2 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa5, extendPacket2 0x43, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x52, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x65, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x69, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x181c⟩,
      ⟨0, 2, extendPacket2 0x1d⟩,
      ⟨0, 3, extendPacket2 0x1089⟩,
      ⟨0, 4, extendPacket2 0x1094⟩,
      ⟨0, 5, extendPacket2 0x1140⟩,
      ⟨0, 6, extendPacket2 0x1d4⟩,
      ⟨1, 2, extendPacket2 0x602⟩,
      ⟨1, 3, extendPacket2 0x2420⟩,
      ⟨1, 4, extendPacket2 0x888⟩,
      ⟨1, 5, extendPacket2 0x2695⟩,
      ⟨1, 6, extendPacket2 0x2b5⟩,
      ⟨2, 5, extendPacket2 0x563⟩,
      ⟨2, 6, extendPacket2 0x361⟩,
      ⟨3, 5, extendPacket2 0x4aa⟩,
      ⟨5, 6, extendPacket2 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x27, extendPacket2 0x23, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x27, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x4b62⟩,
      ⟨0, 2, extendPacket2 0x43f7⟩,
      ⟨0, 5, extendPacket2 0x443c⟩,
      ⟨1, 2, extendPacket2 0xdf6⟩,
      ⟨1, 5, extendPacket2 0x895⟩,
      ⟨2, 5, extendPacket2 0x4aa⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x28, extendPacket2 0x14, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x37, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x3b, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x4b62⟩,
      ⟨0, 2, extendPacket2 0x43f7⟩,
      ⟨0, 3, extendPacket2 0x408b⟩,
      ⟨0, 5, extendPacket2 0x443c⟩,
      ⟨1, 2, extendPacket2 0xdf6⟩,
      ⟨1, 3, extendPacket2 0xc22⟩,
      ⟨1, 5, extendPacket2 0x895⟩,
      ⟨2, 5, extendPacket2 0x4aa⟩,
      ⟨3, 5, extendPacket2 0x4aa⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2c, extendPacket2 0x46, extendPacket2 0x4b0⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x6d, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x23, extendPacket2 0x71, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x7d6⟩,
      ⟨0, 2, extendPacket2 0x1c9⟩,
      ⟨0, 3, extendPacket2 0x1c9⟩,
      ⟨0, 4, extendPacket2 0x1d⟩,
      ⟨0, 6, extendPacket2 0x37c⟩,
      ⟨1, 2, extendPacket2 0x7d6⟩,
      ⟨1, 4, extendPacket2 0x602⟩,
      ⟨1, 5, extendPacket2 0x2b5⟩,
      ⟨1, 6, extendPacket2 0x2b5⟩,
      ⟨2, 3, extendPacket2 0x1c9⟩,
      ⟨2, 5, extendPacket2 0x4aa⟩,
      ⟨2, 6, extendPacket2 0x361⟩,
      ⟨3, 5, extendPacket2 0x4aa⟩,
      ⟨4, 5, extendPacket2 0x4aa⟩,
      ⟨4, 6, extendPacket2 0x2a8⟩,
      ⟨5, 6, extendPacket2 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1c, extendPacket2 0x5e, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x82, extendPacket2 0x60, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x75, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x65, extendPacket2 0x3, extendPacket2 0x2409⟩], [
      ⟨0, 1, extendPacket2 0x25e9⟩,
      ⟨0, 2, extendPacket2 0x1c9⟩,
      ⟨0, 4, extendPacket2 0x1d⟩,
      ⟨0, 5, extendPacket2 0x4b7⟩,
      ⟨0, 6, extendPacket2 0x1c9⟩,
      ⟨1, 2, extendPacket2 0x1c9⟩,
      ⟨1, 3, extendPacket2 0x1c9⟩,
      ⟨1, 4, extendPacket2 0x1d⟩,
      ⟨1, 5, extendPacket2 0x2695⟩,
      ⟨1, 6, extendPacket2 0x2a8⟩,
      ⟨2, 3, extendPacket2 0x1c9⟩,
      ⟨2, 5, extendPacket2 0x4aa⟩,
      ⟨2, 6, extendPacket2 0x361⟩,
      ⟨3, 6, extendPacket2 0x2a8⟩,
      ⟨4, 5, extendPacket2 0x4aa⟩,
      ⟨4, 6, extendPacket2 0x2a8⟩,
      ⟨5, 6, extendPacket2 0x2420⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4262

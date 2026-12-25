import Levine.ChartWalshData.SignedPivot5_3827Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot5_3827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x128], 8, ![
    ⟨extendPacket2 0x131, extendPacket2 0x1601⟩,
    ⟨extendPacket2 0x162, extendPacket2 0x2022⟩,
    ⟨extendPacket2 0x174, extendPacket2 0x3e28⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1604⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x1610⟩,
    ⟨extendPacket2 0x1a0, extendPacket2 0x5040⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1300⟩,
    ⟨extendPacket2 0x1c8, extendPacket2 0x2a80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x83, extendPacket2 0x13, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x1e, extendPacket2 0x1e1e⟩,
      ⟨extendPacket2 0x51, extendPacket2 0x29, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x2c, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x1e3, extendPacket2 0x3b, extendPacket2 0x660⟩], [
      ⟨0, 1, extendPacket2 0x3b7⟩,
      ⟨0, 2, extendPacket2 0x1de2⟩,
      ⟨0, 3, extendPacket2 0x39d⟩,
      ⟨0, 4, extendPacket2 0x39d⟩,
      ⟨0, 5, extendPacket2 0x445d⟩,
      ⟨0, 7, extendPacket2 0xf08⟩,
      ⟨1, 2, extendPacket2 0x2b9f⟩,
      ⟨1, 3, extendPacket2 0x3b7⟩,
      ⟨1, 5, extendPacket2 0x115d⟩,
      ⟨1, 7, extendPacket2 0x233d⟩,
      ⟨2, 3, extendPacket2 0xb15⟩,
      ⟨2, 4, extendPacket2 0x39d⟩,
      ⟨2, 5, extendPacket2 0x4b7f⟩,
      ⟨2, 7, extendPacket2 0x2720⟩,
      ⟨3, 4, extendPacket2 0x39d⟩,
      ⟨3, 5, extendPacket2 0x39d⟩,
      ⟨3, 7, extendPacket2 0xf08⟩,
      ⟨4, 5, extendPacket2 0x12c0⟩,
      ⟨4, 7, extendPacket2 0xf08⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e7, extendPacket2 0xf, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x1e5, extendPacket2 0x25, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x160, extendPacket2 0x28, extendPacket2 0x4444⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x2a, extendPacket2 0x606⟩], [
      ⟨0, 1, extendPacket2 0x7aa⟩,
      ⟨0, 2, extendPacket2 0x8a2⟩,
      ⟨0, 5, extendPacket2 0x4040⟩,
      ⟨0, 7, extendPacket2 0xf08⟩,
      ⟨1, 2, extendPacket2 0x2b9f⟩,
      ⟨1, 3, extendPacket2 0x39d⟩,
      ⟨1, 5, extendPacket2 0x2a⟩,
      ⟨1, 7, extendPacket2 0x233d⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 5, extendPacket2 0x4b7f⟩,
      ⟨2, 7, extendPacket2 0x2720⟩,
      ⟨3, 5, extendPacket2 0x4040⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x45, extendPacket2 0x5, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x1f3, extendPacket2 0x23, extendPacket2 0x2222⟩], [
      ⟨0, 1, extendPacket2 0x2a⟩,
      ⟨0, 2, extendPacket2 0x2a⟩,
      ⟨0, 7, extendPacket2 0xf08⟩,
      ⟨1, 2, extendPacket2 0xb3f⟩,
      ⟨1, 5, extendPacket2 0x208a⟩,
      ⟨1, 7, extendPacket2 0x233d⟩,
      ⟨2, 5, extendPacket2 0x3b7⟩,
      ⟨2, 7, extendPacket2 0x2720⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b4, extendPacket2 0xc, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x1f7, extendPacket2 0x17, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x32, extendPacket2 0x2222⟩], [
      ⟨0, 1, extendPacket2 0x2a⟩,
      ⟨0, 2, extendPacket2 0x2a⟩,
      ⟨0, 7, extendPacket2 0xf08⟩,
      ⟨1, 2, extendPacket2 0xb3f⟩,
      ⟨1, 3, extendPacket2 0x20a0⟩,
      ⟨1, 4, extendPacket2 0x20a0⟩,
      ⟨1, 5, extendPacket2 0x208a⟩,
      ⟨1, 7, extendPacket2 0x233d⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 4, extendPacket2 0x888⟩,
      ⟨2, 5, extendPacket2 0x3b7⟩,
      ⟨2, 7, extendPacket2 0x2720⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3827

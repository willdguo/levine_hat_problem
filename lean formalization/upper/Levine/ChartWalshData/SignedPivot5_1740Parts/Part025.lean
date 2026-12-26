import Levine.ChartWalshData.SignedPivot5_1740Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_1740

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 9 2 [0x1df015801b701b1], 3, ![
    ⟨extendPacket2 0x3000100030002, extendPacket2 0x3333555533336666⟩,
    ⟨extendPacket2 0x5000400050008, extendPacket2 0x2d2d78782d2d7f80⟩,
    ⟨extendPacket2 0x9001800080011, extendPacket2 0x2ad57f847f805551⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3000100030011, extendPacket2 0x1000100010004, extendPacket2 0x330144103301441⟩,
      ⟨extendPacket2 0x6000400060013, extendPacket2 0x3000200030005, extendPacket2 0x618186006183003⟩,
      ⟨extendPacket2 0x9001900080019, extendPacket2 0x4000500040006, extendPacket2 0x2d00a41078020c1⟩,
      ⟨extendPacket2 0xc001c000d001b, extendPacket2 0x6000600060007, extendPacket2 0x7f8066002a80483⟩], [
      ⟨0, 1, extendPacket2 0x2d7865842d78208a⟩,
      ⟨0, 2, extendPacket2 0x28287e2b28281688⟩,
      ⟨1, 2, extendPacket2 0x25da5b2425da0666⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5000500050002, extendPacket2 0x2000300020001, extendPacket2 0x2d000c212d000660⟩,
      ⟨extendPacket2 0xa0018000b0008, extendPacket2 0x5000400050002, extendPacket2 0x9421e000c121e00⟩,
      ⟨extendPacket2 0xf001d000e000a, extendPacket2 0x7000700070003, extendPacket2 0x2442122121121860⟩], [
      ⟨0, 1, extendPacket2 0x7d2658407d20a20⟩,
      ⟨0, 2, extendPacket2 0x28287e2b28281688⟩,
      ⟨1, 2, extendPacket2 0xf705b240f700666⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1740

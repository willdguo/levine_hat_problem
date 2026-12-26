import Levine.ChartWalshData.SignedPivot5_695Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 9 2 [0x1dc01dc003c01dd], 3, ![
    ⟨extendPacket3 0x1000100010002, extendPacket3 0x5555555555556666⟩,
    ⟨extendPacket3 0xc000c000c0009, extendPacket3 0x7f807f807f82ad5⟩,
    ⟨extendPacket3 0x14001400140011, extendPacket3 0x787c787c787c5551⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1000100010013, extendPacket3 0x1000100010005, extendPacket3 0x5500550055001122⟩,
      ⟨extendPacket3 0xc000c000c0018, extendPacket3 0x2000200020006, extendPacket3 0x780078007801980⟩,
      ⟨extendPacket3 0xd000d000d001a, extendPacket3 0x3000300030007, extendPacket3 0x2a802a802a808a2⟩,
      ⟨extendPacket3 0x14001400140013, extendPacket3 0x4000400040005, extendPacket3 0x5028502850280000⟩], [
      ⟨0, 1, extendPacket3 0x1fe01fe01fe049e3⟩,
      ⟨0, 2, extendPacket3 0x51c851c851c831c9⟩,
      ⟨1, 2, extendPacket3 0x1169116911697168⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x15001500150002, extendPacket3 0x5000500050001, extendPacket3 0x2d002d002d006060⟩,
      ⟨extendPacket3 0x18001800180009, extendPacket3 0x6000600060002, extendPacket3 0x7800780078020c1⟩,
      ⟨extendPacket3 0x1900190019000b, extendPacket3 0x7000700070003, extendPacket3 0x2a802a802a8040a1⟩], [
      ⟨0, 1, extendPacket3 0x37c837c837c820a0⟩,
      ⟨0, 2, extendPacket3 0x1ca01ca01ca22cd⟩,
      ⟨1, 2, extendPacket3 0x394139413941626c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_695

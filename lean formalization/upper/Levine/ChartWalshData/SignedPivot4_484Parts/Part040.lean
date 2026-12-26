import Levine.ChartWalshData.SignedPivot4_484Parts.Part039

namespace Levine.ChartWalshPrice.SignedPivot4_484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 8 2 [0x7f007f00350094], 3, ![
    ⟨extendPacket6 0x3000300020001, extendPacket6 0x3333333366665555⟩,
    ⟨extendPacket6 0x9000900050002, extendPacket6 0x2ad52ad52d2d6666⟩,
    ⟨extendPacket6 0x11001100080008, extendPacket6 0x555155517f807f80⟩], [
    ⟨16, [
      ⟨extendPacket6 0xa000a00020009, extendPacket6 0x3000300010005, extendPacket6 0x1122112266000055⟩,
      ⟨extendPacket6 0x1100110005000a, extendPacket6 0x4000400020006, extendPacket6 0x5500550024090066⟩,
      ⟨extendPacket6 0x120012000d000b, extendPacket6 0x5000500060007, extendPacket6 0x4422442242090033⟩], [
      ⟨0, 1, extendPacket6 0x507a507a078034f7⟩,
      ⟨0, 2, extendPacket6 0x57fa57fa63152406⟩,
      ⟨1, 2, extendPacket6 0x3300330605d1405⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x180018000a0003, extendPacket6 0x6000600050003, extendPacket6 0x4c804c8010c23300⟩,
      ⟨extendPacket6 0x1b001b000f0008, extendPacket6 0x7000700070004, extendPacket6 0x4c804c8010c23300⟩], [
      ⟨0, 1, extendPacket6 0x1cc91cc95c427088⟩,
      ⟨0, 2, extendPacket6 0x64c964c90c1c530e⟩,
      ⟨1, 2, extendPacket6 0x300330035496630d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x3000300070001, extendPacket6 0x1000100030001, extendPacket6 0x221122114b004444⟩,
      ⟨extendPacket6 0x9000900080002, extendPacket6 0x2000200040002, extendPacket6 0x221122114b004444⟩], [
      ⟨0, 1, extendPacket6 0x63496349780070cc⟩,
      ⟨0, 2, extendPacket6 0x25c025c63152406⟩,
      ⟨1, 2, extendPacket6 0x33003302b161405⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_484

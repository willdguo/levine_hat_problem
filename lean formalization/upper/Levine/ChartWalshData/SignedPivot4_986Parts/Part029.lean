import Levine.ChartWalshData.SignedPivot4_986Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_986

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x860086008600860057004400d50035, 0x9b009b009b009b004b005800990079], 3, ![
    ⟨extendPacket3 0x70007000700070003000100020002, extendPacket3 0x4b4b4b4b4b4b4b4b3333555566666666⟩,
    ⟨extendPacket3 0xec00ec00ec00ec00db004d006900c7, extendPacket3 0x1b801b801b801b84aa7519d29b54d5b⟩,
    ⟨extendPacket3 0x38003800380038006200f600ea00e6, extendPacket3 0x7fd47fd47fd47fd46506185a1fa6185e⟩], [
    ⟨8, [
      ⟨extendPacket3 0x70007000700070003000100ea00e6, extendPacket3 0x10001000100010001000100040004, extendPacket3 0x48034803480348032121111119801818⟩,
      ⟨extendPacket3 0x3800380038003800db00f600e800e4, extendPacket3 0x40004000400040002000400050005, extendPacket3 0x780078007800780040a1181819801818⟩,
      ⟨extendPacket3 0x3f003f003f003f00d800f700ea00e6, extendPacket3 0x50005000500050003000500040004, extendPacket3 0x30033003300330036180090900000000⟩], [
      ⟨0, 1, extendPacket3 0x78007800780078041af005a1c041844⟩,
      ⟨0, 2, extendPacket3 0x79ab79ab79ab79ab008f1925318c15d9⟩,
      ⟨1, 2, extendPacket3 0x309030903090309205b047464040464⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_986

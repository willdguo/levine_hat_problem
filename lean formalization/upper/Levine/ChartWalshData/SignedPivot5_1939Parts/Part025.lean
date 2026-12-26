import Levine.ChartWalshData.SignedPivot5_1939Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_1939

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0xde00d8], 8, ![
    ⟨extendPacket2 0x1390139, extendPacket2 0x2810281⟩,
    ⟨extendPacket2 0x17a00b2, extendPacket2 0x30a27222⟩,
    ⟨extendPacket2 0xec0124, extendPacket2 0x12a85028⟩,
    ⟨extendPacket2 0x1d801d8, extendPacket2 0x42844284⟩,
    ⟨extendPacket2 0x1480148, extendPacket2 0x56905690⟩,
    ⟨extendPacket2 0x1680168, extendPacket2 0x56c056c0⟩,
    ⟨extendPacket2 0xc000c0, extendPacket2 0x15001500⟩,
    ⟨extendPacket2 0x1000100, extendPacket2 0x28002800⟩], [
    ⟨16, [
      ⟨extendPacket2 0x430124, extendPacket2 0x30004, extendPacket2 0x30035028⟩,
      ⟨extendPacket2 0x134001d, extendPacket2 0xc0005, extendPacket2 0x50284209⟩,
      ⟨extendPacket2 0xd00fc, extendPacket2 0xd000c, extendPacket2 0x2d120c⟩,
      ⟨extendPacket2 0x4e01c5, extendPacket2 0xe000d, extendPacket2 0x6006002d⟩], [
      ⟨0, 1, extendPacket2 0x3b2f4074⟩,
      ⟨0, 2, extendPacket2 0xdf0000⟩,
      ⟨0, 3, extendPacket2 0xdf0257⟩,
      ⟨1, 2, extendPacket2 0x39870000⟩,
      ⟨1, 3, extendPacket2 0x7b8e1170⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1939

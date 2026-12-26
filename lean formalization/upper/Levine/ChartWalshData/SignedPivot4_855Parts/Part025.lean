import Levine.ChartWalshData.SignedPivot4_855Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_855

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0xf100f100f100310082003300f50022, 0x6e006e006e003e003d003c006a00bd], 3, ![
    ⟨extendPacket2 0x60006000600060005000300050005, extendPacket2 0x1e1e1e1e1e1e1e1e2d2d33332d2d2d2d⟩,
    ⟨extendPacket2 0xa000a000a000a00ce000c000a0009, extendPacket2 0x19e619e619e619e60c9e07f819e62ad5⟩,
    ⟨extendPacket2 0x1100110011001300da001500110011, extendPacket2 0x555155515551333774e22d2955515551⟩], [
    ⟨16, [
      ⟨extendPacket2 0xc000c000c000c00050016000f0018, extendPacket2 0x30003000300030001000500030006, extendPacket2 0x6180618061807800c21121230485280⟩,
      ⟨extendPacket2 0x1b001b001b0013001400190014001d, extendPacket2 0x60006000600040006000600050007, extendPacket2 0x4b004b004b03300186002d050505280⟩,
      ⟨extendPacket2 0x1d001d001d001f0011001a001e0018, extendPacket2 0x70007000700070007000700070006, extendPacket2 0x2a802a802a83480144110c260180000⟩], [
      ⟨0, 1, extendPacket2 0x10f110f110f1311618035afb055046c3⟩,
      ⟨0, 2, extendPacket2 0x167c167c167c26c6187b0078214e50c7⟩,
      ⟨1, 2, extendPacket2 0x121412141214239605280037575c040f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_855

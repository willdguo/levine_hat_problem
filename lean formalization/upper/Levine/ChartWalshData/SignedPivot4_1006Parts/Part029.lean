import Levine.ChartWalshData.SignedPivot4_1006Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_1006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x55005500550055003500d700120047, 0xdb00db00db00db00bb00c8006c0059], 3, ![
    ⟨extendPacket3 0x460046004600460007000300010006, extendPacket3 0x1b1e1b1e1b1e1b1e4b4b333355551e1e⟩,
    ⟨extendPacket3 0xee00ee00ee00ee00de005800c90098, extendPacket3 0x6dfe6dfe6dfe6dfe6daa7a8426e576b4⟩,
    ⟨extendPacket3 0x8f008f008f008f006600f400da00ea, extendPacket3 0x3dfb3dfb3dfb3dfb1b4e741c15d21586⟩], [
    ⟨8, [
      ⟨extendPacket3 0xa800a800a800a80007000300c80006, extendPacket3 0x30003000300030001000100030001, extendPacket3 0x66006600660066004848003333000c0c⟩,
      ⟨extendPacket3 0x8f008f008f008f00b8005b00130074, extendPacket3 0x40004000400040006000300060007, extendPacket3 0x24092409240924096060003333000c0c⟩,
      ⟨extendPacket3 0x2700270027002700bf000300c80006, extendPacket3 0x70007000700070007000100030001, extendPacket3 0x42094209420942092828000000000000⟩], [
      ⟨0, 1, extendPacket3 0x1029102910291029683e542b2ad20d8a⟩,
      ⟨0, 2, extendPacket3 0x2625262526252625087a528011e10ea8⟩,
      ⟨1, 2, extendPacket3 0x7405740574057405405312736a59020f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1006

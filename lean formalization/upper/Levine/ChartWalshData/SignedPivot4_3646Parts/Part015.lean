import Levine.ChartWalshData.SignedPivot4_3646Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_3646

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3646 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1, 0x12, 0x8c], 5, ![
    ⟨extendPacket0 0x6c, extendPacket0 0x498⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6512⟩,
    ⟨extendPacket0 0x41, extendPacket0 0x5651⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x360⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x1884⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0x3, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x9, extendPacket0 0x348⟩,
      ⟨extendPacket0 0x12, extendPacket0 0xa, extendPacket0 0x4242⟩], [
      ⟨0, 1, extendPacket0 0x408f⟩,
      ⟨0, 2, extendPacket0 0x240⟩,
      ⟨0, 3, extendPacket0 0x1b⟩,
      ⟨1, 2, extendPacket0 0x1224⟩,
      ⟨1, 3, extendPacket0 0x415b⟩,
      ⟨1, 4, extendPacket0 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3646

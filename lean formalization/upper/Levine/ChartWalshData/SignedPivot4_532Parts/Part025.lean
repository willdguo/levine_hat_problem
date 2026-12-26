import Levine.ChartWalshData.SignedPivot4_532Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x360016, 0x180038], 3, ![
    ⟨extendPacket2 0x1001b, extendPacket2 0x55554cb7⟩,
    ⟨extendPacket2 0xe500ee, extendPacket2 0x390d75be⟩,
    ⟨extendPacket2 0x3e00dd, extendPacket2 0x61aa46b9⟩], [
    ⟨16, [
      ⟨extendPacket2 0x100ee, extendPacket2 0x10002, extendPacket2 0x50056180⟩,
      ⟨extendPacket2 0xe50028, extendPacket2 0x20007, extendPacket2 0x28056180⟩,
      ⟨extendPacket2 0xe400ee, extendPacket2 0x30002, extendPacket2 0x48480000⟩,
      ⟨extendPacket2 0x3f00ee, extendPacket2 0x50002, extendPacket2 0x30480000⟩], [
      ⟨0, 1, extendPacket2 0x294f6349⟩,
      ⟨0, 2, extendPacket2 0x14d01ca⟩,
      ⟨1, 2, extendPacket2 0x711d6943⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_532

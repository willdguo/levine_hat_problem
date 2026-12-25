import Levine.ChartWalshData.SignedPivot4_279Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot4_279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x32, 0x9c], 3, ![
    ⟨extendPacket5 0x1, extendPacket5 0x5555⟩,
    ⟨extendPacket5 0x56, extendPacket5 0x1d5a⟩,
    ⟨extendPacket5 0xfc, extendPacket5 0x40ec⟩], [
    ⟨8, [
      ⟨extendPacket5 0x1, extendPacket5 0x1, extendPacket5 0x4114⟩,
      ⟨extendPacket5 0xfc, extendPacket5 0x4, extendPacket5 0x408c⟩,
      ⟨extendPacket5 0xfd, extendPacket5 0x5, extendPacket5 0x198⟩], [
      ⟨0, 1, extendPacket5 0x26c⟩,
      ⟨0, 2, extendPacket5 0x4ad6⟩,
      ⟨1, 2, extendPacket5 0x145⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_279

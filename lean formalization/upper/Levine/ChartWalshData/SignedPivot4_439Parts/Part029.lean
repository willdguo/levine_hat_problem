import Levine.ChartWalshData.SignedPivot4_439Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xb1, 0x2c], 3, ![
    ⟨extendPacket3 0x2, extendPacket3 0x6666⟩,
    ⟨extendPacket3 0x6b, extendPacket3 0x4dd3⟩,
    ⟨extendPacket3 0xe, extendPacket3 0x619e⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2, extendPacket3 0x1, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x4, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x5, extendPacket3 0x1e0⟩], [
      ⟨0, 1, extendPacket3 0x219a⟩,
      ⟨0, 2, extendPacket3 0x6c72⟩,
      ⟨1, 2, extendPacket3 0x3602⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x69, extendPacket3 0x3, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0x65, extendPacket3 0x6, extendPacket3 0x2805⟩], [
      ⟨0, 1, extendPacket3 0x388b⟩,
      ⟨0, 2, extendPacket3 0x2487⟩,
      ⟨1, 2, extendPacket3 0x2e03⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_439

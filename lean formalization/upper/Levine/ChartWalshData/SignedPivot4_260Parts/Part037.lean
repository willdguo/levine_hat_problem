import Levine.ChartWalshData.SignedPivot4_260Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_260

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x21], 7, ![
    ⟨extendPacket5 0x92, extendPacket5 0x7e02⟩,
    ⟨extendPacket5 0x84, extendPacket5 0x6018⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0x71, extendPacket5 0x5601⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x340⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x1b20⟩], [
    ⟨16, [
      ⟨extendPacket5 0x84, extendPacket5 0x2, extendPacket5 0x6018⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x3, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x2d00⟩,
      ⟨extendPacket5 0x31, extendPacket5 0x30, extendPacket5 0x5500⟩], [
      ⟨0, 1, extendPacket5 0x7818⟩,
      ⟨0, 2, extendPacket5 0x2e48⟩,
      ⟨0, 4, extendPacket5 0x5648⟩,
      ⟨0, 5, extendPacket5 0x5028⟩,
      ⟨2, 5, extendPacket5 0x303⟩,
      ⟨4, 5, extendPacket5 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0x7, extendPacket5 0x410a⟩,
      ⟨extendPacket5 0x6, extendPacket5 0xb, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x27, extendPacket5 0x33, extendPacket5 0x4b00⟩], [
      ⟨0, 1, extendPacket5 0x6001⟩,
      ⟨0, 2, extendPacket5 0x6302⟩,
      ⟨0, 3, extendPacket5 0x2acb⟩,
      ⟨0, 4, extendPacket5 0x2828⟩,
      ⟨0, 5, extendPacket5 0x4fa9⟩,
      ⟨1, 2, extendPacket5 0x2269⟩,
      ⟨1, 3, extendPacket5 0x208a⟩,
      ⟨1, 4, extendPacket5 0x62e2⟩,
      ⟨2, 5, extendPacket5 0x303⟩,
      ⟨4, 5, extendPacket5 0x780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_260

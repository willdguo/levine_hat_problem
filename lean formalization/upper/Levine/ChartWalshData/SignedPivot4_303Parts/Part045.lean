import Levine.ChartWalshData.SignedPivot4_303Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_303

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0x86], 7, ![
    ⟨extendPacket7 0x31, extendPacket7 0x5541⟩,
    ⟨extendPacket7 0x92, extendPacket7 0x7502⟩,
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x10⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x560⟩,
    ⟨extendPacket7 0xa4, extendPacket7 0x6b08⟩], [
    ⟨16, [
      ⟨extendPacket7 0x31, extendPacket7 0x1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x4, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x36, extendPacket7 0x42, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0x46, extendPacket7 0x410a⟩], [
      ⟨0, 1, extendPacket7 0x4120⟩,
      ⟨0, 2, extendPacket7 0x5500⟩,
      ⟨0, 6, extendPacket7 0x4120⟩,
      ⟨1, 2, extendPacket7 0x923⟩,
      ⟨1, 6, extendPacket7 0x780⟩,
      ⟨2, 6, extendPacket7 0xf08⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x7, extendPacket7 0x43, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0xf, extendPacket7 0x47, extendPacket7 0x4b⟩], [
      ⟨0, 2, extendPacket7 0x61⟩,
      ⟨1, 2, extendPacket7 0x323⟩,
      ⟨1, 6, extendPacket7 0x780⟩,
      ⟨2, 6, extendPacket7 0x508⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_303

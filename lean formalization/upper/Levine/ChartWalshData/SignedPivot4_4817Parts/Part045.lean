import Levine.ChartWalshData.SignedPivot4_4817Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_4817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0xed], 7, ![
    ⟨extendPacket7 0x8a, extendPacket7 0x6b82⟩,
    ⟨extendPacket7 0xf1, extendPacket7 0x2201⟩,
    ⟨extendPacket7 0x94, extendPacket7 0xa08⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x7604⟩,
    ⟨extendPacket7 0xd0, extendPacket7 0x7610⟩,
    ⟨extendPacket7 0xa0, extendPacket7 0x7320⟩,
    ⟨extendPacket7 0xe8, extendPacket7 0x8c0⟩], [
    ⟨16, [
      ⟨extendPacket7 0x21, extendPacket7 0x12, extendPacket7 0x4411⟩,
      ⟨extendPacket7 0x84, extendPacket7 0x1c, extendPacket7 0xa14⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x2b, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x2e, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x5f, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x487c⟩,
      ⟨0, 2, extendPacket7 0x2a42⟩,
      ⟨0, 3, extendPacket7 0x4c68⟩,
      ⟨0, 4, extendPacket7 0x4d4a⟩,
      ⟨0, 5, extendPacket7 0x495e⟩,
      ⟨0, 6, extendPacket7 0x122⟩,
      ⟨1, 3, extendPacket7 0x461d⟩,
      ⟨1, 4, extendPacket7 0x414⟩,
      ⟨1, 6, extendPacket7 0x23f⟩,
      ⟨2, 3, extendPacket7 0x2a42⟩,
      ⟨2, 4, extendPacket7 0x414⟩,
      ⟨3, 4, extendPacket7 0x414⟩,
      ⟨3, 5, extendPacket7 0x414⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1e, extendPacket7 0x5, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0xe1, extendPacket7 0x1a, extendPacket7 0x2211⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x1d, extendPacket7 0x198⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x47, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x6123⟩,
      ⟨0, 3, extendPacket7 0x2d89⟩,
      ⟨0, 4, extendPacket7 0x27fc⟩,
      ⟨0, 6, extendPacket7 0x122⟩,
      ⟨1, 2, extendPacket7 0x2037⟩,
      ⟨1, 3, extendPacket7 0x4209⟩,
      ⟨1, 4, extendPacket7 0x23f⟩,
      ⟨1, 6, extendPacket7 0x23f⟩,
      ⟨2, 3, extendPacket7 0x84a⟩,
      ⟨2, 4, extendPacket7 0x23f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xb, extendPacket7 0x33, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x5a, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x69, extendPacket7 0x66⟩], [
      ⟨0, 1, extendPacket7 0xab7⟩,
      ⟨0, 2, extendPacket7 0x2a80⟩,
      ⟨0, 3, extendPacket7 0x161f⟩,
      ⟨0, 4, extendPacket7 0x4d6⟩,
      ⟨0, 5, extendPacket7 0x12c9⟩,
      ⟨0, 6, extendPacket7 0xb57⟩,
      ⟨1, 2, extendPacket7 0x2a42⟩,
      ⟨1, 3, extendPacket7 0x23f⟩,
      ⟨1, 5, extendPacket7 0x23f⟩,
      ⟨1, 6, extendPacket7 0x2fd⟩,
      ⟨2, 6, extendPacket7 0xab7⟩,
      ⟨3, 4, extendPacket7 0x23f⟩,
      ⟨3, 5, extendPacket7 0x23f⟩,
      ⟨4, 5, extendPacket7 0x23f⟩,
      ⟨4, 6, extendPacket7 0x2fd⟩,
      ⟨5, 6, extendPacket7 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2a, extendPacket7 0x21, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x15, extendPacket7 0x36, extendPacket7 0x2121⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x42, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0xef, extendPacket7 0x7, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x42cb⟩,
      ⟨0, 2, extendPacket7 0x122⟩,
      ⟨0, 4, extendPacket7 0x2208⟩,
      ⟨0, 5, extendPacket7 0x2ba2⟩,
      ⟨0, 6, extendPacket7 0x2a80⟩,
      ⟨1, 2, extendPacket7 0x2a42⟩,
      ⟨1, 3, extendPacket7 0x4422⟩,
      ⟨1, 4, extendPacket7 0x62b⟩,
      ⟨1, 5, extendPacket7 0x23f⟩,
      ⟨2, 5, extendPacket7 0x122⟩,
      ⟨4, 5, extendPacket7 0x122⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4817

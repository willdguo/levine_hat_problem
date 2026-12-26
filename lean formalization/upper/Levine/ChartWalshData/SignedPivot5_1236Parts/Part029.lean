import Levine.ChartWalshData.SignedPivot5_1236Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_1236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0xda0197], 3, ![
    ⟨extendPacket3 0x10003, extendPacket3 0x55553333⟩,
    ⟨extendPacket3 0xa0008, extendPacket3 0x19e67f80⟩,
    ⟨extendPacket3 0x120011, extendPacket3 0x66625551⟩], [
    ⟨16, [
      ⟨extendPacket3 0x120011, extendPacket3 0x40004, extendPacket3 0x44224411⟩,
      ⟨extendPacket3 0x130012, extendPacket3 0x50005, extendPacket3 0x334422⟩,
      ⟨extendPacket3 0x180019, extendPacket3 0x60006, extendPacket3 0x66000891⟩,
      ⟨extendPacket3 0x19001a, extendPacket3 0x70007, extendPacket3 0x221108a2⟩], [
      ⟨0, 1, extendPacket3 0x6790dfe⟩,
      ⟨0, 2, extendPacket3 0x33ce4384⟩,
      ⟨1, 2, extendPacket3 0x514d030f⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x10003, extendPacket3 0x10001, extendPacket3 0x44113003⟩,
      ⟨extendPacket3 0xa0008, extendPacket3 0x20002, extendPacket3 0x8a27800⟩,
      ⟨extendPacket3 0xb000b, extendPacket3 0x30003, extendPacket3 0x4cb34803⟩], [
      ⟨0, 1, extendPacket3 0xef13906⟩,
      ⟨0, 2, extendPacket3 0x11c64384⟩,
      ⟨1, 2, extendPacket3 0x514d030f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1236

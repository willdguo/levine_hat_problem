import Levine.ChartWalshData.SignedPivot4_484Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot4_484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xf200d3, 0x1d003c], 3, ![
    ⟨extendPacket2 0x50003, extendPacket2 0x2d2d3333⟩,
    ⟨extendPacket2 0x13000c, extendPacket2 0x333707f8⟩,
    ⟨extendPacket2 0x220015, extendPacket2 0x66562d29⟩], [
    ⟨16, [
      ⟨extendPacket2 0x5000f, extendPacket2 0x10003, extendPacket2 0x28052442⟩,
      ⟨extendPacket2 0x160016, extendPacket2 0x30005, extendPacket2 0x1e001e00⟩,
      ⟨extendPacket2 0x220019, extendPacket2 0x40006, extendPacket2 0x22442a80⟩,
      ⟨extendPacket2 0x31001a, extendPacket2 0x60007, extendPacket2 0x144110c2⟩], [
      ⟨0, 1, extendPacket2 0x1a11168c⟩,
      ⟨0, 2, extendPacket2 0x24b42cca⟩,
      ⟨1, 2, extendPacket2 0x12e10c40⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x27000c, extendPacket2 0x50002, extendPacket2 0x48480528⟩,
      ⟨extendPacket2 0x340015, extendPacket2 0x70004, extendPacket2 0x48480528⟩], [
      ⟨0, 1, extendPacket2 0xcce090d⟩,
      ⟨0, 2, extendPacket2 0x10070158⟩,
      ⟨1, 2, extendPacket2 0x44cd1439⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_484

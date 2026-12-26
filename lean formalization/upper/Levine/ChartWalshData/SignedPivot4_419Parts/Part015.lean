import Levine.ChartWalshData.SignedPivot4_419Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 419 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x420042, 0x950094], 3, ![
    ⟨extendPacket0 0x50001, extendPacket0 0x2d2d5555⟩,
    ⟨extendPacket0 0x4200ef, extendPacket0 0x67261dab⟩,
    ⟨extendPacket0 0x81003c, extendPacket0 0x7d4507cc⟩], [
    ⟨16, [
      ⟨extendPacket0 0x50001, extendPacket0 0x10001, extendPacket0 0x28281441⟩,
      ⟨extendPacket0 0x42003c, extendPacket0 0x20004, extendPacket0 0x222204c8⟩,
      ⟨extendPacket0 0x47003d, extendPacket0 0x30005, extendPacket0 0xa0a1089⟩], [
      ⟨0, 1, extendPacket0 0x6a7f0348⟩,
      ⟨0, 2, extendPacket0 0x40b615c0⟩,
      ⟨1, 2, extendPacket0 0x3d4141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_419

import Levine.ChartWalshData.SignedPivot5_2605Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_2605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2605 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x162, 0x14, 0xe9], 6, ![
    ⟨extendPacket0 0x1d, extendPacket0 0x52a9⟩,
    ⟨extendPacket0 0x1b4, extendPacket0 0x12c⟩,
    ⟨extendPacket0 0xd6, extendPacket0 0x120a⟩,
    ⟨extendPacket0 0x148, extendPacket0 0xa90⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x73c0⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x7c00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x1, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0xb, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0xe, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x1a, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x16c1⟩,
      ⟨0, 2, extendPacket0 0x144c⟩,
      ⟨0, 3, extendPacket0 0x149d⟩,
      ⟨0, 4, extendPacket0 0x1508⟩,
      ⟨1, 2, extendPacket0 0x318⟩,
      ⟨2, 3, extendPacket0 0xcc1⟩,
      ⟨3, 4, extendPacket0 0xc10⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2605

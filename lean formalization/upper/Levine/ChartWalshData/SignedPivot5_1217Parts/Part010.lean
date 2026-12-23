import Levine.ChartWalshData.SignedPivot5_1217Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_1217

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1217 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x12], 8, ![
    ⟨extendPacket0 0xc1, extendPacket0 0x5005⟩,
    ⟨extendPacket0 0x164, extendPacket0 0x2008⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x7a80⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x5810⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x5820⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x500⟩,
    ⟨extendPacket0 0x140, extendPacket0 0x5840⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x4, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x72, extendPacket0 0x8, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0xd, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x64, extendPacket0 0x12, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x17, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1fa, extendPacket0 0x1c, extendPacket0 0x4092⟩], [
      ⟨0, 1, extendPacket0 0x6079⟩,
      ⟨0, 2, extendPacket0 0x7878⟩,
      ⟨0, 3, extendPacket0 0x15f3⟩,
      ⟨0, 4, extendPacket0 0x4803⟩,
      ⟨1, 2, extendPacket0 0x388b⟩,
      ⟨1, 4, extendPacket0 0x8f0⟩,
      ⟨2, 3, extendPacket0 0x7708⟩,
      ⟨2, 4, extendPacket0 0x307b⟩,
      ⟨3, 4, extendPacket0 0x40f3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1217

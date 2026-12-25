import Levine.ChartWalshData.SignedPivot6_67Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_67

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 67 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 10 0 [0x193, 0x2c4, 0x268], 7, ![
    ⟨extendPacket0 0x279, extendPacket0 0x3e81⟩,
    ⟨extendPacket0 0x1da, extendPacket0 0x1a82⟩,
    ⟨extendPacket0 0x28, extendPacket0 0x7f90⟩,
    ⟨extendPacket0 0x3ec, extendPacket0 0x1088⟩,
    ⟨extendPacket0 0x298, extendPacket0 0x6a84⟩,
    ⟨extendPacket0 0x388, extendPacket0 0x68a0⟩,
    ⟨extendPacket0 0x240, extendPacket0 0x1440⟩], [
    ⟨16, [
      ⟨extendPacket0 0x28, extendPacket0 0x4, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0xb, extendPacket0 0x483⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0x11, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x2ff, extendPacket0 0x1f, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x451⟩,
      ⟨0, 2, extendPacket0 0x552e⟩,
      ⟨0, 3, extendPacket0 0x451⟩,
      ⟨0, 4, extendPacket0 0x105b⟩,
      ⟨1, 2, extendPacket0 0x1af⟩,
      ⟨1, 4, extendPacket0 0xbf⟩,
      ⟨2, 3, extendPacket0 0x307⟩,
      ⟨2, 4, extendPacket0 0x4124⟩,
      ⟨3, 4, extendPacket0 0x217⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_67

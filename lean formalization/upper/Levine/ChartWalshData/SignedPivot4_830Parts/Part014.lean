import Levine.ChartWalshData.SignedPivot4_830Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 830 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xa2, 0x99], 6, ![
    ⟨extendPacket0 0xac, extendPacket0 0x5b88⟩,
    ⟨extendPacket0 0xb9, extendPacket0 0x76a1⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f84⟩,
    ⟨extendPacket0 0x7a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x130⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x22c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x15, extendPacket0 0x3, extendPacket0 0x909⟩,
      ⟨extendPacket0 0xa1, extendPacket0 0x6, extendPacket0 0x924⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x7, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x1e2⟩,
      ⟨0, 2, extendPacket0 0x9dd⟩,
      ⟨1, 2, extendPacket0 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x4, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x1c, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x2d, extendPacket0 0x1806⟩], [
      ⟨0, 1, extendPacket0 0x2440⟩,
      ⟨0, 2, extendPacket0 0x405⟩,
      ⟨0, 3, extendPacket0 0x1a83⟩,
      ⟨0, 4, extendPacket0 0x282⟩,
      ⟨0, 5, extendPacket0 0x3997⟩,
      ⟨1, 3, extendPacket0 0x648⟩,
      ⟨1, 4, extendPacket0 0x4ca⟩,
      ⟨2, 4, extendPacket0 0xcf⟩,
      ⟨2, 5, extendPacket0 0x11c⟩,
      ⟨3, 4, extendPacket0 0xcf⟩,
      ⟨3, 5, extendPacket0 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_830

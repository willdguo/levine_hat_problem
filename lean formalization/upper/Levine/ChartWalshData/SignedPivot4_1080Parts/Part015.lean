import Levine.ChartWalshData.SignedPivot4_1080Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_1080

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1080 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xa1], 7, ![
    ⟨extendPacket0 0xb2, extendPacket0 0x7f02⟩,
    ⟨extendPacket0 0xe4, extendPacket0 0x6408⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x4⟩,
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x510⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x1960⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xa4, extendPacket0 0x22, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x2b, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x7d28⟩,
      ⟨0, 2, extendPacket0 0x7800⟩,
      ⟨0, 3, extendPacket0 0x1d29⟩,
      ⟨0, 5, extendPacket0 0x5c11⟩,
      ⟨1, 3, extendPacket0 0x49b⟩,
      ⟨1, 5, extendPacket0 0x25a2⟩,
      ⟨3, 5, extendPacket0 0x1b3⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb2, extendPacket0 0x1, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x23, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0x1b30⟩,
      ⟨0, 5, extendPacket0 0x3a09⟩,
      ⟨1, 5, extendPacket0 0x25a2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1080

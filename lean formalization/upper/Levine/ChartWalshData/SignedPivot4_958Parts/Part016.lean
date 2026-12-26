import Levine.ChartWalshData.SignedPivot4_958Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_958

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 958 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0xe4], 3, ![
    ⟨extendPacket0 0x2, extendPacket0 0x6666⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5551⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2, extendPacket0 0x1, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x4, extendPacket0 0x5050⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x7, extendPacket0 0x4830⟩], [
      ⟨0, 1, extendPacket0 0x3920⟩,
      ⟨0, 2, extendPacket0 0x19f8⟩,
      ⟨1, 2, extendPacket0 0x183a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa, extendPacket0 0x3, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x5, extendPacket0 0x3030⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x6, extendPacket0 0x2850⟩], [
      ⟨0, 1, extendPacket0 0x3920⟩,
      ⟨0, 2, extendPacket0 0x19f8⟩,
      ⟨1, 2, extendPacket0 0x183a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_958

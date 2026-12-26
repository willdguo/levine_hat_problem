import Levine.ChartWalshData.SignedPivot4_947Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_947

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x35], 3, ![
    ⟨extendPacket1 0x2, extendPacket1 0x6666⟩,
    ⟨extendPacket1 0x5, extendPacket1 0x2d2d⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2, extendPacket1 0x1, extendPacket1 0x2442⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x2, extendPacket1 0x2d00⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x5, extendPacket1 0x942⟩], [
      ⟨0, 1, extendPacket1 0x780⟩,
      ⟨0, 2, extendPacket1 0x2847⟩,
      ⟨1, 2, extendPacket1 0x2b16⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xd, extendPacket1 0x6, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x7, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x6889⟩,
      ⟨0, 2, extendPacket1 0x389c⟩,
      ⟨1, 2, extendPacket1 0x6044⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x7, extendPacket1 0x3, extendPacket1 0x4b00⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x4b00⟩], [
      ⟨0, 1, extendPacket1 0x3300⟩,
      ⟨0, 2, extendPacket1 0x6a21⟩,
      ⟨1, 2, extendPacket1 0x6970⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_947

import Levine.ChartWalshData.SignedPivot4_1220Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_1220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x49], 7, ![
    ⟨extendPacket1 0xfa, extendPacket1 0x5a2⟩,
    ⟨extendPacket1 0x24, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0xb9, extendPacket1 0x3081⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x7990⟩,
    ⟨extendPacket1 0x68, extendPacket1 0x79c0⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1a00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6c, extendPacket1 0x12, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x15, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x4c, extendPacket1 0x22, extendPacket1 0x1e0⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x27, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x2a⟩,
      ⟨0, 4, extendPacket1 0x152⟩,
      ⟨0, 5, extendPacket1 0x152⟩,
      ⟨1, 2, extendPacket1 0xf9⟩,
      ⟨1, 4, extendPacket1 0xf9⟩,
      ⟨1, 5, extendPacket1 0x2a⟩,
      ⟨2, 4, extendPacket1 0xd3⟩,
      ⟨2, 5, extendPacket1 0xd3⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2f, extendPacket1 0x17, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x46, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x1259⟩,
      ⟨0, 2, extendPacket1 0x181⟩,
      ⟨0, 6, extendPacket1 0xf9⟩,
      ⟨1, 2, extendPacket1 0x18d2⟩,
      ⟨1, 4, extendPacket1 0x128a⟩,
      ⟨1, 6, extendPacket1 0x2a⟩,
      ⟨2, 4, extendPacket1 0x181⟩,
      ⟨2, 6, extendPacket1 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x24, extendPacket1 0x2, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x4e, extendPacket1 0x5028⟩], [
      ⟨0, 6, extendPacket1 0xf9⟩,
      ⟨1, 2, extendPacket1 0x4a2a⟩,
      ⟨1, 3, extendPacket1 0x522b⟩,
      ⟨1, 6, extendPacket1 0x4058⟩,
      ⟨2, 6, extendPacket1 0x18d2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1220

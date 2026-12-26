import Levine.ChartWalshData.SignedPivot4_532Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xd5, 0xfb], 6, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x4141⟩,
    ⟨extendPacket4 0x72, extendPacket4 0x6302⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x1144⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x1410⟩,
    ⟨extendPacket4 0xa4, extendPacket4 0x6908⟩,
    ⟨extendPacket4 0xe8, extendPacket4 0x6ba0⟩], [
    ⟨16, [
      ⟨extendPacket4 0xd1, extendPacket4 0x1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0xe2, extendPacket4 0x6, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x13, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x6223⟩,
      ⟨0, 2, extendPacket4 0x16a⟩,
      ⟨0, 4, extendPacket4 0x2105⟩,
      ⟨1, 2, extendPacket4 0x4363⟩,
      ⟨1, 4, extendPacket4 0x222⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x33, extendPacket4 0x7, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x9, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x1a, extendPacket4 0x1212⟩], [
      ⟨0, 1, extendPacket4 0x267⟩,
      ⟨0, 2, extendPacket4 0x402b⟩,
      ⟨0, 3, extendPacket4 0x113b⟩,
      ⟨1, 2, extendPacket4 0x4363⟩,
      ⟨1, 3, extendPacket4 0x1236⟩,
      ⟨1, 4, extendPacket4 0x222⟩,
      ⟨3, 4, extendPacket4 0x1014⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_532

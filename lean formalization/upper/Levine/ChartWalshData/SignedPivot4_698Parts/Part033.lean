import Levine.ChartWalshData.SignedPivot4_698Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x82], 3, ![
    ⟨extendPacket4 0x1, extendPacket4 0x5555⟩,
    ⟨extendPacket4 0x4d, extendPacket4 0x538d⟩,
    ⟨extendPacket4 0xfa, extendPacket4 0x4e92⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1, extendPacket4 0x1, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x4d, extendPacket4 0x2, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x3, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x5c59⟩,
      ⟨0, 2, extendPacket4 0x61a8⟩,
      ⟨1, 2, extendPacket4 0x4170⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xfa, extendPacket4 0x4, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0xfb, extendPacket4 0x5, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0xb7, extendPacket4 0x6, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0xb6, extendPacket4 0x7, extendPacket4 0x4848⟩], [
      ⟨0, 1, extendPacket4 0x1458⟩,
      ⟨0, 2, extendPacket4 0x688b⟩,
      ⟨1, 2, extendPacket4 0x4853⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_698

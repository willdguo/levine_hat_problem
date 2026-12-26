import Levine.ChartWalshData.SignedPivot4_472Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xa30031, 0xd400d8], 3, ![
    ⟨extendPacket2 0x30002, extendPacket2 0x33336666⟩,
    ⟨extendPacket2 0x6e006f, extendPacket2 0x60fe35ab⟩,
    ⟨extendPacket2 0xb0006, extendPacket2 0x4cb31e1e⟩], [
    ⟨16, [
      ⟨extendPacket2 0x30002, extendPacket2 0x10001, extendPacket2 0x33006060⟩,
      ⟨extendPacket2 0x80004, extendPacket2 0x50005, extendPacket2 0x33006060⟩], [
      ⟨0, 1, extendPacket2 0x48030a0a⟩,
      ⟨0, 2, extendPacket2 0x530e61cb⟩,
      ⟨1, 2, extendPacket2 0x30030262⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x6d0006, extendPacket2 0x30004, extendPacket2 0x52800c12⟩,
      ⟨extendPacket2 0xb006b, extendPacket2 0x40007, extendPacket2 0x4c800c12⟩,
      ⟨extendPacket2 0x660006, extendPacket2 0x70004, extendPacket2 0x1e000000⟩], [
      ⟨0, 1, extendPacket2 0x48030a0a⟩,
      ⟨0, 2, extendPacket2 0x3e8a2c19⟩,
      ⟨1, 2, extendPacket2 0x7c836e10⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_472

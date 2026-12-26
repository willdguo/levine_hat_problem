import Levine.ChartWalshData.SignedPivot5_1393Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_1393

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0x19500d3], 3, ![
    ⟨extendPacket3 0x20003, extendPacket3 0x66663333⟩,
    ⟨extendPacket3 0x50008, extendPacket3 0x2d2d7f80⟩,
    ⟨extendPacket3 0x80011, extendPacket3 0x7f805551⟩], [
    ⟨16, [
      ⟨extendPacket3 0x20011, extendPacket3 0x10004, extendPacket3 0x66005050⟩,
      ⟨extendPacket3 0x50012, extendPacket3 0x20005, extendPacket3 0x24094242⟩,
      ⟨extendPacket3 0x80019, extendPacket3 0x40006, extendPacket3 0x528002d0⟩,
      ⟨extendPacket3 0xf001a, extendPacket3 0x70007, extendPacket3 0x108910c2⟩], [
      ⟨0, 1, extendPacket3 0xe89138e⟩,
      ⟨0, 2, extendPacket3 0x7a8c438c⟩,
      ⟨1, 2, extendPacket3 0x328f0334⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x70003, extendPacket3 0x30001, extendPacket3 0x3483300⟩,
      ⟨extendPacket3 0xa0008, extendPacket3 0x50002, extendPacket3 0x1e03300⟩,
      ⟨extendPacket3 0xd0003, extendPacket3 0x60001, extendPacket3 0x2a80000⟩], [
      ⟨0, 1, extendPacket3 0x7ff87245⟩,
      ⟨0, 2, extendPacket3 0x2fc9438c⟩,
      ⟨1, 2, extendPacket3 0x67ca0307⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1393

import Levine.ChartWalshData.SignedPivot5_1475Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot5_1475

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x1d40153], 3, ![
    ⟨extendPacket2 0x10003, extendPacket2 0x55553333⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x140011, extendPacket2 0x787c5551⟩], [
    ⟨16, [
      ⟨extendPacket2 0x10011, extendPacket2 0x10004, extendPacket2 0x55005500⟩,
      ⟨extendPacket2 0x80012, extendPacket2 0x20005, extendPacket2 0x78006600⟩,
      ⟨extendPacket2 0x90019, extendPacket2 0x30006, extendPacket2 0x2a802a80⟩,
      ⟨extendPacket2 0x1c001a, extendPacket2 0x60007, extendPacket2 0x7801980⟩], [
      ⟨0, 1, extendPacket2 0x1fca7acd⟩,
      ⟨0, 2, extendPacket2 0x66000784⟩,
      ⟨1, 2, extendPacket2 0x43c30307⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x140003, extendPacket2 0x40001, extendPacket2 0x78003300⟩,
      ⟨extendPacket2 0x150008, extendPacket2 0x50002, extendPacket2 0x28287f80⟩,
      ⟨extendPacket2 0x1d000b, extendPacket2 0x70003, extendPacket2 0x50284c80⟩], [
      ⟨0, 1, extendPacket2 0x18327acd⟩,
      ⟨0, 2, extendPacket2 0x66000784⟩,
      ⟨1, 2, extendPacket2 0x443b0307⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1475

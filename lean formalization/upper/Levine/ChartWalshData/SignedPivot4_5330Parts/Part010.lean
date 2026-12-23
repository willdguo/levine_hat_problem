import Levine.ChartWalshData.SignedPivot4_5330Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_5330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5330 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x56, 0xfa], 6, ![
    ⟨extendPacket0 0x79, extendPacket0 0x3d81⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x3922⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x3784⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7928⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x1610⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x4940⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x4, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0xd8, extendPacket0 0x14, extendPacket0 0x2094⟩,
      ⟨extendPacket0 0x86, extendPacket0 0x1a, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x1e, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x1150⟩,
      ⟨0, 2, extendPacket0 0x1a40⟩,
      ⟨0, 3, extendPacket0 0x1150⟩,
      ⟨0, 4, extendPacket0 0x33ce⟩,
      ⟨1, 2, extendPacket0 0x8ce⟩,
      ⟨1, 4, extendPacket0 0x214⟩,
      ⟨2, 3, extendPacket0 0x85⟩,
      ⟨2, 4, extendPacket0 0x291⟩,
      ⟨3, 4, extendPacket0 0x214⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13, extendPacket0 0x7, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x19, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0x2c, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x11d5⟩,
      ⟨0, 2, extendPacket0 0x18d1⟩,
      ⟨0, 3, extendPacket0 0x11ff⟩,
      ⟨0, 4, extendPacket0 0x13c1⟩,
      ⟨1, 2, extendPacket0 0xaf0⟩,
      ⟨1, 3, extendPacket0 0x165⟩,
      ⟨1, 4, extendPacket0 0x165⟩,
      ⟨2, 3, extendPacket0 0x2bb⟩,
      ⟨2, 5, extendPacket0 0x291⟩,
      ⟨3, 4, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5330

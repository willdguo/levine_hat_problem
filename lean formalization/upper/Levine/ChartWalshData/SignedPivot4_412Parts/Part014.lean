import Levine.ChartWalshData.SignedPivot4_412Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 412 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x73, 0xad], 6, ![
    ⟨extendPacket0 0x91, extendPacket0 0x7141⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7908⟩,
    ⟨extendPacket0 0xf2, extendPacket0 0x4302⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x144⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x5b90⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x2560⟩], [
    ⟨16, [
      ⟨extendPacket0 0x33, extendPacket0 0xd, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x88, extendPacket0 0x10, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x11, extendPacket0 0x2a80⟩], [
      ⟨0, 2, extendPacket0 0x3378⟩,
      ⟨0, 3, extendPacket0 0x3030⟩,
      ⟨0, 4, extendPacket0 0x3aaa⟩,
      ⟨2, 3, extendPacket0 0x348⟩,
      ⟨2, 4, extendPacket0 0x32d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7, extendPacket0 0x7, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x34, extendPacket0 0xa, extendPacket0 0x4848⟩], [
      ⟨0, 1, extendPacket0 0x15a⟩,
      ⟨0, 2, extendPacket0 0x426c⟩,
      ⟨0, 3, extendPacket0 0x5158⟩,
      ⟨0, 4, extendPacket0 0xa0a⟩,
      ⟨1, 2, extendPacket0 0x818⟩,
      ⟨1, 3, extendPacket0 0x195b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_412

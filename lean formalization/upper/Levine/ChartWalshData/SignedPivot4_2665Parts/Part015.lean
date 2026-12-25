import Levine.ChartWalshData.SignedPivot4_2665Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_2665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2665 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x850081], 7, ![
    ⟨extendPacket0 0x620062, extendPacket0 0x60226022⟩,
    ⟨extendPacket0 0x910034, extendPacket0 0x7c617828⟩,
    ⟨extendPacket0 0x480048, extendPacket0 0x79807980⟩,
    ⟨extendPacket0 0x200020, extendPacket0 0x440044⟩,
    ⟨extendPacket0 0x300030, extendPacket0 0x500050⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x6000600⟩,
    ⟨extendPacket0 0xb40091, extendPacket0 0x51087c61⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a0034, extendPacket0 0x50002, extendPacket0 0x8a22828⟩,
      ⟨extendPacket0 0x22002a, extendPacket0 0x210005, extendPacket0 0x222208a2⟩,
      ⟨extendPacket0 0x8001e, extendPacket0 0x240007, extendPacket0 0x2a80208a⟩], [
      ⟨0, 1, extendPacket0 0xe80002b⟩,
      ⟨0, 2, extendPacket0 0x20832829⟩,
      ⟨0, 5, extendPacket0 0x6220000⟩,
      ⟨1, 2, extendPacket0 0x6220889⟩,
      ⟨2, 5, extendPacket0 0xe800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2665

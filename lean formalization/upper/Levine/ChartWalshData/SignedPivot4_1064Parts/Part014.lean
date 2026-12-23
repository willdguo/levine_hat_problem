import Levine.ChartWalshData.SignedPivot4_1064Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_1064

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1064 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x760026, 0x590059], 6, ![
    ⟨extendPacket0 0xf200f2, extendPacket0 0x68226822⟩,
    ⟨extendPacket0 0xb100d9, extendPacket0 0x5e0124c1⟩,
    ⟨extendPacket0 0xd00098, extendPacket0 0xe147484⟩,
    ⟨extendPacket0 0x240024, extendPacket0 0x78287828⟩,
    ⟨extendPacket0 0x680048, extendPacket0 0x7ac07a90⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0xb000b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22002b, extendPacket0 0x50003, extendPacket0 0x6060483⟩,
      ⟨extendPacket0 0x6000f, extendPacket0 0xd000b, extendPacket0 0x6060483⟩], [
      ⟨0, 1, extendPacket0 0x192c20a0⟩,
      ⟨0, 2, extendPacket0 0x1089⟩,
      ⟨0, 3, extendPacket0 0x19063003⟩,
      ⟨1, 3, extendPacket0 0xd6024a5⟩,
      ⟨2, 3, extendPacket0 0x3450000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1064

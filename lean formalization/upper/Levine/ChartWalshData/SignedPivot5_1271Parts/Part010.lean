import Levine.ChartWalshData.SignedPivot5_1271Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_1271

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1271 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1930153], 8, ![
    ⟨extendPacket0 0x510151, extendPacket0 0x55010401⟩,
    ⟨extendPacket0 0x240024, extendPacket0 0x78487848⟩,
    ⟨extendPacket0 0x1880088, extendPacket0 0x29807880⟩,
    ⟨extendPacket0 0x1f201f2, extendPacket0 0x30023002⟩,
    ⟨extendPacket0 0x4001c0, extendPacket0 0x505650⟩,
    ⟨extendPacket0 0x600190, extendPacket0 0x605604⟩,
    ⟨extendPacket0 0x1100080, extendPacket0 0x51040700⟩,
    ⟨extendPacket0 0x18001e0, extendPacket0 0x56005660⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1fd0024, extendPacket0 0x70002, extendPacket0 0x4c87800⟩,
      ⟨extendPacket0 0x2b00a3, extendPacket0 0xd0009, extendPacket0 0x4833003⟩,
      ⟨extendPacket0 0xf002b, extendPacket0 0xf000d, extendPacket0 0x4b4803⟩], [
      ⟨0, 1, extendPacket0 0x35017800⟩,
      ⟨0, 2, extendPacket0 0x535⟩,
      ⟨0, 3, extendPacket0 0x770c0000⟩,
      ⟨1, 2, extendPacket0 0x1854834⟩,
      ⟨1, 3, extendPacket0 0x507a70f0⟩,
      ⟨1, 4, extendPacket0 0x2802⟩,
      ⟨2, 3, extendPacket0 0x1851836⟩,
      ⟨2, 4, extendPacket0 0x1d03⟩,
      ⟨3, 4, extendPacket0 0x304c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1271

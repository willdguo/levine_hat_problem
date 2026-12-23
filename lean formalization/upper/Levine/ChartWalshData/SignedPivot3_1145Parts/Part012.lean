import Levine.ChartWalshData.SignedPivot3_1145Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1145 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x31003300250071, 0x14000c00580042], 5, ![
    ⟨extendPacket0 0x420011004a0034, extendPacket0 0x7e22556101a27908⟩,
    ⟨extendPacket0 0x8003c00710008, extendPacket0 0x7f8006884c617f80⟩,
    ⟨extendPacket0 0x21002200480011, extendPacket0 0x5411672267c45561⟩,
    ⟨extendPacket0 0x340030003c0030, extendPacket0 0x7908017006880170⟩,
    ⟨extendPacket0 0x40004000500062, extendPacket0 0x1844184418707f66⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1d001e00020004, extendPacket0 0xe000600050009, extendPacket0 0x5280410a00660078⟩,
      ⟨extendPacket0 0x2000f0007000c, extendPacket0 0x110007000b000b, extendPacket0 0x60060483004b0078⟩,
      ⟨extendPacket0 0xa002100050004, extendPacket0 0x130009000e0009, extendPacket0 0x1864411002d0000⟩,
      ⟨extendPacket0 0x17000c00020004, extendPacket0 0x1d000a00050009, extendPacket0 0x303019800000000⟩,
      ⟨extendPacket0 0x1f001e00020004, extendPacket0 0x1f000600050009, extendPacket0 0x3003000000000000⟩], [
      ⟨0, 1, extendPacket0 0x678844b300330518⟩,
      ⟨0, 2, extendPacket0 0x6600451b008e0d92⟩,
      ⟨0, 3, extendPacket0 0x6b85451b008e0000⟩,
      ⟨0, 4, extendPacket0 0x5a08000000000000⟩,
      ⟨1, 2, extendPacket0 0x789008800550942⟩,
      ⟨1, 3, extendPacket0 0xb8400bb00660033⟩,
      ⟨1, 4, extendPacket0 0x88e000000000000⟩,
      ⟨2, 3, extendPacket0 0x8e0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80011001a0008, extendPacket0 0x2000100110002, extendPacket0 0x2d00144119802d00⟩,
      ⟨extendPacket0 0x15001200180015, extendPacket0 0xc000c0014000d, extendPacket0 0x2d0024422d002d00⟩,
      ⟨extendPacket0 0x80003001f0008, extendPacket0 0x2000d001f0002, extendPacket0 0x300334800000⟩], [
      ⟨0, 1, extendPacket0 0x240900000c1c2800⟩,
      ⟨0, 2, extendPacket0 0x3c08343f23802592⟩,
      ⟨0, 3, extendPacket0 0x3005106302b12800⟩,
      ⟨1, 2, extendPacket0 0x28400c3a⟩,
      ⟨1, 3, extendPacket0 0x906060104d6052b⟩,
      ⟨1, 4, extendPacket0 0x14480000⟩,
      ⟨2, 3, extendPacket0 0x1584026c20510000⟩,
      ⟨2, 4, extendPacket0 0x14480000⟩,
      ⟨3, 4, extendPacket0 0x10230000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145

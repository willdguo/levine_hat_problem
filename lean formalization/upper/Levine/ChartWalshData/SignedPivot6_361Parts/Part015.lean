import Levine.ChartWalshData.SignedPivot6_361Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 361 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 10 2 [0x1b201b201620312, 0x1d401d403740374, 0x318031801b801b8], 7, ![
    ⟨extendPacket0 0x79007902f902f9, extendPacket0 0x2b812b8169816981⟩,
    ⟨extendPacket0 0x1d201d202900352, extendPacket0 0x6102610242042302⟩,
    ⟨extendPacket0 0x2900290011203ac, extendPacket0 0x4204420462024188⟩,
    ⟨extendPacket0 0x12c012c00e000e0, extendPacket0 0x388038803100310⟩,
    ⟨extendPacket0 0xe000e000880088, extendPacket0 0x31003107dc07dc0⟩,
    ⟨extendPacket0 0x188018801480290, extendPacket0 0x79a079a07aa04204⟩,
    ⟨extendPacket0 0x208020803ac0308, extendPacket0 0x3fc03fc041883ba0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8700870089001e, extendPacket0 0xb000b000b000e, extendPacket0 0x909090908916180⟩,
      ⟨extendPacket0 0x3bc03bc01f20088, extendPacket0 0xc000c000c0010, extendPacket0 0x408c408c21126180⟩,
      ⟨extendPacket0 0x990099005a001e, extendPacket0 0x1100110024000e, extendPacket0 0x891089108a20000⟩,
      ⟨extendPacket0 0x270027002a3001e, extendPacket0 0x1400140025000e, extendPacket0 0x4114411421210000⟩], [
      ⟨0, 1, extendPacket0 0xad50ad54ad16218⟩,
      ⟨0, 2, extendPacket0 0x1920192086140a4⟩,
      ⟨0, 3, extendPacket0 0x2bcd2bcd69dd638a⟩,
      ⟨0, 4, extendPacket0 0xad50ad5000061bc⟩,
      ⟨0, 5, extendPacket0 0x6beb0000⟩,
      ⟨1, 2, extendPacket0 0x21f1⟩,
      ⟨1, 3, extendPacket0 0x60ac60ac42590000⟩,
      ⟨1, 4, extendPacket0 0x4300430000000000⟩,
      ⟨1, 5, extendPacket0 0x42590000⟩,
      ⟨2, 3, extendPacket0 0x25d025d02360000⟩,
      ⟨2, 4, extendPacket0 0x25d025d00000000⟩,
      ⟨2, 5, extendPacket0 0x2df0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_361

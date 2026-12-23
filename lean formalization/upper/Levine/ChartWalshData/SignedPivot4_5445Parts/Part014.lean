import Levine.ChartWalshData.SignedPivot4_5445Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5445

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5445 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xb3], 7, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x2041⟩,
    ⟨extendPacket0 0xd4, extendPacket0 0xc28⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0xa80⟩,
    ⟨extendPacket0 0xc2, extendPacket0 0x1222⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x7450⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x2a04⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x7500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x5, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xfe, extendPacket0 0xe, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x12, extendPacket0 0x3048⟩], [
      ⟨0, 1, extendPacket0 0x2427⟩,
      ⟨0, 2, extendPacket0 0x2144⟩,
      ⟨0, 3, extendPacket0 0x7b⟩,
      ⟨0, 4, extendPacket0 0x2144⟩,
      ⟨1, 2, extendPacket0 0x2ac⟩,
      ⟨1, 3, extendPacket0 0x1b18⟩,
      ⟨1, 4, extendPacket0 0x1169⟩,
      ⟨2, 3, extendPacket0 0x19b4⟩,
      ⟨3, 4, extendPacket0 0x1169⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7c, extendPacket0 0x26, extendPacket0 0xc0c⟩,
      ⟨extendPacket0 0x73, extendPacket0 0x29, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x78, extendPacket0 0x34, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x77, extendPacket0 0x3b, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0xdbe⟩,
      ⟨0, 3, extendPacket0 0x1138⟩,
      ⟨0, 4, extendPacket0 0x518⟩,
      ⟨1, 2, extendPacket0 0xf38⟩,
      ⟨1, 3, extendPacket0 0xa0a⟩,
      ⟨1, 4, extendPacket0 0x518⟩,
      ⟨2, 3, extendPacket0 0x1138⟩,
      ⟨2, 4, extendPacket0 0x518⟩,
      ⟨3, 4, extendPacket0 0x1112⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3c, extendPacket0 0x6, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x16, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0xc, extendPacket0 0x8a2⟩], [
      ⟨1, 2, extendPacket0 0x88c⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x286⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x17, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x18, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x1d, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x51⟩,
      ⟨0, 3, extendPacket0 0x7b⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x286⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0x4141⟩,
      ⟨2, 3, extendPacket0 0x8a6⟩,
      ⟨2, 4, extendPacket0 0x4408⟩,
      ⟨3, 4, extendPacket0 0x4141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5445

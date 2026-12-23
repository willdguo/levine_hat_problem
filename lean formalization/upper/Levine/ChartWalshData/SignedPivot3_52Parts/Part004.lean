import Levine.ChartWalshData.SignedPivot3_52Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 52 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x23002200610064], 6, ![
    ⟨extendPacket1 0x31005100720011, extendPacket1 0x5501506163025551⟩,
    ⟨extendPacket1 0x44004400640072, extendPacket1 0x7d487d487d186302⟩,
    ⟨extendPacket1 0x8000800080008, extendPacket1 0x7f807f807f807f80⟩,
    ⟨extendPacket1 0x10001000100010, extendPacket1 0x4000400040004⟩,
    ⟨extendPacket1 0x72007200310044, extendPacket1 0x6302630255017d48⟩,
    ⟨extendPacket1 0x40004000600060, extendPacket1 0x530053005600560⟩], [
    ⟨16, [
      ⟨extendPacket1 0x21000d00390011, extendPacket1 0x9000f00140001, extendPacket1 0x50510892a805500⟩,
      ⟨extendPacket1 0x29002e002f0008, extendPacket1 0xd001e00170004, extendPacket1 0x2856180208a1e00⟩,
      ⟨extendPacket1 0x26001100120027, extendPacket1 0x1a002100210013, extendPacket1 0x606111122224b00⟩,
      ⟨extendPacket1 0x2e000400040011, extendPacket1 0x1e002200220001, extendPacket1 0x186601828280000⟩], [
      ⟨0, 1, extendPacket1 0x502108901ab45e0⟩,
      ⟨0, 2, extendPacket1 0x19b51d102821e2a⟩,
      ⟨0, 3, extendPacket1 0x504b00000000⟩,
      ⟨0, 4, extendPacket1 0x780415802824120⟩,
      ⟨0, 5, extendPacket1 0x51d123a30000⟩,
      ⟨1, 2, extendPacket1 0x282215908880f08⟩,
      ⟨1, 3, extendPacket1 0x215900000000⟩,
      ⟨1, 4, extendPacket1 0x25c108880340⟩,
      ⟨1, 5, extendPacket1 0x215929a90000⟩,
      ⟨2, 4, extendPacket1 0x282049800000923⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x310015001e0019, extendPacket1 0x1000300070005, extendPacket1 0x55002d00019820c1⟩,
      ⟨extendPacket1 0x8000800060001, extendPacket1 0x40004000b0009, extendPacket1 0x1e001e0018181441⟩,
      ⟨extendPacket1 0x700230018002f, extendPacket1 0x130011000c0017, extendPacket1 0x4b00330019803480⟩], [
      ⟨0, 1, extendPacket1 0x41100c101f8113a0⟩,
      ⟨0, 2, extendPacket1 0x1e1a124204a91709⟩,
      ⟨0, 3, extendPacket1 0x1449⟩,
      ⟨0, 4, extendPacket1 0x411010c000001420⟩,
      ⟨1, 2, extendPacket1 0x9130f411a9b04a9⟩,
      ⟨1, 3, extendPacket1 0x180000⟩,
      ⟨1, 4, extendPacket1 0xb91224100002121⟩,
      ⟨2, 3, extendPacket1 0x1ab0000⟩,
      ⟨2, 4, extendPacket1 0x3190318000001c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x39001d00160009, extendPacket1 0x500070003000d, extendPacket1 0x2a8040a11e002211⟩,
      ⟨extendPacket1 0x18000500080012, extendPacket1 0xc000b00040022, extendPacket1 0x1e000c211e002222⟩,
      ⟨extendPacket1 0xf002b00160003, extendPacket1 0x17001500030023, extendPacket1 0x34804c8000000033⟩], [
      ⟨0, 1, extendPacket1 0x141050021f8123db⟩,
      ⟨0, 2, extendPacket1 0xa0a116b03290011⟩,
      ⟨0, 3, extendPacket1 0x1410003100000011⟩,
      ⟨0, 4, extendPacket1 0x1410415800000000⟩,
      ⟨0, 5, extendPacket1 0x4131⟩,
      ⟨1, 2, extendPacket1 0x2821cd01d032208⟩,
      ⟨1, 3, extendPacket1 0x9130c1000002208⟩,
      ⟨1, 4, extendPacket1 0x269108c100000000⟩,
      ⟨1, 5, extendPacket1 0x6341⟩,
      ⟨2, 3, extendPacket1 0x319000000000000⟩,
      ⟨2, 4, extendPacket1 0x499049800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x170018000e0018, extendPacket1 0x1b000c000f000c, extendPacket1 0x4b1e00410a1e00⟩,
      ⟨extendPacket1 0x1f002600270026, extendPacket1 0x1f001a0013001a, extendPacket1 0x4b1e00410a1e00⟩], [
      ⟨0, 1, extendPacket1 0x78010e0⟩,
      ⟨0, 2, extendPacket1 0x319000044221420⟩,
      ⟨0, 3, extendPacket1 0x408b0000⟩,
      ⟨0, 4, extendPacket1 0x78010c061aa1420⟩,
      ⟨1, 2, extendPacket1 0x481d0303290f08⟩,
      ⟨1, 3, extendPacket1 0x1ab0000⟩,
      ⟨1, 4, extendPacket1 0xf41208a0340⟩,
      ⟨2, 4, extendPacket1 0x502031800000923⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xc0019001a001a, extendPacket1 0x26002500250026, extendPacket1 0x52802d001e008a2⟩,
      ⟨extendPacket1 0x25000c000c000b, extendPacket1 0x2b002600260027, extendPacket1 0x52802d001e008a2⟩], [
      ⟨0, 1, extendPacket1 0x88801e2078001c2⟩,
      ⟨0, 2, extendPacket1 0xf08028204a90888⟩,
      ⟨0, 3, extendPacket1 0x502000000000000⟩,
      ⟨0, 4, extendPacket1 0x780000000000000⟩,
      ⟨0, 5, extendPacket1 0x1122019a00604120⟩,
      ⟨1, 2, extendPacket1 0x319028202820000⟩,
      ⟨1, 3, extendPacket1 0x19b000000000000⟩,
      ⟨1, 4, extendPacket1 0x780000000000000⟩,
      ⟨1, 5, extendPacket1 0x1801003100604149⟩,
      ⟨2, 5, extendPacket1 0x923000000000000⟩,
      ⟨3, 5, extendPacket1 0x1ab000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 52 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 52 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_52

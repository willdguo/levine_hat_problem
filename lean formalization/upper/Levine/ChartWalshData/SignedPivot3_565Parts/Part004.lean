import Levine.ChartWalshData.SignedPivot3_565Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 7 3 [0x32003200320014006d0018003d001b], 6, ![
    ⟨extendPacket1 0x3100310031002100620019006a0011, extendPacket1 0x540554055405541143022ac13c825541⟩,
    ⟨extendPacket1 0x74007400740062001900620011007c, extendPacket1 0x5d085d085d0843022ac1430255412288⟩,
    ⟨extendPacket1 0x8000800080008007c007c007c006a, extendPacket1 0x7f807f807f807f802288228822883c82⟩,
    ⟨extendPacket1 0x620062006200200028002000280020, extendPacket1 0x43024302430201447ec401447ec40144⟩,
    ⟨extendPacket1 0x300030003000740038003800300038, extendPacket1 0x150015001505d087ed07ed001507ed0⟩,
    ⟨extendPacket1 0x400040004000400048004000400040, extendPacket1 0x24202420242024205ba0242024202420⟩], [
    ⟨16, [
      ⟨extendPacket1 0x31003100310001002100420002002a, extendPacket1 0x10001000100090012000a00290024, extendPacket1 0x500550055005500544114242600608a2⟩,
      ⟨extendPacket1 0x45004500450042002a00450013000d, extendPacket1 0x300030003000a0021000d002b002b, extendPacket1 0x90909090909424208a20909300310a4⟩,
      ⟨extendPacket1 0x1e001e001e0009001b00180014000a, extendPacket1 0xe000e000e000d002b0018002c002c, extendPacket1 0x618061806180028504834b0050280066⟩,
      ⟨extendPacket1 0x100010001001e0005000100050004, extendPacket1 0x11001100110016002e0019002e0032, extendPacket1 0x144114411441208a28280055002d1860⟩,
      ⟨extendPacket1 0x9000900090017001200060002002a, extendPacket1 0x1500150015001b0031001e00290024, extendPacket1 0x280528052805004b6060001e00000000⟩,
      ⟨extendPacket1 0x1700170017001f000c00420002002a, extendPacket1 0x1b001b001b001f0034000a00290024, extendPacket1 0x4b004b004b30030078000000000000⟩,
      ⟨extendPacket1 0x1f001f001f0001002100420002002a, extendPacket1 0x1f001f001f00090012000a00290024, extendPacket1 0x4830483048300000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x4111411141115280295f00cc50570000⟩,
      ⟨0, 2, extendPacket1 0x61b461b461b470a2000008dd142004fc⟩,
      ⟨0, 3, extendPacket1 0x45b845b845b801ca062b010600551046⟩,
      ⟨0, 4, extendPacket1 0x108c108c108c518c000008dd00001046⟩,
      ⟨0, 5, extendPacket1 0x4209000000000466⟩,
      ⟨1, 2, extendPacket1 0x2e032e032e0346a02828019f44f90a90⟩,
      ⟨1, 3, extendPacket1 0x3180318031802826ac90055008e0055⟩,
      ⟨1, 4, extendPacket1 0xdeb0deb0deb442220f5435a00000000⟩,
      ⟨1, 5, extendPacket1 0x3f50000202e0000⟩,
      ⟨2, 3, extendPacket1 0x213a213a213a23ac00e80055005500cf⟩,
      ⟨2, 4, extendPacket1 0x268b268b268b018e00bd009900000e6c⟩,
      ⟨3, 4, extendPacket1 0x3480348034801ca0441000000000000⟩,
      ⟨3, 5, extendPacket1 0x4a9000000000000⟩,
      ⟨4, 5, extendPacket1 0x55000000000466⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008000800030019003c00070007, extendPacket1 0x40004000400230002002400070007, extendPacket1 0x1e001e001e00112220c102a8004b004b⟩,
      ⟨extendPacket1 0x1600160016002a001e000200090009, extendPacket1 0xa000a000a00260005002a001a0019, extendPacket1 0x1e001e001e0008a2208a060600550055⟩,
      ⟨extendPacket1 0x800080008001500070005000e000e, extendPacket1 0x40004000400310007002d001d001e, extendPacket1 0x909004b0505001e001e⟩,
      ⟨extendPacket1 0x800080008001d0019001a00070007, extendPacket1 0x40004000400350002003200070007, extendPacket1 0x10890000112200000000⟩,
      ⟨extendPacket1 0x80008000800030019001d00070007, extendPacket1 0x40004000400230002003500070007, extendPacket1 0x108900000000⟩], [
      ⟨0, 1, extendPacket1 0x14201420142015ae227700cc00db04a9⟩,
      ⟨0, 2, extendPacket1 0x1420142014205dad42b400cc06a500cf⟩,
      ⟨0, 3, extendPacket1 0x14201420142000000000031d02d70055⟩,
      ⟨0, 4, extendPacket1 0x50020000302900db0055⟩,
      ⟨0, 5, extendPacket1 0x44220000245c00000000⟩,
      ⟨1, 2, extendPacket1 0x912091209124caa229f038404a906b1⟩,
      ⟨1, 3, extendPacket1 0xb900b900b90000000000106005500cf⟩,
      ⟨1, 4, extendPacket1 0x4105000011430055009a⟩,
      ⟨1, 5, extendPacket1 0x41050000043000000000⟩,
      ⟨2, 3, extendPacket1 0x31803180318000040630055008e00cf⟩,
      ⟨2, 4, extendPacket1 0x8880000108900db02d7⟩,
      ⟨2, 5, extendPacket1 0x5270000043000000000⟩,
      ⟨4, 5, extendPacket1 0x206c00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x500050005000b0009001900160016, extendPacket1 0x23002300230027001a000100050006, extendPacket1 0x2d002d002d4c80005520c11e001e00⟩,
      ⟨extendPacket1 0xd000d000d000a000e001e00180018, extendPacket1 0x2700270027002e001d000600180018, extendPacket1 0x2d002d002d1980001e208a1e001e00⟩,
      ⟨extendPacket1 0x50005000500140017000700160016, extendPacket1 0x23002300230038001f000700050006, extendPacket1 0x5028004b004b00000000⟩,
      ⟨extendPacket1 0x500050005001c0009001900160016, extendPacket1 0x2300230023003c001a000100050006, extendPacket1 0x5280000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x442244224422518c02d7227700001420⟩,
      ⟨0, 2, extendPacket1 0x213f213f213f3d8642b422bb1ea41420⟩,
      ⟨0, 3, extendPacket1 0x45b845b845b84422005500001ca81420⟩,
      ⟨0, 4, extendPacket1 0x1420005500001ca81420⟩,
      ⟨0, 5, extendPacket1 0x34803480348064820000000000000000⟩,
      ⟨1, 2, extendPacket1 0x62b062b062b4105023f038400000a90⟩,
      ⟨1, 3, extendPacket1 0x46a046a046a000000414000000000282⟩,
      ⟨1, 4, extendPacket1 0x46a00414000000000282⟩,
      ⟨1, 5, extendPacket1 0x11131113111341050000000000000000⟩,
      ⟨2, 3, extendPacket1 0x8884036015302820888⟩,
      ⟨2, 4, extendPacket1 0x30c0055000002820888⟩,
      ⟨2, 5, extendPacket1 0x5330533053305270000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x40004000400080002001f00110011, extendPacket1 0x320032003200040029001f00020001, extendPacket1 0x78007800781e00066004c814411441⟩,
      ⟨extendPacket1 0xc000c000c0016001c001c001f001f, extendPacket1 0x36003600360012002c002c001f001f, extendPacket1 0x78007800781e00066004c814411441⟩], [
      ⟨0, 1, extendPacket1 0x44224422442214200000000000551475⟩,
      ⟨0, 2, extendPacket1 0x213a213a213a142003a000cc14201475⟩,
      ⟨0, 3, extendPacket1 0x45b845b845b800000441000014201013⟩,
      ⟨0, 4, extendPacket1 0x14200000206c10891525⟩,
      ⟨0, 5, extendPacket1 0x348034803480000000bd245c00000000⟩,
      ⟨1, 2, extendPacket1 0x62b062b062b0f2d0000009900550000⟩,
      ⟨1, 3, extendPacket1 0x46a046a046a000000000000001110000⟩,
      ⟨1, 4, extendPacket1 0x7a50000046504270000⟩,
      ⟨1, 5, extendPacket1 0x11131113111300000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x4410000000004a9⟩,
      ⟨2, 4, extendPacket1 0x50005000500906000000cc00000000⟩,
      ⟨2, 5, extendPacket1 0x5330533053300000122009900000000⟩,
      ⟨3, 4, extendPacket1 0x1ca01ca⟩,
      ⟨4, 5, extendPacket1 0x240900000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x13001300130002003100210045001b, extendPacket1 0x2900290029002a000a0011000e002d, extendPacket1 0x11221122112266005005441109090483⟩,
      ⟨extendPacket1 0x2a002a002a0043000b001b00210003, extendPacket1 0x2c002c002c00030033002b00120035, extendPacket1 0x8a208a208a212120483048344113003⟩,
      ⟨extendPacket1 0x1b001b001b002900150003002a006d, extendPacket1 0x2d002d002d00050036003300210003, extendPacket1 0x4c804c804c8008912d00121208a23480⟩,
      ⟨extendPacket1 0x7400740074006a00280038003c001b, extendPacket1 0x2000200020006000800100024002d, extendPacket1 0x55005500550034807800528002a80000⟩,
      ⟨extendPacket1 0x1300130013004b004a0021001a001b, extendPacket1 0x29002900290007000900110031002d, extendPacket1 0x48030186000011220000⟩,
      ⟨extendPacket1 0x1300130013000200310021000b001b, extendPacket1 0x2900290029002a000a00110033002d, extendPacket1 0x330000⟩,
      ⟨extendPacket1 0x1300130013000200310021006a001b, extendPacket1 0x2900290029002a000a00110001002d, extendPacket1 0x34800000⟩,
      ⟨extendPacket1 0x13001300130002003100210039001b, extendPacket1 0x2900290029002a000a0011000a002d, extendPacket1 0x2850000⟩,
      ⟨extendPacket1 0x1300130013000200310021003e001b, extendPacket1 0x2900290029002a000a0011000d002d, extendPacket1 0x60060000⟩], [
      ⟨0, 1, extendPacket1 0x59105910591046b1432b009949473480⟩,
      ⟨0, 2, extendPacket1 0x648264826482109803a0000028a61420⟩,
      ⟨0, 3, extendPacket1 0x50025002500244220536021b28a60433⟩,
      ⟨0, 4, extendPacket1 0x122768910dc1089⟩,
      ⟨0, 5, extendPacket1 0x70a270a270a20000019f268b1c26341a⟩,
      ⟨1, 2, extendPacket1 0x533053305334caa2a420000473f2611⟩,
      ⟨1, 3, extendPacket1 0x3cb5021b40de0000⟩,
      ⟨1, 4, extendPacket1 0x2c81163b456620a0⟩,
      ⟨1, 5, extendPacket1 0x42092895000005632493⟩,
      ⟨2, 3, extendPacket1 0x53305330533222204410000020c009a⟩,
      ⟨2, 4, extendPacket1 0x282⟩,
      ⟨2, 5, extendPacket1 0x53305330533240900000000062b0000⟩,
      ⟨3, 4, extendPacket1 0x4a901ca0000⟩,
      ⟨4, 5, extendPacket1 0x341900550000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 565 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 565 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 565 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565

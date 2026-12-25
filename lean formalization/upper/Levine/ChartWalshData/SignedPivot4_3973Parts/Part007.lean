import Levine.ChartWalshData.SignedPivot4_3973Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3973 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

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

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0xf100f100c1009700810081002400c1, 0x3c003c0036008b009c001c0038003c], 6, ![
    ⟨extendPacket2 0x6a006a00220019002200220019002a, extendPacket2 0x1e821e8266022ac1660266022ac11982⟩,
    ⟨extendPacket2 0x3c003c000800c20034003400c2003c, extendPacket2 0x78807887f8020627808780820620788⟩,
    ⟨extendPacket2 0x19001900c000200020002000c000c0, extendPacket2 0x2ac12ac1460400640064006446044604⟩,
    ⟨extendPacket2 0x9800980030003400780078003400d8, extendPacket2 0x3e903e900070780878f078f078083990⟩,
    ⟨extendPacket2 0xc000c000b100400040004000400059, extendPacket2 0x46044604142107000700070007002dc1⟩,
    ⟨extendPacket2 0xa800a800d4009800b100f9009800e8, extendPacket2 0x3ee03ee03e683e9014216ca13e9039e0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3c003c002200790022002200340016, extendPacket2 0x20002000100150001000100080003, extendPacket2 0x7800780660005056600660078000a0a⟩,
      ⟨extendPacket2 0x810081001c007400780078007400fc, extendPacket2 0xc000c002600180008000800180006, extendPacket2 0x1441144107804b00606060606600408c⟩,
      ⟨extendPacket2 0xc000c00ec007a007a007a001a0018, extendPacket2 0x2a002a002a0026000d000d0032000c, extendPacket2 0x1e001e0019806060606060619804b00⟩,
      ⟨extendPacket2 0x7f007f00060077007600760018000e, extendPacket2 0x2f002f002d002b001700170034000f, extendPacket2 0x30033003001e48030066006607800186⟩,
      ⟨extendPacket2 0x20002000e00790022002200340016, extendPacket2 0x310031002f00150001000100080003, extendPacket2 0x22222222600600000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x16331633740a0047050305030384058d⟩,
      ⟨0, 2, extendPacket2 0x226f226f440900472379066006900a3f⟩,
      ⟨0, 3, extendPacket2 0x240f240f603548c76302630200002802⟩,
      ⟨0, 4, extendPacket2 0xbb00bb10b00557201a201b261a243c⟩,
      ⟨0, 5, extendPacket2 0x126c126c660d00470000000000000000⟩,
      ⟨1, 2, extendPacket2 0x28632863238400472856005400004208⟩,
      ⟨1, 3, extendPacket2 0x980098001b948560000000018010a84⟩,
      ⟨1, 4, extendPacket2 0x6602802280203150000⟩,
      ⟨1, 5, extendPacket2 0x1b301b3003900610536053600000000⟩,
      ⟨2, 3, extendPacket2 0x246e246e00390000084c00c506014004⟩,
      ⟨2, 4, extendPacket2 0x26ea26ea000003370054005443190000⟩,
      ⟨2, 5, extendPacket2 0x45f045f00390026056200f006010000⟩,
      ⟨3, 4, extendPacket2 0x4b00082d082c18010000⟩,
      ⟨3, 5, extendPacket2 0x610061000048800562056218010000⟩,
      ⟨4, 5, extendPacket2 0x610061000006010000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1900190008001a001600160019007d, extendPacket2 0x4000400020032000300030001001e, extendPacket2 0x20c120c12a8001e00a0a0a0a20c15050⟩,
      ⟨extendPacket2 0xfc00fc001200030002000200020014, extendPacket2 0x120012000900330005000500060026, extendPacket2 0x408c408c222200332222222224425028⟩,
      ⟨extendPacket2 0xe000e001a00ec00140014001b000c, extendPacket2 0x1b001b000b0038000600060007002a, extendPacket2 0x6018601808a201982828282804830078⟩,
      ⟨extendPacket2 0x7d007d00080017001600160019007d, extendPacket2 0x1e001e0002003f000300030001001e, extendPacket2 0x5500550000004b0000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x88808883e8a0b08261b261a08cb0c85⟩,
      ⟨0, 2, extendPacket2 0x2840284000028630302030265d10000⟩,
      ⟨0, 3, extendPacket2 0x2031203122041309082d082c60541089⟩,
      ⟨0, 4, extendPacket2 0x42804280168800000000000000001484⟩,
      ⟨0, 5, extendPacket2 0x10180000000000001089⟩,
      ⟨1, 2, extendPacket2 0x24d524d50000201b08180819000000bb⟩,
      ⟨1, 3, extendPacket2 0x88808880888085e0000000028410e89⟩,
      ⟨1, 4, extendPacket2 0x638031100000000000002d6⟩,
      ⟨1, 5, extendPacket2 0x9105360536000002d6⟩,
      ⟨2, 3, extendPacket2 0x24d524d50000081900000000000042b3⟩,
      ⟨2, 4, extendPacket2 0x226f226f000000000000000000004208⟩,
      ⟨2, 5, extendPacket2 0x4269⟩,
      ⟨3, 4, extendPacket2 0x400440040000031100000000000004b6⟩,
      ⟨3, 5, extendPacket2 0x9100000000000000bb⟩,
      ⟨4, 5, extendPacket2 0xda⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x73007300710019004c004c00760073, extendPacket2 0x5000500140001000a000a001e0011, extendPacket2 0x2442244250052a800078007800662442⟩,
      ⟨extendPacket2 0x17001700790014001a001a00770002, extendPacket2 0x1f001f0016000c00190019002b0025, extendPacket2 0x4b004b2805282801e001e000332442⟩,
      ⟨extendPacket2 0x1500150014000d000c000c00750073, extendPacket2 0x2e002e0024000d001a001a002d0011, extendPacket2 0x24092409780002a80198019800550000⟩], [
      ⟨0, 1, extendPacket2 0x43e043e22042824060106012be70000⟩,
      ⟨0, 2, extendPacket2 0x485048506012b8200610061460d00bb⟩,
      ⟨0, 3, extendPacket2 0x240f240f00000bde00a500a460540000⟩,
      ⟨0, 4, extendPacket2 0xbb00bb6634000025192518085a00da⟩,
      ⟨0, 5, extendPacket2 0x48504856035000006340634064200da⟩,
      ⟨1, 2, extendPacket2 0x24b424b4120700000061006103370000⟩,
      ⟨1, 3, extendPacket2 0x284500a500a428410000⟩,
      ⟨1, 4, extendPacket2 0xbb00bb1801000023182319002202d6⟩,
      ⟨1, 5, extendPacket2 0xda00da180100000536053600b304d7⟩,
      ⟨2, 3, extendPacket2 0x246e246e00000000000000000000208a⟩,
      ⟨2, 4, extendPacket2 0x6100611688000000610061400c0660⟩,
      ⟨2, 5, extendPacket2 0x240f240f000000000000000003150000⟩,
      ⟨3, 4, extendPacket2 0x3500354815208a⟩,
      ⟨3, 5, extendPacket2 0x208a⟩,
      ⟨4, 5, extendPacket2 0x6340634000000da⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973

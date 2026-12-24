import Levine.ChartWalshData.SignedPivot4_3004Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3004 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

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

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x2100310016005e0076007700620063], 7, ![
    ⟨extendPacket1 0xc200c20041001900b10091009100b1, extendPacket1 0x7062706256512ac14021404140414021⟩,
    ⟨extendPacket1 0xd400f4003200e200c200c200f400f4, extendPacket1 0x6e686e0866127002706270626e086e08⟩,
    ⟨extendPacket1 0x8800880088007c0088008800880088, extendPacket1 0x6a806a806a8004886a806a806a806a80⟩,
    ⟨extendPacket1 0xc0009100c0004800e000e000e000e0, extendPacket1 0x1604404116047c841664166416641664⟩,
    ⟨extendPacket1 0xb100c00020002000f400f400c200c2, extendPacket1 0x40211604006000606e086e0870627062⟩,
    ⟨extendPacket1 0xd000f000f400d000d000d000f000f0, extendPacket1 0x161016706e0816101610161016701670⟩,
    ⟨extendPacket1 0x800080008000800080008000800080, extendPacket1 0x15001500150015001500150015001500⟩], [
    ⟨16, [
      ⟨extendPacket1 0x5c008800410019001400530088002d, extendPacket1 0x6000400010001001800030004000f, extendPacket1 0x4c82a8014410a41780030032a801089⟩,
      ⟨extendPacket1 0x4800bc0073005c002d004a002f004a, extendPacket1 0xc001600030014001d000600170014, extendPacket1 0x3480120c300304c8528008a2048310c2⟩,
      ⟨extendPacket1 0x2d002d008800140012002f0022000f, extendPacket1 0x1e001e0004001c0022001700180017, extendPacket1 0x500550052a802828222210896600004b⟩,
      ⟨extendPacket1 0x1200ba00ba000d002b00140047002d, extendPacket1 0x2100250006001d00270018001b000f, extendPacket1 0x22220c120c1202a80891282848030000⟩,
      ⟨extendPacket1 0x4e004e0081002b004300530088002d, extendPacket1 0x27002700090023002b00030004000f, extendPacket1 0x40926018005504830033000000000000⟩,
      ⟨extendPacket1 0x4c002b0009004e001400530088002d, extendPacket1 0x2e002d000d0026001800030004000f, extendPacket1 0x7804830285208a0000000000000000⟩,
      ⟨extendPacket1 0x29008800410019001400530088002d, extendPacket1 0x3c000400010001001800030004000f, extendPacket1 0x2850000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x22165b893493200731da208a0d940000⟩,
      ⟨0, 2, extendPacket1 0x2b720b8079328ee6a1502db02cb029c⟩,
      ⟨0, 3, extendPacket1 0x6060117700722f820061000002cb13eb⟩,
      ⟨0, 4, extendPacket1 0x51fc40d800002a72000002db40dc0037⟩,
      ⟨0, 5, extendPacket1 0x62fc4244000020070000000000000000⟩,
      ⟨1, 2, extendPacket1 0x221622162802251b3b8839532f820780⟩,
      ⟨1, 3, extendPacket1 0x51c459700000000208a22302f8213eb⟩,
      ⟨1, 4, extendPacket1 0x61138a00000000000013cd6a1502ab⟩,
      ⟨1, 5, extendPacket1 0x138a2a9e0000000020ad000000000000⟩,
      ⟨2, 3, extendPacket1 0x29c028f000008880a3200610780⟩,
      ⟨2, 4, extendPacket1 0x29c00000000051c2f822a9e02aa029c⟩,
      ⟨2, 5, extendPacket1 0x2ae0000070d0d94000000000000⟩,
      ⟨3, 4, extendPacket1 0x2cf00000000000002ba02cb1121⟩,
      ⟨3, 5, extendPacket1 0x29c00610000000002bb000000000000⟩,
      ⟨4, 5, extendPacket1 0x2b0000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x16004a005300480073008800190088, extendPacket1 0x30005001300080003000400050004, extendPacket1 0xa0a18603003348030032a8020c12a80⟩,
      ⟨extendPacket1 0x880053001b002d004a002200530022, extendPacket1 0x40009001f000d0006000a00110018, extendPacket1 0x2a803003480310891860600630036600⟩,
      ⟨extendPacket1 0x4a002f004e004500450047004a001b, extendPacket1 0x5000f002600150011001b0014001d, extendPacket1 0x8a20483601824092828480308a24c80⟩,
      ⟨extendPacket1 0x14000200060048000f000d00040088, extendPacket1 0xa0011002a00080017001d00220004, extendPacket1 0x2828606018180000004b028518600000⟩,
      ⟨extendPacket1 0x160048005300480073008800190088, extendPacket1 0x30014001300080003000400050004, extendPacket1 0x4c80000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2b0dc70000000051fc602742404fb4⟩,
      ⟨0, 2, extendPacket1 0x2b751af22050d944803688902cb029c⟩,
      ⟨0, 3, extendPacket1 0x20a1319c530131110000002611200000⟩,
      ⟨0, 4, extendPacket1 0x615312200700274250408b0000⟩,
      ⟨0, 5, extendPacket1 0x590600000000000040ea0000⟩,
      ⟨1, 2, extendPacket1 0x22160780221631117b03482528026001⟩,
      ⟨1, 3, extendPacket1 0x88807d3001300000000029c11202802⟩,
      ⟨1, 4, extendPacket1 0x2f822099000002da22776a152835⟩,
      ⟨1, 5, extendPacket1 0x220500000000000048030000⟩,
      ⟨2, 3, extendPacket1 0x2cf0f080d19053b2fa400000780⟩,
      ⟨2, 4, extendPacket1 0x7800a07051c2d1e2f8202aa029c⟩,
      ⟨2, 5, extendPacket1 0xf0800000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x2611200000⟩,
      ⟨3, 5, extendPacket1 0x88800000000000011200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x200190048001f0088004100140045, extendPacket1 0x9000c000c002f00040021000a0003, extendPacket1 0x6620c14c8004832a80441150282828⟩,
      ⟨extendPacket1 0x4001b0012000b00220012000d0014, extendPacket1 0x22001d00120033000a0022000f000a, extendPacket1 0x7840a1660004836600442250282828⟩,
      ⟨extendPacket1 0x600040029001f001b000b00140045, extendPacket1 0x2b0022001d002f000f0027000a0003, extendPacket1 0x1e60602a8000004c80003300000000⟩], [
      ⟨0, 1, extendPacket1 0x13eb22244584319c20cc408b029c2a9e⟩,
      ⟨0, 2, extendPacket1 0x62fc6d86200768ae004742400000⟩,
      ⟨0, 3, extendPacket1 0x61006147183111055a053a11204220⟩,
      ⟨0, 4, extendPacket1 0x6060458420070000000000000000⟩,
      ⟨0, 5, extendPacket1 0x2d66060000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x220520072ab90047051c0000⟩,
      ⟨1, 3, extendPacket1 0x29c60522099208a0000078000006889⟩,
      ⟨1, 4, extendPacket1 0x2802000020070000000000000000⟩,
      ⟨1, 5, extendPacket1 0x13a10000000000000000029c00000000⟩,
      ⟨2, 3, extendPacket1 0x5912f82053a146b0000⟩,
      ⟨2, 4, extendPacket1 0x888088805910000000000000000⟩,
      ⟨2, 5, extendPacket1 0x51c00000000⟩,
      ⟨3, 4, extendPacket1 0x53000000000000000000000000⟩,
      ⟨3, 5, extendPacket1 0x29c0000000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3004 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3004 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004

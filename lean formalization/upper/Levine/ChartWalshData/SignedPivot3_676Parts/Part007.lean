import Levine.ChartWalshData.SignedPivot3_676Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 7 3 [0x43006d001d0078005b001800560017], 6, ![
    ⟨extendPacket3 0x410062006200190011001900650011, extendPacket3 0x7151430243022ac155412ac108495541⟩,
    ⟨extendPacket3 0x240019001100620074006200620032, extendPacket3 0x79182ac1554143025d08430243026712⟩,
    ⟨extendPacket3 0x8007c0074007c0062007c00080008, extendPacket3 0x7f8022885d082288430222887f807f80⟩,
    ⟨extendPacket3 0x100048004000480048004000340040, extendPacket3 0x145b8424045b845b842404790c2404⟩,
    ⟨extendPacket3 0x200028002000280020002000200020, extendPacket3 0x1607ee001607ee00160016001600160⟩,
    ⟨extendPacket3 0x620058005800500050005800500074, extendPacket3 0x43025b905b90241024105b9024105d08⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2c002a0051002a002a005e00510011, extendPacket3 0x60009000a000a000c000e00090001, extendPacket3 0x6181806114418061806408c50055500⟩,
      ⟨extendPacket3 0x180056005300560054005b00140008, extendPacket3 0xc000d0013000e0012001300180004, extendPacket3 0x1e000a0a11220a0a484840a150280780⟩,
      ⟨extendPacket3 0x590053005400530042001c001c0051, extendPacket3 0xd0013001400130014001c001c0009, extendPacket3 0x2851122186011224242052805285005⟩,
      ⟨extendPacket3 0xc0002001300020053000100010059, extendPacket3 0x160019001b001a001500290029000d, extendPacket3 0x2a80606300306061221050505050285⟩,
      ⟨extendPacket3 0x56001c0005001c000d005e00510011, extendPacket3 0x2a001c001e001c001b000e00090001, extendPacket3 0x1806052828050528002d000000000000⟩,
      ⟨extendPacket3 0xb002a0051002a002a005e00510011, extendPacket3 0x350009000a000a000c000e00090001, extendPacket3 0x330000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x18600116040d0106400f612d414c2204⟩,
      ⟨0, 2, extendPacket3 0x1a9e01ab00000ac646710282147801ab⟩,
      ⟨0, 3, extendPacket3 0x1d01ab25320000100d06e7000075a0⟩,
      ⟨0, 4, extendPacket3 0x1ab0420412012a61414213f00000000⟩,
      ⟨0, 5, extendPacket3 0x113f0000000000000000032908850000⟩,
      ⟨1, 2, extendPacket3 0xda30ad6180101ab0c15420900000000⟩,
      ⟨1, 3, extendPacket3 0x1b60000015a01ab080c620403290329⟩,
      ⟨1, 4, extendPacket3 0x7c12b6546e04300c74412041410000⟩,
      ⟨1, 5, extendPacket3 0x1b60000000000000000032900000000⟩,
      ⟨2, 3, extendPacket3 0x49d000029270000012f04042720048f⟩,
      ⟨2, 4, extendPacket3 0x28204fc006104fc012f01ab14750000⟩,
      ⟨2, 5, extendPacket3 0x923000000000000000000002d270000⟩,
      ⟨3, 4, extendPacket3 0x1034040d1024012f246800000000⟩,
      ⟨3, 5, extendPacket3 0x1b60000000000000000040424040000⟩,
      ⟨4, 5, extendPacket3 0x1ab0000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x800580014001900110042005e0019, extendPacket3 0x40020001c000100010012000e0005, extendPacket3 0x2a805280304820c11441424201860a41⟩,
      ⟨extendPacket3 0x4005f0058001e0016005c00130052, extendPacket3 0x1200270020000600060014001b001a, extendPacket3 0x282810c25280208a1e0001e030030066⟩,
      ⟨extendPacket3 0x55000e002c0007005900580058005a, extendPacket3 0x1b002d00240007000900200024001e, extendPacket3 0x2d60060618004b0a414b0019800924⟩,
      ⟨extendPacket3 0x5d0012001800190011001a00090057, extendPacket3 0x1f00310028000100010032002d0023, extendPacket3 0x285222266000000000008a228050303⟩,
      ⟨extendPacket3 0x8005a0009001900110042005e0019, extendPacket3 0x40039002a000100010012000e0005, extendPacket3 0x6602d000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x20e801160724227714140bc001c7300f⟩,
      ⟨0, 2, extendPacket3 0x23bd412007242aff14140282186d0545⟩,
      ⟨0, 3, extendPacket3 0x1ca5280412000000a6b000001a62468⟩,
      ⟨0, 4, extendPacket3 0x212200000000000000000a0a088501ca⟩,
      ⟨0, 5, extendPacket3 0x1ca08850923⟩,
      ⟨1, 2, extendPacket3 0xba128c0112203840b2503b031b61b28⟩,
      ⟨1, 3, extendPacket3 0x1ab33e81122000009230000032401ab⟩,
      ⟨1, 4, extendPacket3 0x94222ca154e00000000412001c701ca⟩,
      ⟨1, 5, extendPacket3 0x15de0000000043a200000282⟩,
      ⟨2, 3, extendPacket3 0x29f191724090923032900003e8a0c07⟩,
      ⟨2, 4, extendPacket3 0x2820000015a00000000006139520923⟩,
      ⟨2, 5, extendPacket3 0x13b00000000000019a70000⟩,
      ⟨3, 4, extendPacket3 0x6100bd240900000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x249900000000000024040000⟩,
      ⟨4, 5, extendPacket3 0x6100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x510019001100540007004500560012, extendPacket3 0x900020002001400070015000a0012, extendPacket3 0x414120c141414848410a09090a0a2222⟩,
      ⟨extendPacket3 0x45001e0007001b005e000500590003, extendPacket3 0x1300050007001b000e001d000d0013, extendPacket3 0x909208a03034803410a28280a412222⟩,
      ⟨extendPacket3 0x70007004200570007001800570012, extendPacket3 0x230007001100270007002800230012, extendPacket3 0x4848004b4242004b00006180004b0000⟩,
      ⟨extendPacket3 0x510019001100540007001d00560012, extendPacket3 0x900020002001400070035000a0012, extendPacket3 0x40a100000000⟩], [
      ⟨0, 1, extendPacket3 0x48032277401b4a2c080c42680a6b23ce⟩,
      ⟨0, 2, extendPacket3 0xa0a0394021208e90206209400610000⟩,
      ⟨0, 3, extendPacket3 0x41410000000018014b2a087008e90000⟩,
      ⟨0, 4, extendPacket3 0x1d0000435312c70000209400000524⟩,
      ⟨0, 5, extendPacket3 0x42680000000002e30000234508e90000⟩,
      ⟨1, 2, extendPacket3 0x2aff0923408b0b25412003240000⟩,
      ⟨1, 3, extendPacket3 0x408b0329412001ab0000⟩,
      ⟨1, 4, extendPacket3 0x95f0000015a024e0000414100000545⟩,
      ⟨1, 5, extendPacket3 0x88800000a0a022f0000032901a60000⟩,
      ⟨2, 3, extendPacket3 0x923000000000923009909230000⟩,
      ⟨2, 4, extendPacket3 0xcc0000000000000000⟩,
      ⟨2, 5, extendPacket3 0xad0000000009230000⟩,
      ⟨3, 4, extendPacket3 0x6100000000⟩,
      ⟨4, 5, extendPacket3 0x6100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf00540016002c001c00190007001a, extendPacket3 0x27001400050024001a000100030016, extendPacket3 0x4b48481e00061801e020c14b0008a2⟩,
      ⟨extendPacket3 0x17001b00560018000a001e0008000b, extendPacket3 0x2b001b000d0028001c000600040017, extendPacket3 0x4b480318061e0001e0208a4b0008a2⟩,
      ⟨extendPacket3 0xf001700020006001c00070007001a, extendPacket3 0x27002f0019002e001a000700030016, extendPacket3 0x4b060618180000004b00000000⟩], [
      ⟨0, 1, extendPacket3 0x4a3c00000844000022774a8c01ca⟩,
      ⟨0, 2, extendPacket3 0x355408b02120ac60000228f092e0888⟩,
      ⟨0, 3, extendPacket3 0x614209032902820000000000000000⟩,
      ⟨0, 4, extendPacket3 0x25e021200000000000000000524⟩,
      ⟨0, 5, extendPacket3 0x3340282000000000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x1d08e9000000ad0b2503b042040000⟩,
      ⟨1, 3, extendPacket3 0x1ab1ae2112210890282000003290000⟩,
      ⟨1, 4, extendPacket3 0x12d7000004510061000000000545⟩,
      ⟨1, 5, extendPacket3 0x89502e3000004300000000000000000⟩,
      ⟨2, 3, extendPacket3 0x1ab0c1510890888000003290000⟩,
      ⟨2, 4, extendPacket3 0xdc000004510061015300000000⟩,
      ⟨2, 5, extendPacket3 0x92301ab000000000000000000000000⟩,
      ⟨3, 4, extendPacket3 0x40d00000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x1ab0000000004300000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5200050045000500450059000f005f, extendPacket3 0x38001e0016001d0013000900070027, extendPacket3 0x66002d09090c21090902850483004b⟩,
      ⟨extendPacket3 0x5a0009005f001f00570002001b0017, extendPacket3 0x3c002a0027002f0027001a001f002b, extendPacket3 0x66005510890483090906060483004b⟩,
      ⟨extendPacket3 0x52000c001a001a0045001b000f005f, extendPacket3 0x380034003100320013001b00070027, extendPacket3 0x78198008a20000048300000000⟩], [
      ⟨0, 1, extendPacket3 0x39403290a6b0942228f006c0000⟩,
      ⟨0, 2, extendPacket3 0x334039408180ac60329000009420061⟩,
      ⟨0, 3, extendPacket3 0x1ae20a0a040409230061⟩,
      ⟨0, 4, extendPacket3 0x36af0419228f08850000⟩,
      ⟨0, 5, extendPacket3 0x334000000002c4d012f000000000000⟩,
      ⟨1, 2, extendPacket3 0xa6b18600282080c000000000923⟩,
      ⟨1, 3, extendPacket3 0x1ca000002820000200d01ab01ab⟩,
      ⟨1, 4, extendPacket3 0x611019067e0d5b000001c70000⟩,
      ⟨1, 5, extendPacket3 0x89500bd02e30000080c000000000ba1⟩,
      ⟨2, 3, extendPacket3 0x1d099e00000000000000000db30000⟩,
      ⟨2, 4, extendPacket3 0x610000015a0061000000000dd20000⟩,
      ⟨2, 5, extendPacket3 0x92300bd088800000000000000000329⟩,
      ⟨3, 4, extendPacket3 0xbd000000610000200d00000000⟩,
      ⟨3, 5, extendPacket3 0xbd0000000000000000000001ab⟩,
      ⟨4, 5, extendPacket3 0xbd01ca24680000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 676 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 676 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 676 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676

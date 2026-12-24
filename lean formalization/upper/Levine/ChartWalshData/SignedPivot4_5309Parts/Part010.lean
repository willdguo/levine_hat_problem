import Levine.ChartWalshData.SignedPivot4_5309Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 5309 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 3 0

def packet8 : Section.Packet :=
  ⟨3, masks 8 3 [0x920092009200cc00f8000f00bb00bf], 7, ![
    ⟨extendPacket8 0xf100f100f100f100f1005900f100f1, extendPacket8 0x4100410041004100413cc100410041⟩,
    ⟨extendPacket8 0xd400d400d400c200c2002a00d40082, extendPacket8 0x2c282c282c283222322218a22c282422⟩,
    ⟨extendPacket8 0x480048004800940094007c0082007c, extendPacket8 0x6980698069803a283a2810a8242210a8⟩,
    ⟨extendPacket8 0x820082008200c000c000c000680068, extendPacket8 0x24222422242254445444544468c468c4⟩,
    ⟨extendPacket8 0x200020002000d0009000d000d000d0, extendPacket8 0x1440144014454504250545054505450⟩,
    ⟨extendPacket8 0x400040004000a800e8004000400040, extendPacket8 0x1600160016003c802a80160016001600⟩,
    ⟨extendPacket8 0xd000d000d000e000a000e000e000e0, extendPacket8 0x54505450545055004300550055005500⟩], [
    ⟨16, [
      ⟨extendPacket8 0xd400d400d400c200a7002a002100fe, extendPacket8 0x20002000200020007000200110006, extendPacket8 0x2828282828282222004b08a24411208a⟩,
      ⟨extendPacket8 0x480048004800a700c000c000e0001b, extendPacket8 0x4000400040007000800080040000b, extendPacket8 0x618061806180004b44444444550008a2⟩,
      ⟨extendPacket8 0x1e001e001e00c0003100f5000a0014, extendPacket8 0xe000e000e000800090015004c000c, extendPacket8 0x208a208a208a44445005483018062828⟩,
      ⟨extendPacket8 0xf400f400f4003100020046001500fe, extendPacket8 0x12001200120009000a001e00530006, extendPacket8 0x210c210c210c50050066001e09090000⟩,
      ⟨extendPacket8 0x50005000500a80004001f000e00fe, extendPacket8 0x130013001300200014001f005e0006, extendPacket8 0x2d002d002d3480007804c8001e0000⟩,
      ⟨extendPacket8 0x1b001b001b003c0050002a002100fe, extendPacket8 0x1d001d001d00240018000200110006, extendPacket8 0x48034803480302a81414000000000000⟩], [
      ⟨0, 1, extendPacket8 0x8dd08dd08dd007f007f0fc8074f002a⟩,
      ⟨0, 2, extendPacket8 0x414141414141007f007f076a00000000⟩,
      ⟨0, 3, extendPacket8 0x7f007f007f50df514f000049180888⟩,
      ⟨0, 4, extendPacket8 0x18401840184000000004edc071a0000⟩,
      ⟨0, 6, extendPacket8 0x74f0000⟩,
      ⟨1, 2, extendPacket8 0x8880888088813be002a08a2200e002a⟩,
      ⟨1, 3, extendPacket8 0x208a208a208a1420007f00de287d2802⟩,
      ⟨1, 4, extendPacket8 0x29d329d329d300000000007f1b360000⟩,
      ⟨1, 5, extendPacket8 0x27140000000000000000⟩,
      ⟨1, 6, extendPacket8 0x13100000⟩,
      ⟨2, 3, extendPacket8 0x499c499c499c14200000411428280888⟩,
      ⟨2, 4, extendPacket8 0x4141414141410000007f0000133a0000⟩,
      ⟨2, 5, extendPacket8 0x5be0000000000000000⟩,
      ⟨3, 4, extendPacket8 0x1fb01fb01fb0000145f4114551e0000⟩,
      ⟨3, 5, extendPacket8 0x140a0000000000000000⟩,
      ⟨3, 6, extendPacket8 0x465b0000⟩,
      ⟨4, 6, extendPacket8 0x71a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xa700a700a7002100e8001900a7000f, extendPacket8 0xb000b000b00110020002100070007, extendPacket8 0x4b004b004b44112a8020c1004b1441⟩,
      ⟨extendPacket8 0xf900f900f9001d00190050001b00d0, extendPacket8 0x2500250025003500210038000d0010, extendPacket8 0x660066006600122120c1141448035050⟩,
      ⟨extendPacket8 0xc200c200c200e0001b001a00d00021, extendPacket8 0x28002800280040002b005200100011, extendPacket8 0x2222222222225500480310c250504411⟩,
      ⟨extendPacket8 0xfc00fc00fc0013001d00150004000f, extendPacket8 0x3600360036004b0035005500120007, extendPacket8 0x50285028502822224209240918180000⟩,
      ⟨extendPacket8 0xd000d000d000f2001f00ff00a7000f, extendPacket8 0x40004000400052003f005f00070007, extendPacket8 0x5050505050502112004b001e00000000⟩,
      ⟨extendPacket8 0x2100210021002100e8001900a7000f, extendPacket8 0x410041004100110020002100070007, extendPacket8 0x44114411441100000000000000000000⟩], [
      ⟨0, 1, extendPacket8 0x26ef26ef26ef208a20a0002a08590055⟩,
      ⟨0, 2, extendPacket8 0x5508a227b5000013c1⟩,
      ⟨0, 3, extendPacket8 0x7f007f007f508a0000079e41414198⟩,
      ⟨0, 4, extendPacket8 0x594000020df00000055⟩,
      ⟨0, 5, extendPacket8 0x61a061a061a0055039a34d500000000⟩,
      ⟨0, 6, extendPacket8 0x55005500550000000034d500000000⟩,
      ⟨1, 2, extendPacket8 0x662a662a662a0220039a008b200e3480⟩,
      ⟨1, 3, extendPacket8 0x26ba26ba26ba276b414113be280200d9⟩,
      ⟨1, 4, extendPacket8 0xeb80eb80eb822ff002a00551b1c076d⟩,
      ⟨1, 5, extendPacket8 0x140a140a140a02201b1c000000000000⟩,
      ⟨1, 6, extendPacket8 0x7b40000000000000000⟩,
      ⟨2, 3, extendPacket8 0x194349c9007f69432053⟩,
      ⟨2, 4, extendPacket8 0x481848184818000008a2005500001367⟩,
      ⟨2, 5, extendPacket8 0x12101210121000000000000000000000⟩,
      ⟨3, 4, extendPacket8 0x508a4141000041410000⟩,
      ⟨3, 5, extendPacket8 0x61a061a061a1943105b005500000000⟩,
      ⟨3, 6, extendPacket8 0x508a0000005500000000⟩,
      ⟨4, 5, extendPacket8 0x140a140a140a00000b47005500000000⟩,
      ⟨4, 6, extendPacket8 0x5940000005500000000⟩,
      ⟨5, 6, extendPacket8 0x140a140a140a00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf500f500f500110051003c00d400c2, extendPacket8 0x430043004300410041002400020022, extendPacket8 0x6018601860185500414102a828282222⟩,
      ⟨extendPacket8 0xf000f000f000030007001600c20012, extendPacket8 0x500050005000530047002600240032, extendPacket8 0x55005500550011224b4b140a22222222⟩,
      ⟨extendPacket8 0x1000100010048000500f3001600c2, extendPacket8 0x51005100510060004d002b00260022, extendPacket8 0x550055005506180282806060a0a0000⟩,
      ⟨extendPacket8 0x1f001f001f001e00f200fc00d400c2, extendPacket8 0x5f005f005f00660052002c00020022, extendPacket8 0x304830483048208a222210a400000000⟩,
      ⟨extendPacket8 0xf500f500f5001c0051003c00d400c2, extendPacket8 0x4300430043006c0041002400020022, extendPacket8 0x5280000000000000000⟩], [
      ⟨0, 1, extendPacket8 0x2a236f14fe00000000⟩,
      ⟨0, 2, extendPacket8 0x4114411441140000005500f400000000⟩,
      ⟨0, 3, extendPacket8 0x44800000139400000000⟩,
      ⟨0, 5, extendPacket8 0x140a140a140a00000000074000000000⟩,
      ⟨1, 2, extendPacket8 0x601a601a601a313e30ae008b002a1394⟩,
      ⟨1, 3, extendPacket8 0x2e182e182e1800007190007f207100d9⟩,
      ⟨1, 4, extendPacket8 0x2e182e182e18002a208a00001345276b⟩,
      ⟨1, 5, extendPacket8 0x14201420142005be1b1c07153b381420⟩,
      ⟨1, 6, extendPacket8 0x5500550055059403b0000000000000⟩,
      ⟨2, 3, extendPacket8 0x90c090c090c1ca859b8005528280000⟩,
      ⟨2, 4, extendPacket8 0x481848184818000008a2000000000000⟩,
      ⟨2, 5, extendPacket8 0x140a140a140a059400000715000000a6⟩,
      ⟨2, 6, extendPacket8 0x64f064f064f059403b0000000000000⟩,
      ⟨3, 4, extendPacket8 0x1d101d101d1140a0000000000000000⟩,
      ⟨3, 5, extendPacket8 0x1420142014204c08105b0740000000d9⟩,
      ⟨3, 6, extendPacket8 0x5c10000000000000000⟩,
      ⟨4, 5, extendPacket8 0xb47000000000747⟩,
      ⟨4, 6, extendPacket8 0x61a061a061a05c10000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x800080008000200c20009001f003c, extendPacket8 0x2400240024000a00020039001f0024, extendPacket8 0x1e001e001e00444422220285208a02a8⟩,
      ⟨extendPacket8 0x160016001600d000f60006000d001d, extendPacket8 0x2a002a002a00100046003e002b0035, extendPacket8 0x1e001e001e0050500a0a060602a802a8⟩,
      ⟨extendPacket8 0x800080008004600f4000a0012003c, extendPacket8 0x2400240024001e004c004a00340024, extendPacket8 0x1e2828018622220000⟩,
      ⟨extendPacket8 0x80008000800fe00c20005001f003c, extendPacket8 0x240024002400260002004d001f0024, extendPacket8 0x140a0000050500000000⟩], [
      ⟨0, 1, extendPacket8 0x14d427140738⟩,
      ⟨0, 2, extendPacket8 0x803002a008c⟩,
      ⟨0, 3, extendPacket8 0x528000000000⟩,
      ⟨0, 4, extendPacket8 0x460100000000⟩,
      ⟨0, 5, extendPacket8 0x715071a0712⟩,
      ⟨0, 6, extendPacket8 0x71500000000⟩,
      ⟨1, 2, extendPacket8 0x2e322e322e320000233a0803273e1394⟩,
      ⟨1, 3, extendPacket8 0x269026902690508a61e113c1073000d9⟩,
      ⟨1, 4, extendPacket8 0x7f03e5008b1c2c076d⟩,
      ⟨1, 5, extendPacket8 0x121012101210002a1b1c079e331e1420⟩,
      ⟨1, 6, extendPacket8 0x622e079e00000000⟩,
      ⟨2, 3, extendPacket8 0x282828282828145f08880000208a0000⟩,
      ⟨2, 4, extendPacket8 0x7f08a200000000008c⟩,
      ⟨2, 5, extendPacket8 0x121012101210002a00000715071a00a6⟩,
      ⟨2, 6, extendPacket8 0x71500000000⟩,
      ⟨3, 4, extendPacket8 0x50df0000000008880000⟩,
      ⟨3, 5, extendPacket8 0x121012101210140a105b000007cb00d9⟩,
      ⟨4, 5, extendPacket8 0xb470000074f0747⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xd000d000d00f300f3000f00f80006, extendPacket8 0x3700370037000b000b00070038003e, extendPacket8 0x5028502850280606060610c20a141806⟩,
      ⟨extendPacket8 0x400040004000f000600d000ff000a, extendPacket8 0x42004200420027001e0010005f004a, extendPacket8 0x502850285028140a06065050001e1806⟩,
      ⟨extendPacket8 0xd000d000d00fc00f300fa00f60006, extendPacket8 0x3700370037002c000b00120066003e, extendPacket8 0x120c000040920a0a0000⟩], [
      ⟨0, 1, extendPacket8 0xeb80eb80eb80220039a134a0f3c0000⟩,
      ⟨0, 2, extendPacket8 0x481848184818002a00001bc2002a0000⟩,
      ⟨0, 3, extendPacket8 0x119e04040000080c0000⟩,
      ⟨0, 4, extendPacket8 0x134a071a0000⟩,
      ⟨0, 5, extendPacket8 0x140a140a140a00000000000000000000⟩,
      ⟨1, 2, extendPacket8 0x2a002a002a020a0b12080327142006⟩,
      ⟨1, 3, extendPacket8 0x119e000041412f4d0000⟩,
      ⟨1, 4, extendPacket8 0xeb80eb80eb80000002a00de1c79002a⟩,
      ⟨1, 5, extendPacket8 0x1ca81ca81ca8020a1b1c0000071a002a⟩,
      ⟨1, 6, extendPacket8 0x1ca81ca81ca80000000000001c06002a⟩,
      ⟨2, 3, extendPacket8 0xd1c0404000028572857⟩,
      ⟨2, 4, extendPacket8 0x481848184818000008a20000007f1367⟩,
      ⟨2, 5, extendPacket8 0x5c125c125c12000000000000071a1420⟩,
      ⟨2, 6, extendPacket8 0x4e024e024e0200000000000000001420⟩,
      ⟨3, 4, extendPacket8 0x404000000000804⟩,
      ⟨3, 5, extendPacket8 0xd1c105b0000460e0804⟩,
      ⟨3, 6, extendPacket8 0x550804⟩,
      ⟨4, 5, extendPacket8 0x140a140a140a00000b470000071a0000⟩,
      ⟨4, 6, extendPacket8 0x550000⟩,
      ⟨5, 6, extendPacket8 0x140a140a140a000000000000460e0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1300130013001200f500e000f500f7, extendPacket8 0x39003900390012001500400013003f, extendPacket8 0x11221122112266001818550050281806⟩,
      ⟨extendPacket8 0x1a001a001a000d00f700f900fc00fb, extendPacket8 0x4c004c004c002d001f0061002a004b, extendPacket8 0x11221122112252801818660050281806⟩,
      ⟨extendPacket8 0x1300130013001f00f5001300f500f7, extendPacket8 0x3900390039003f0015006b0013003f, extendPacket8 0x34800000330000000000⟩], [
      ⟨0, 1, extendPacket8 0xe920e920e922280000027140f3c0000⟩,
      ⟨0, 2, extendPacket8 0x90c090c090c00000000000000000000⟩,
      ⟨0, 3, extendPacket8 0x2a002a002a44800000720a49180000⟩,
      ⟨0, 4, extendPacket8 0x140a0000⟩,
      ⟨0, 5, extendPacket8 0x140a140a140a0000000000de00000000⟩,
      ⟨0, 6, extendPacket8 0x74000000000⟩,
      ⟨1, 2, extendPacket8 0x22800888000000002006⟩,
      ⟨1, 3, extendPacket8 0x63c113c10000002a0000⟩,
      ⟨1, 4, extendPacket8 0xe920e920e9213c1005500001c2c002a⟩,
      ⟨1, 5, extendPacket8 0x1c821c821c822280000013941c2c002a⟩,
      ⟨1, 6, extendPacket8 0x1c821c821c820000000007150000002a⟩,
      ⟨2, 3, extendPacket8 0x2a002a002a44800888000000002857⟩,
      ⟨2, 4, extendPacket8 0x9590959095900000000000000001367⟩,
      ⟨2, 5, extendPacket8 0x1d061d061d0600000000000000001420⟩,
      ⟨2, 6, extendPacket8 0xf430f430f4300000000000000001420⟩,
      ⟨3, 4, extendPacket8 0x2a002a002a4480039a00005a080804⟩,
      ⟨3, 5, extendPacket8 0x2a002a002a41410000074049180804⟩,
      ⟨3, 6, extendPacket8 0x2a002a002a00000000074000000804⟩,
      ⟨4, 5, extendPacket8 0x140a140a140a05c100000000140a0000⟩,
      ⟨5, 6, extendPacket8 0x140a140a140a00000000411400000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 5309 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 2 0

def packet9 : Section.Packet :=
  ⟨2, masks 8 2 [0xeb006300d30065], 7, ![
    ⟨extendPacket9 0xf100b100f10082, extendPacket9 0x41164100412422⟩,
    ⟨extendPacket9 0xd40094009400b1, extendPacket9 0x2c283a283a281641⟩,
    ⟨extendPacket9 0x8200e800e800e8, extendPacket9 0x24222a802a802a80⟩,
    ⟨extendPacket9 0xc0008000820080, extendPacket9 0x5444424424224244⟩,
    ⟨extendPacket9 0xd000c200c000d4, extendPacket9 0x5450322254442c28⟩,
    ⟨extendPacket9 0xe8009000900090, extendPacket9 0x2a80425042504250⟩,
    ⟨extendPacket9 0xa000e000e000e0, extendPacket9 0x4300550055005500⟩], [
    ⟨16, [
      ⟨extendPacket9 0xa700e800e800e8, extendPacket9 0x7000400040004, extendPacket9 0x4b2a802a802a80⟩,
      ⟨extendPacket9 0x14003100190002, extendPacket9 0xa000900050009, extendPacket9 0x4848500520c14224⟩,
      ⟨extendPacket9 0xe8001400160031, extendPacket9 0x20000a000a000a, extendPacket9 0x2a8018601e005005⟩,
      ⟨extendPacket9 0x1900fc00c000d4, extendPacket9 0x21000e00100010, extendPacket9 0x20c1408c44442828⟩,
      ⟨extendPacket9 0x5100c20031000f, extendPacket9 0x41001000110017, extendPacket9 0x4141222250051089⟩,
      ⟨extendPacket9 0x13000f00e800e8, extendPacket9 0x4d001700040004, extendPacket9 0x303004b00000000⟩], [
      ⟨0, 1, extendPacket9 0x20df19a9333431a1⟩,
      ⟨0, 2, extendPacket9 0xa1702cd2f9c⟩,
      ⟨0, 3, extendPacket9 0x414152d5052c61b4⟩,
      ⟨0, 4, extendPacket9 0x7f44472828⟩,
      ⟨0, 5, extendPacket9 0x3d5000000000000⟩,
      ⟨1, 2, extendPacket9 0x41e2ab70a1034d5⟩,
      ⟨1, 3, extendPacket9 0x44b58bd0a105015⟩,
      ⟨1, 4, extendPacket9 0x223f1420112b⟩,
      ⟨1, 5, extendPacket9 0xf16000000000000⟩,
      ⟨1, 6, extendPacket9 0x4a36000000000000⟩,
      ⟨2, 3, extendPacket9 0x44b43de0000224a⟩,
      ⟨2, 4, extendPacket9 0x2a00000888⟩,
      ⟨2, 6, extendPacket9 0x3aa000000000000⟩,
      ⟨3, 4, extendPacket9 0x14200000⟩,
      ⟨3, 5, extendPacket9 0x4e02000000000000⟩,
      ⟨3, 6, extendPacket9 0x4141000000000000⟩,
      ⟨5, 6, extendPacket9 0x4a1c000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xd000f7000b003c, extendPacket9 0x10003b002d0014, extendPacket9 0x5050140a480302a8⟩,
      ⟨extendPacket9 0x400e00050000d, extendPacket9 0x1200400030001e, extendPacket9 0x7855001414002d⟩,
      ⟨extendPacket9 0x46005100460012, extendPacket9 0x1e0041003a0021, extendPacket9 0x1e4141001e6600⟩,
      ⟨extendPacket9 0x3c000800e00021, extendPacket9 0x22004400400022, extendPacket9 0x2a8078055004411⟩,
      ⟨extendPacket9 0xfc001c001500f8, extendPacket9 0x2a004e0063002c, extendPacket9 0x408c04c809092094⟩,
      ⟨extendPacket9 0xf20013000b003c, extendPacket9 0x540059002d0014, extendPacket9 0x1212030300000000⟩], [
      ⟨0, 1, extendPacket9 0x19fc007f25d4⟩,
      ⟨0, 2, extendPacket9 0xf1600552714⟩,
      ⟨0, 3, extendPacket9 0x554b007f64c0⟩,
      ⟨0, 4, extendPacket9 0x112144120000⟩,
      ⟨0, 5, extendPacket9 0x140a00000000⟩,
      ⟨0, 6, extendPacket9 0x140a05530000⟩,
      ⟨1, 2, extendPacket9 0x208a029f28022741⟩,
      ⟨1, 3, extendPacket9 0x49e300002a9a46df⟩,
      ⟨1, 4, extendPacket9 0x8a2029f13be007f⟩,
      ⟨1, 5, extendPacket9 0x2714002a11730055⟩,
      ⟨1, 6, extendPacket9 0x8a2002a1b1c0000⟩,
      ⟨2, 3, extendPacket9 0x103e02ca221202c0⟩,
      ⟨2, 4, extendPacket9 0x41410295⟩,
      ⟨2, 5, extendPacket9 0x2320000000000295⟩,
      ⟨2, 6, extendPacket9 0x2a050100000000⟩,
      ⟨3, 4, extendPacket9 0x41140000413e007f⟩,
      ⟨3, 5, extendPacket9 0xc96000005790055⟩,
      ⟨3, 6, extendPacket9 0x1041050100000000⟩,
      ⟨4, 5, extendPacket9 0xb08002a468a0000⟩,
      ⟨4, 6, extendPacket9 0x55052b44120000⟩,
      ⟨5, 6, extendPacket9 0x4a1c000007cb0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xc0002a001100e0, extendPacket9 0x8001400410040, extendPacket9 0x444408a255005500⟩,
      ⟨extendPacket9 0x21001b00080051, extendPacket9 0x11001d00440042, extendPacket9 0x4411048307804141⟩,
      ⟨extendPacket9 0xf5002100f60008, extendPacket9 0x130021004a0044, extendPacket9 0x18184411410a0780⟩,
      ⟨extendPacket9 0x70004000c0007, extendPacket9 0x47002200660053, extendPacket9 0x4b483002a80303⟩,
      ⟨extendPacket9 0xa002a00f2001a, extendPacket9 0x6c001400680065, extendPacket9 0x18060000112210c2⟩], [
      ⟨0, 1, extendPacket9 0x8f702e01126334b⟩,
      ⟨0, 2, extendPacket9 0x7f07cb00000d83⟩,
      ⟨0, 3, extendPacket9 0x51000501052c2581⟩,
      ⟨0, 4, extendPacket9 0x44b052b44120d83⟩,
      ⟨0, 5, extendPacket9 0x44150000050b⟩,
      ⟨0, 6, extendPacket9 0x55000005060521⟩,
      ⟨1, 2, extendPacket9 0x208a0a1702983640⟩,
      ⟨1, 3, extendPacket9 0x18e343a1002a468a⟩,
      ⟨1, 4, extendPacket9 0x8dd02b544120295⟩,
      ⟨1, 5, extendPacket9 0x280208f7110c16ca⟩,
      ⟨1, 6, extendPacket9 0x888000005060000⟩,
      ⟨2, 3, extendPacket9 0x103e02ca052c224a⟩,
      ⟨2, 4, extendPacket9 0xa3d05530000⟩,
      ⟨2, 5, extendPacket9 0x2802000002cd02c0⟩,
      ⟨2, 6, extendPacket9 0x506050b⟩,
      ⟨3, 4, extendPacket9 0x554b002a50180000⟩,
      ⟨3, 5, extendPacket9 0x1014000005060000⟩,
      ⟨3, 6, extendPacket9 0x1014000000000000⟩,
      ⟨4, 6, extendPacket9 0x521⟩,
      ⟨5, 6, extendPacket9 0x5060000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x3100f3000f001d, extendPacket9 0x90019000f0036, extendPacket9 0x50052424004b02a8⟩,
      ⟨extendPacket9 0xd00f8000400f7, extendPacket9 0x2b002c0022003b, extendPacket9 0x120c209460600a0a⟩,
      ⟨extendPacket9 0xf6000b001d000a, extendPacket9 0x4600350027004d, extendPacket9 0x410a0033420908a2⟩,
      ⟨extendPacket9 0x3001f0012001d, extendPacket9 0x55003f00280036, extendPacket9 0x303048322220000⟩], [
      ⟨0, 1, extendPacket9 0xcbc2d030000002a⟩,
      ⟨0, 2, extendPacket9 0x7f0ddc0000079e⟩,
      ⟨0, 3, extendPacket9 0x4141005505530000⟩,
      ⟨0, 4, extendPacket9 0x44b00004412002a⟩,
      ⟨0, 5, extendPacket9 0xb08055402cd002a⟩,
      ⟨0, 6, extendPacket9 0x3d500000000002a⟩,
      ⟨1, 2, extendPacket9 0x208a20a022120dd6⟩,
      ⟨1, 3, extendPacket9 0x145f0000002a0000⟩,
      ⟨1, 4, extendPacket9 0x461280200000000⟩,
      ⟨1, 5, extendPacket9 0x273e20a0002a0000⟩,
      ⟨1, 6, extendPacket9 0x499c000000000000⟩,
      ⟨2, 3, extendPacket9 0x41410055221202c0⟩,
      ⟨2, 4, extendPacket9 0x2a088841410888⟩,
      ⟨2, 5, extendPacket9 0x2320000000000888⟩,
      ⟨2, 6, extendPacket9 0x888⟩,
      ⟨3, 4, extendPacket9 0x44b007f0000002a⟩,
      ⟨3, 5, extendPacket9 0x551e0055002a0000⟩,
      ⟨3, 6, extendPacket9 0x42c1000000000000⟩,
      ⟨4, 5, extendPacket9 0x5500000000⟩,
      ⟨4, 6, extendPacket9 0x380000000000000⟩,
      ⟨5, 6, extendPacket9 0x4a1c000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1d00f400fe001f, extendPacket9 0x33004a000e003f, extendPacket9 0x52800924208a140a⟩,
      ⟨extendPacket9 0x1700fb00f50005, extendPacket9 0x5f005d0023005a, extendPacket9 0x4b00092428280528⟩,
      ⟨extendPacket9 0xfb00f400fa00f2, extendPacket9 0x6d004a002c0061, extendPacket9 0x1980000008a21122⟩], [
      ⟨0, 1, extendPacket9 0xdf62828208a⟩,
      ⟨0, 2, extendPacket9 0x5540000002a⟩,
      ⟨0, 3, extendPacket9 0x4114000025ab⟩,
      ⟨0, 4, extendPacket9 0x5540000002a⟩,
      ⟨0, 6, extendPacket9 0x41140000050b⟩,
      ⟨1, 2, extendPacket9 0xa172a9a3640⟩,
      ⟨1, 3, extendPacket9 0x5dc300552d2e5280⟩,
      ⟨1, 4, extendPacket9 0xcc302b505531420⟩,
      ⟨1, 5, extendPacket9 0xc960000226d0000⟩,
      ⟨1, 6, extendPacket9 0x411405010000551e⟩,
      ⟨2, 3, extendPacket9 0x51000055052c224a⟩,
      ⟨2, 4, extendPacket9 0xa3d0553002a⟩,
      ⟨2, 5, extendPacket9 0x380000002cd0000⟩,
      ⟨2, 6, extendPacket9 0x50100000000⟩,
      ⟨3, 4, extendPacket9 0x140a005500000000⟩,
      ⟨3, 5, extendPacket9 0x4d820000002a0000⟩,
      ⟨3, 6, extendPacket9 0x528000000000050b⟩,
      ⟨4, 5, extendPacket9 0x38000000000002a⟩,
      ⟨4, 6, extendPacket9 0x38005010000050b⟩,
      ⟨5, 6, extendPacket9 0x38000000000050b⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xd4000700fd00fa, extendPacket9 0x2005300670025, extendPacket9 0x2828030303304830⟩,
      ⟨extendPacket9 0x1e0003000300f5, extendPacket9 0x66007100690032, extendPacket9 0x208a030303304830⟩,
      ⟨extendPacket9 0x1a000700fd00fa, extendPacket9 0x74005300670025, extendPacket9 0x8a2000000000000⟩], [
      ⟨0, 1, extendPacket9 0xf4300002714⟩,
      ⟨0, 2, extendPacket9 0x1b1c00000a1d⟩,
      ⟨0, 3, extendPacket9 0x4141⟩,
      ⟨0, 4, extendPacket9 0x521⟩,
      ⟨0, 5, extendPacket9 0x50100000055⟩,
      ⟨1, 2, extendPacket9 0x2a112122122802⟩,
      ⟨1, 3, extendPacket9 0x20a00000⟩,
      ⟨1, 4, extendPacket9 0xa17055307b4⟩,
      ⟨1, 5, extendPacket9 0x88802e000554114⟩,
      ⟨1, 6, extendPacket9 0x2828050105060000⟩,
      ⟨2, 3, extendPacket9 0x22384141⟩,
      ⟨2, 4, extendPacket9 0x2a0a3d05530a37⟩,
      ⟨2, 5, extendPacket9 0x2828000000550055⟩,
      ⟨2, 6, extendPacket9 0x5060000⟩,
      ⟨3, 4, extendPacket9 0x11594141⟩,
      ⟨3, 5, extendPacket9 0x550000⟩,
      ⟨3, 6, extendPacket9 0x110c0000⟩,
      ⟨4, 5, extendPacket9 0x888002a00000055⟩,
      ⟨5, 6, extendPacket9 0x50100000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xe1004600f900f0, extendPacket9 0x19003a00450068, extendPacket9 0x55001e2a805500⟩,
      ⟨extendPacket9 0xe000c00070018, extendPacket9 0x7e0066004b006c, extendPacket9 0x1e04c80a0a6600⟩,
      ⟨extendPacket9 0x2500f0001a0015, extendPacket9 0x30068006c0072, extendPacket9 0x2409411408a22121⟩,
      ⟨extendPacket9 0x73001800940033, extendPacket9 0x5006c00020003, extendPacket9 0x2442618028281221⟩,
      ⟨extendPacket9 0xe1001700f900f0, extendPacket9 0x19007b00450068, extendPacket9 0x4b00000000⟩,
      ⟨extendPacket9 0xe1002500f900f0, extendPacket9 0x19000300450068, extendPacket9 0x240900000000⟩], [
      ⟨0, 1, extendPacket9 0x7f2ae2223831a1⟩,
      ⟨0, 2, extendPacket9 0x2a0a4202982714⟩,
      ⟨0, 3, extendPacket9 0x554141002a0000⟩,
      ⟨0, 4, extendPacket9 0x55007f000020a0⟩,
      ⟨0, 5, extendPacket9 0x50100000521⟩,
      ⟨0, 6, extendPacket9 0x441500000000⟩,
      ⟨1, 2, extendPacket9 0x208a208a00000000⟩,
      ⟨1, 3, extendPacket9 0x41e2215273e140a⟩,
      ⟨1, 4, extendPacket9 0x7f000005530521⟩,
      ⟨1, 5, extendPacket9 0x2a20df0a45578b⟩,
      ⟨1, 6, extendPacket9 0x2a20a02828578b⟩,
      ⟨2, 3, extendPacket9 0x41e438b25a6630b⟩,
      ⟨2, 4, extendPacket9 0x7f000005530000⟩,
      ⟨2, 5, extendPacket9 0x2a000002cd0000⟩,
      ⟨2, 6, extendPacket9 0x2a050100000000⟩,
      ⟨3, 4, extendPacket9 0x5500000000⟩,
      ⟨3, 5, extendPacket9 0x550000002a0000⟩,
      ⟨3, 6, extendPacket9 0x5500550000050b⟩,
      ⟨4, 5, extendPacket9 0x55005500000000⟩,
      ⟨4, 6, extendPacket9 0x55002a00000521⟩,
      ⟨5, 6, extendPacket9 0x5500000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xff0059001e00fd, extendPacket9 0x7f0005004e0076, extendPacket9 0x1e20c1208a02a8⟩,
      ⟨extendPacket9 0x9600cd00650017, extendPacket9 0xe00070003007b, extendPacket9 0x180604c828280a0a⟩,
      ⟨extendPacket9 0x8600a5006a006a, extendPacket9 0x16000b000c0005, extendPacket9 0x1818240908a208a2⟩], [
      ⟨0, 1, extendPacket9 0x2a00552828002a⟩,
      ⟨0, 2, extendPacket9 0x2a05010000079e⟩,
      ⟨0, 3, extendPacket9 0x41e05010000002a⟩,
      ⟨0, 4, extendPacket9 0x41e00000000002a⟩,
      ⟨0, 5, extendPacket9 0x2a⟩,
      ⟨0, 6, extendPacket9 0x2a⟩,
      ⟨1, 2, extendPacket9 0x208a08880dd6⟩,
      ⟨1, 3, extendPacket9 0x888208a0a3a0000⟩,
      ⟨1, 4, extendPacket9 0x8a2000000000000⟩,
      ⟨1, 5, extendPacket9 0x2a000000000000⟩,
      ⟨1, 6, extendPacket9 0x2a000022380000⟩,
      ⟨2, 3, extendPacket9 0x22380a48⟩,
      ⟨2, 4, extendPacket9 0x2a000000000888⟩,
      ⟨2, 5, extendPacket9 0x2a000000000888⟩,
      ⟨2, 6, extendPacket9 0x2a000002980888⟩,
      ⟨3, 4, extendPacket9 0x101400000000002a⟩,
      ⟨3, 5, extendPacket9 0x55000000000000⟩,
      ⟨3, 6, extendPacket9 0x550000002a0000⟩,
      ⟨4, 5, extendPacket9 0x55000000000000⟩,
      ⟨4, 6, extendPacket9 0x55000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 4 5309 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

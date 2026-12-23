import Levine.ChartWalshData.SignedPivot3_1292Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1292 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x3e007c001b0031004c006400410056], 6, ![
    ⟨extendPacket0 0x190019001100720011001100220071, extendPacket0 0x2a812a81550157025501550167426431⟩,
    ⟨extendPacket0 0x7a007a003c0034007a007200340012, extendPacket0 0x28822882068879082882570279086632⟩,
    ⟨extendPacket0 0x3c003c00720008003c000800080008, extendPacket0 0x688068857027f8006887f807f807f80⟩,
    ⟨extendPacket0 0x280028002000110020007000200020, extendPacket0 0x7ea47ea4012455010124316401240124⟩,
    ⟨extendPacket0 0x680060006000300068003400300034, extendPacket0 0x4eb03130313001704eb0790801707908⟩,
    ⟨extendPacket0 0x580050005800700058006000410050, extendPacket0 0x4fc030404fc031644fc0313065413040⟩], [
    ⟨16, [
      ⟨extendPacket0 0x190025001100250054001900080009, extendPacket0 0x100050001000a001400050004002d, extendPacket0 0x2a8024095500240948302a801e0020c1⟩,
      ⟨extendPacket0 0x25005f005f0019000e000a00020007, extendPacket0 0x500070007000c001e000e00090033, extendPacket0 0x2409048304832a80001e19800660004b⟩,
      ⟨extendPacket0 0x5f000d000d005f006400600004000f, extendPacket0 0x7000d000b000f0024002000120037, extendPacket0 0x483108940a10483484830301860208a⟩,
      ⟨extendPacket0 0xd0060000300060002000300080009, extendPacket0 0xd001000150033002a00230004002d, extendPacket0 0x4209303011220a0a0066033000000000⟩,
      ⟨extendPacket0 0xb0003001100250054001900080009, extendPacket0 0x1300130001000a001400050004002d, extendPacket0 0x48030033000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x888000043960888051c110000002249⟩,
      ⟨0, 2, extendPacket0 0x228520571259079e000019880601031d⟩,
      ⟨0, 3, extendPacket0 0x26930034043019f0000348007f920cb⟩,
      ⟨0, 4, extendPacket0 0x86300bb114402824408000001cc2147⟩,
      ⟨0, 5, extendPacket0 0x118c02824408113400000000⟩,
      ⟨1, 2, extendPacket0 0x483048304832a860c0b0b95180010db⟩,
      ⟨1, 3, extendPacket0 0x40600000016308880171052800000000⟩,
      ⟨1, 4, extendPacket0 0xeb00bb000008880852000018670000⟩,
      ⟨1, 5, extendPacket0 0x8880852031d000010c8⟩,
      ⟨2, 3, extendPacket0 0x408b10db0000031d00ee0888000010c8⟩,
      ⟨2, 4, extendPacket0 0x16300000c0b0000000010c8⟩,
      ⟨2, 5, extendPacket0 0x459210300001144⟩,
      ⟨3, 4, extendPacket0 0x408b3003016300000034000001ab0000⟩,
      ⟨3, 5, extendPacket0 0x1ab000000ee0000000010c8⟩,
      ⟨4, 5, extendPacket0 0x102700000000000000001144⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x54000e000e0008000d0008000a0006, extendPacket0 0x14001e001e0004000d0004000d001a, extendPacket0 0x4830208a410a7800122166001806001e⟩,
      ⟨extendPacket0 0x6000f00640004000300020006000e, extendPacket0 0x1e0027002200120013000a001b001e, extendPacket0 0x1e04c848481860122166001806001e⟩,
      ⟨extendPacket0 0x64000200070002000d0008000a0006, extendPacket0 0x24002a00270021000d0004000d001a, extendPacket0 0x48482442094260600000000000000000⟩,
      ⟨extendPacket0 0xa000e000e0008000d0008000a0006, extendPacket0 0x2a001e001e0004000d0004000d001a, extendPacket0 0x660000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x7561110151d440809170000⟩,
      ⟨0, 2, extendPacket0 0xcd42c5c435e500415c7440809172160⟩,
      ⟨0, 3, extendPacket0 0x30b8440800001001440823f10000⟩,
      ⟨0, 4, extendPacket0 0x88820ec4408006015c7000001ab2154⟩,
      ⟨0, 5, extendPacket0 0x2c0c10544c4861980000000000000000⟩,
      ⟨1, 2, extendPacket0 0xa0a080700c828040601031d18000013⟩,
      ⟨1, 3, extendPacket0 0x2690000044b00000171238121140000⟩,
      ⟨1, 4, extendPacket0 0xdf008f044b18670000000018000291⟩,
      ⟨1, 5, extendPacket0 0xdf008f051c21130000000000000000⟩,
      ⟨2, 3, extendPacket0 0xdf14580163000003f32103031d0027⟩,
      ⟨2, 4, extendPacket0 0xeb008f016300000601000000002249⟩,
      ⟨2, 5, extendPacket0 0xdf10db09df00000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x40bf00000000000001ab000001cc0000⟩,
      ⟨3, 5, extendPacket0 0x606720d8000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x600000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7000c000a000c000f0001000c0008, extendPacket0 0x270034002c00160027002900160004, extendPacket0 0x3480550186001e004c8005501985500⟩,
      ⟨extendPacket0 0xc00010004000a000c0009000e0001, extendPacket0 0x340039003200250034002d001f0029, extendPacket0 0x6180550186001e004c8005501985500⟩,
      ⟨extendPacket0 0x1000c000a000c000f0001000c0008, extendPacket0 0x390034002c00160027002900160004, extendPacket0 0x5500000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x11440b95051c000008880000⟩,
      ⟨0, 2, extendPacket0 0x45c0c841144088800da210308886568⟩,
      ⟨0, 3, extendPacket0 0x20d8145800000528258023f14408⟩,
      ⟨0, 4, extendPacket0 0x225a01101144006000ee000000340000⟩,
      ⟨0, 5, extendPacket0 0x20d80000000005c6000000007418⟩,
      ⟨1, 2, extendPacket0 0x25d0000000002820888000000000000⟩,
      ⟨1, 3, extendPacket0 0x762000000000601208b0000⟩,
      ⟨1, 4, extendPacket0 0x600000000000000000⟩,
      ⟨1, 5, extendPacket0 0x1400000084000000145000000000291⟩,
      ⟨2, 3, extendPacket0 0x4831cd0032900000483036d02821163⟩,
      ⟨2, 4, extendPacket0 0xdf0110000001ab0c0b000000000000⟩,
      ⟨2, 5, extendPacket0 0x1401054084001ab048300340000330d⟩,
      ⟨3, 4, extendPacket0 0x20d80110016300000000000000530000⟩,
      ⟨3, 5, extendPacket0 0x14020d80840000001ab000000000000⟩,
      ⟨4, 5, extendPacket0 0x14000000840006000ee000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x28004600520011006b0025002a005f, extendPacket0 0x80006000c00080003001100050017, extendPacket0 0x52800a0a442255001980240910c20483⟩,
      ⟨extendPacket0 0x31006e006e006b002d006100220071, extendPacket0 0x9000e000e000d0005000900010001, extendPacket0 0x50055028408c19801089242442424411⟩,
      ⟨extendPacket0 0x520077007f00420046006900340012, extendPacket0 0xa000f000f00110006000d00020002, extendPacket0 0x6064209002d44220a0a10a478002222⟩,
      ⟨extendPacket0 0x4b001a0071004a0057002d00160079, extendPacket0 0xb0012001100150007001500030005, extendPacket0 0x4831122441108a2030310890a0a0330⟩,
      ⟨extendPacket0 0x280045002e0011006b0025001e006b, extendPacket0 0x80015001600080003001100070007, extendPacket0 0x9094092000000000000208a6180⟩], [
      ⟨0, 1, extendPacket0 0xdf0a85031d2804185300005281442f⟩,
      ⟨0, 2, extendPacket0 0xc8447151807131c091728506675⟩,
      ⟨0, 3, extendPacket0 0x540c4631047f44080000110000000000⟩,
      ⟨0, 4, extendPacket0 0x9230157552c00001c9400000483⟩,
      ⟨0, 5, extendPacket0 0x20b80000000000000000⟩,
      ⟨1, 2, extendPacket0 0x8f01570000088800001088030e⟩,
      ⟨1, 3, extendPacket0 0x25d0239028200000000060100000000⟩,
      ⟨1, 4, extendPacket0 0x1ab04b718070000000000000282⟩,
      ⟨2, 3, extendPacket0 0x1853024a0888000023b500000000⟩,
      ⟨2, 4, extendPacket0 0x1ab015701ab0000209c00000282⟩,
      ⟨3, 4, extendPacket0 0x1060000000000000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x6e0028004e000e005a001b00120051, extendPacket0 0xe000800060037000a000f00110009, extendPacket0 0x408c5280410a410a0186480322220505⟩,
      ⟨extendPacket0 0x770031001c0046004b004600260032, extendPacket0 0xf0009000a0003000b00120013000a, extendPacket0 0x2d500502a80a0a04830a0a0a0a6006⟩,
      ⟨extendPacket0 0x68005200430057001c0057001a0043, extendPacket0 0x10000a000d000b000c00130015000b, extendPacket0 0x4b0060603034b000528030308a20303⟩,
      ⟨extendPacket0 0x71004b004d000e0077004e002e0028, extendPacket0 0x11000b00130037000f00160017000c, extendPacket0 0x4411048340a10000002d410a208a6600⟩], [
      ⟨0, 1, extendPacket0 0x25d008f03d50b9500da000023c56067⟩,
      ⟨0, 2, extendPacket0 0xc0b0000404348030459031d21146652⟩,
      ⟨0, 3, extendPacket0 0x40bf545c044b41140034408b22090034⟩,
      ⟨0, 4, extendPacket0 0xdf0000456b408b0000480300000000⟩,
      ⟨0, 5, extendPacket0 0x408b0000000000000000⟩,
      ⟨1, 2, extendPacket0 0xad50000024a031d045900000888031d⟩,
      ⟨1, 3, extendPacket0 0x4060020d06c900000171028221200034⟩,
      ⟨1, 4, extendPacket0 0x48301ab0000028200670000⟩,
      ⟨1, 5, extendPacket0 0x1ab0000000000000000⟩,
      ⟨2, 3, extendPacket0 0x40600000024a0a0a01450a0a03290000⟩,
      ⟨2, 4, extendPacket0 0xa0a00000000⟩,
      ⟨3, 4, extendPacket0 0x40600000016300000000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x4600190009002d0011000b0014001a, extendPacket0 0x600010039000e00010027000a0006, extendPacket0 0xa0a2a8002854209550040a1282808a2⟩,
      ⟨extendPacket0 0x140014002d00760001006b0028004b, extendPacket0 0xc000c0003001300390007000c000f, extendPacket0 0x2828282852800618050561802a8008a2⟩,
      ⟨extendPacket0 0x12005c0031002100310013001c001a, extendPacket0 0x120014000900180009000b000e0006, extendPacket0 0x222202a8500544115005212102a80000⟩], [
      ⟨0, 1, extendPacket0 0x28500000505067990000000023c50282⟩,
      ⟨0, 2, extendPacket0 0x26062656000042090000210321140b86⟩,
      ⟨0, 3, extendPacket0 0x2c380cb04120051c50502103220901b8⟩,
      ⟨0, 4, extendPacket0 0x226e226e0163423d0483000000000000⟩,
      ⟨0, 5, extendPacket0 0x101320b80483408b00000000⟩,
      ⟨1, 2, extendPacket0 0xdf00000000031d0000000008880000⟩,
      ⟨1, 3, extendPacket0 0x282019f0000000021200013⟩,
      ⟨1, 4, extendPacket0 0xeb00000282019f0000000000670000⟩,
      ⟨1, 5, extendPacket0 0x28200000000000000000000⟩,
      ⟨2, 3, extendPacket0 0xeb08880000031d0483210303290888⟩,
      ⟨2, 4, extendPacket0 0x8f000000000000000000000000⟩,
      ⟨2, 5, extendPacket0 0x1ab00000000⟩,
      ⟨3, 4, extendPacket0 0xeb20631144019f0145000000000000⟩,
      ⟨3, 5, extendPacket0 0x340000019f01ab00000000⟩,
      ⟨4, 5, extendPacket0 0x102700000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1292 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1292 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1292 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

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

end Levine.ChartWalshPrice.SignedPivot3_1292

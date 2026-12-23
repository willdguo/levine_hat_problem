import Levine.ChartWalshData.SignedPivot3_523Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x210013002100350057003700360051, 0x1a0078003a006b006b001b001b002c], 5, ![
    ⟨extendPacket2 0x4400190044001900190011006d002a, extendPacket2 0x7e182ac17e182ac12ac15541558918a2⟩,
    ⟨extendPacket2 0x52004c0052001e006a006a006a0074, extendPacket2 0x601201986012618a1ec21ec21ec27f48⟩,
    ⟨extendPacket2 0x1800520018005c0028005c005c0011, extendPacket2 0x7f9460127f94018c7ec4018c018c5541⟩,
    ⟨extendPacket2 0x21002800290038003c003800380028, extendPacket2 0x54117ec42b917ed006a87ed07ed07ec4⟩,
    ⟨extendPacket2 0x400048004000480070004000400078, extendPacket2 0x66079e0066079e007300660066078b0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x160019001800190019000e00070002, extendPacket2 0x30001000400010001000e00030009, extendPacket2 0x140a0a4107800a410a41018603030066⟩,
      ⟨extendPacket2 0x18004c000e001e0014001f0009000c, extendPacket2 0x4000200070002000c000f000d0012, extendPacket2 0x660001980198410a18600483028501e0⟩,
      ⟨extendPacket2 0x21001e00400007001a001c000e000e, extendPacket2 0x800060010000300120014000e001b, extendPacket2 0x4411208a066003031122052801860186⟩,
      ⟨extendPacket2 0x730007000400140017000d00070002, extendPacket2 0xa000700110014001f001500030009, extendPacket2 0x30030303007848480303002d00000000⟩,
      ⟨extendPacket2 0x400004001800190019000e00070002, extendPacket2 0x100012000400010001000e00030009, extendPacket2 0x6602850000000000000000000000000⟩,
      ⟨extendPacket2 0x40019001800190019000e00070002, extendPacket2 0x110001000400010001000e00030009, extendPacket2 0x780000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x200e0ba5022d03ff268b05d3408b2127⟩,
      ⟨0, 2, extendPacket2 0x6600228f071b28ca0e41000c01050000⟩,
      ⟨0, 3, extendPacket2 0x54300000409400000a970545010500e9⟩,
      ⟨0, 4, extendPacket2 0x67e28ca067e084003c715250000202e⟩,
      ⟨1, 2, extendPacket2 0x128032860b8300300e5023f0000⟩,
      ⟨1, 3, extendPacket2 0x242300004094000010f600e542230144⟩,
      ⟨1, 4, extendPacket2 0xd20000404d1041108500000000⟩,
      ⟨2, 3, extendPacket2 0xe500000000⟩,
      ⟨2, 4, extendPacket2 0x128009600000000⟩,
      ⟨3, 4, extendPacket2 0x1a700000000004d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x12003100160021003100110031002a, extendPacket2 0x120009000300090005000100050001, extendPacket2 0x42425005140a441150054141500508a2⟩,
      ⟨extendPacket2 0xa001a0031000d003c0040002a0013, extendPacket2 0x160014000c0015000800100012000d, extendPacket2 0x8c419805005122102a8066008a21122⟩,
      ⟨extendPacket2 0x3700280012000a000d0012001c001d, extendPacket2 0xb000800120016000d001a00140016, extendPacket2 0x48034c804242198010a4442202a85280⟩,
      ⟨extendPacket2 0x39007d001c00700028007b001b0074, extendPacket2 0xc000b001500180004000300170002, extendPacket2 0x2850505052803306600030348034b00⟩,
      ⟨extendPacket2 0x120031000a0038002500110015002a, extendPacket2 0x120009001600080009000100190001, extendPacket2 0x664c802409000024090000⟩,
      ⟨extendPacket2 0x120031007b0021003100110036002a, extendPacket2 0x120009000a00090005000100060001, extendPacket2 0x30300000000000006060000⟩,
      ⟨extendPacket2 0x1200310016002100310011003f002a, extendPacket2 0x1200090003000900050001000b0001, extendPacket2 0x30030000⟩], [
      ⟨0, 1, extendPacket2 0x2330157542e48b400c807775cb41124⟩,
      ⟨0, 2, extendPacket2 0x813487c57190a5162590000101e08ba⟩,
      ⟨0, 3, extendPacket2 0x48031c6052301e71267b442214c81833⟩,
      ⟨0, 4, extendPacket2 0x48030840443d08f70000500244501089⟩,
      ⟨1, 2, extendPacket2 0x84018503370191045900000cc44b06⟩,
      ⟨1, 3, extendPacket2 0x1f05e4001f11a114d0406220870981⟩,
      ⟨1, 4, extendPacket2 0x1f0185022d0000000012b702a54223⟩,
      ⟨2, 3, extendPacket2 0x2b710410105000000b7000000000000⟩,
      ⟨2, 4, extendPacket2 0x2d70000035700710000000000720000⟩,
      ⟨3, 4, extendPacket2 0x104100000071000000e520870000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xe001d002900130003002a00380011, extendPacket2 0x70013000800170013001200080004, extendPacket2 0x600612212a800303003308a252801441⟩,
      ⟨extendPacket2 0x7d0003003f007d002b0003002d005e, extendPacket2 0xd0015000b000d0017001b00110003, extendPacket2 0x50050033208a05050033122152800660⟩,
      ⟨extendPacket2 0x2f007a0027007a000300270038003b, extendPacket2 0xf000c000f000e0013000700080005, extendPacket2 0x300312124803060600004803000040a1⟩,
      ⟨extendPacket2 0xe001d002d00130003003800380028, extendPacket2 0x70013001900170013000800080008, extendPacket2 0x420900000000528000005280⟩], [
      ⟨0, 1, extendPacket2 0x52310337680c00b7245c588606e45631⟩,
      ⟨0, 2, extendPacket2 0x42234803208404594011000000e9⟩,
      ⟨0, 3, extendPacket2 0x6232526242a606010000408750021089⟩,
      ⟨0, 4, extendPacket2 0x348400e02110000122154d40000⟩,
      ⟨1, 2, extendPacket2 0x22c0000009a20842042081200005442⟩,
      ⟨1, 3, extendPacket2 0x1f104140110547000000e502a54211⟩,
      ⟨1, 4, extendPacket2 0x650000015700000a5306010000⟩,
      ⟨2, 3, extendPacket2 0x22c105b043300000000000000000000⟩,
      ⟨2, 4, extendPacket2 0x7f000000000038000000000000⟩,
      ⟨3, 4, extendPacket2 0x104106010000000000e500000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 523 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523

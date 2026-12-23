import Levine.ChartWalshData.SignedPivot3_1373Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x6f00780074007c], 6, ![
    ⟨extendPacket4 0x19001900610019, extendPacket4 0x2a812a8110512a81⟩,
    ⟨extendPacket4 0x52005200520052, extendPacket4 0x2202220222022202⟩,
    ⟨extendPacket4 0x44004c00080044, extendPacket4 0x3c4843c87f803c48⟩,
    ⟨extendPacket4 0x60006000600060, extendPacket4 0x4504450445044504⟩,
    ⟨extendPacket4 0x38003000300030, extendPacket4 0x7ee0016001600160⟩,
    ⟨extendPacket4 0x70007800440078, extendPacket4 0x45503ad03c483ad0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1900190009000f, extendPacket4 0x10001000d0007, extendPacket4 0x2a802a800891004b⟩,
      ⟨extendPacket4 0xf007c003a0002, extendPacket4 0x70014000e001a, extendPacket4 0x304802a818060066⟩,
      ⟨extendPacket4 0x7c00060051000d, extendPacket4 0x14002e0011001d, extendPacket4 0x2a818181111002d⟩,
      ⟨extendPacket4 0xa0003000a000f, extendPacket4 0x1a0033001e0007, extendPacket4 0x1860303001860000⟩], [
      ⟨0, 1, extendPacket4 0x2a800000201b⟩,
      ⟨0, 2, extendPacket4 0x18d820f219dd2486⟩,
      ⟨0, 3, extendPacket4 0x88810f1061f⟩,
      ⟨0, 4, extendPacket4 0x282227000110ae3⟩,
      ⟨0, 5, extendPacket4 0x381200000000⟩,
      ⟨1, 2, extendPacket4 0x2a5922e919a5246f⟩,
      ⟨1, 3, extendPacket4 0x61f⟩,
      ⟨1, 4, extendPacket4 0x7800780282026b⟩,
      ⟨2, 3, extendPacket4 0x180100990000015c⟩,
      ⟨2, 4, extendPacket4 0x1879007813c6093d⟩,
      ⟨2, 5, extendPacket4 0x1879000004e5⟩,
      ⟨3, 4, extendPacket4 0x78000001cd0000⟩,
      ⟨3, 5, extendPacket4 0x101000000528⟩,
      ⟨4, 5, extendPacket4 0x10f1000001cd⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5000700080050, extendPacket4 0x1d000700040018, extendPacket4 0x505424255004444⟩,
      ⟨extendPacket4 0x70005000010001, extendPacket4 0x20001800090029, extendPacket4 0x550444455004444⟩,
      ⟨extendPacket4 0x9000200080050, extendPacket4 0x29001a00040018, extendPacket4 0x55060600000000⟩], [
      ⟨0, 1, extendPacket4 0x28200000000⟩,
      ⟨0, 2, extendPacket4 0x8514074554c0474⟩,
      ⟨0, 3, extendPacket4 0x528000010e04004⟩,
      ⟨0, 4, extendPacket4 0x851000000000888⟩,
      ⟨0, 5, extendPacket4 0x851000000000000⟩,
      ⟨1, 2, extendPacket4 0x42f600000000⟩,
      ⟨1, 3, extendPacket4 0x61f00000000⟩,
      ⟨1, 4, extendPacket4 0x21b00000000⟩,
      ⟨2, 3, extendPacket4 0x444412044080000⟩,
      ⟨2, 4, extendPacket4 0xc15015405410c15⟩,
      ⟨2, 5, extendPacket4 0xd01000000000000⟩,
      ⟨3, 4, extendPacket4 0x114415805414004⟩,
      ⟨3, 5, extendPacket4 0x11400000000452c⟩,
      ⟨4, 5, extendPacket4 0x1cd⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x600050003000e, extendPacket4 0x2e001d0013002e, extendPacket4 0x618050500330198⟩,
      ⟨extendPacket4 0xc0001000b000c, extendPacket4 0x34002900170034, extendPacket4 0x618050500330198⟩], [
      ⟨0, 1, extendPacket4 0x2208000010e00888⟩,
      ⟨0, 2, extendPacket4 0x2a8000e100110000⟩,
      ⟨0, 3, extendPacket4 0xa0a000000000888⟩,
      ⟨0, 4, extendPacket4 0xa0a009900000000⟩,
      ⟨0, 5, extendPacket4 0x88800e100000000⟩,
      ⟨1, 2, extendPacket4 0x264c000030030c6d⟩,
      ⟨1, 3, extendPacket4 0x528⟩,
      ⟨1, 5, extendPacket4 0x78000022610078⟩,
      ⟨2, 3, extendPacket4 0xd79040400000819⟩,
      ⟨2, 4, extendPacket4 0xccc01540069040c⟩,
      ⟨2, 5, extendPacket4 0x94500e122610000⟩,
      ⟨3, 4, extendPacket4 0x40400000550⟩,
      ⟨3, 5, extendPacket4 0x78040400000078⟩,
      ⟨4, 5, extendPacket4 0xd901cd00000091⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x3005100690019, extendPacket4 0x33003100050001, extendPacket4 0x300311112a802a80⟩,
      ⟨extendPacket4 0x440004005a0003, extendPacket4 0x4003400060033, extendPacket4 0x304818184c803003⟩,
      ⟨extendPacket4 0x5d0055003b005d, extendPacket4 0x5000500070005, extendPacket4 0x1441090904831089⟩,
      ⟨extendPacket4 0x16005100620016, extendPacket4 0x6003100120006, extendPacket4 0x140a000022220a0a⟩,
      ⟨extendPacket4 0x3005100590019, extendPacket4 0x33003100150001, extendPacket4 0x40a10000⟩], [
      ⟨0, 1, extendPacket4 0x22300003003201b⟩,
      ⟨0, 2, extendPacket4 0xc1508694fa600e9⟩,
      ⟨0, 4, extendPacket4 0x2a590811112d2a11⟩,
      ⟨0, 5, extendPacket4 0x2a21187900002a69⟩,
      ⟨1, 2, extendPacket4 0x246f00005a071a6a⟩,
      ⟨1, 4, extendPacket4 0x25b000020e30213⟩,
      ⟨1, 5, extendPacket4 0x22300002261026b⟩,
      ⟨2, 4, extendPacket4 0x180101cd52e61801⟩,
      ⟨2, 5, extendPacket4 0x1801187922611801⟩,
      ⟨4, 5, extendPacket4 0x1cd00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x3200320050003c, extendPacket4 0xa000a00180024, extendPacket4 0x606600644440618⟩,
      ⟨extendPacket4 0x2b002b00020051, extendPacket4 0xb000b001a0031, extendPacket4 0x483480366001111⟩,
      ⟨extendPacket4 0x3d003500330079, extendPacket4 0xd000d00030009, extendPacket4 0x285280522110780⟩,
      ⟨extendPacket4 0x3200320053003d, extendPacket4 0xa000a000b000d, extendPacket4 0x551089⟩], [
      ⟨0, 1, extendPacket4 0xaab289b32e80000⟩,
      ⟨0, 2, extendPacket4 0x22361330000061f⟩,
      ⟨0, 3, extendPacket4 0x43c012c01b50213⟩,
      ⟨0, 4, extendPacket4 0x11440819⟩,
      ⟨0, 5, extendPacket4 0x213⟩,
      ⟨1, 2, extendPacket4 0xc1501b555250000⟩,
      ⟨1, 3, extendPacket4 0x43c012c23ac0000⟩,
      ⟨1, 4, extendPacket4 0x22080000⟩,
      ⟨2, 3, extendPacket4 0x4034015400001548⟩,
      ⟨2, 4, extendPacket4 0x409541c114051d51⟩,
      ⟨2, 5, extendPacket4 0x945000014fd⟩,
      ⟨3, 4, extendPacket4 0x4158048c0550⟩,
      ⟨4, 5, extendPacket4 0x1cd0000015c⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x79007e00680032, extendPacket4 0x9000e000c000a, extendPacket4 0x4b00208a2a806600⟩,
      ⟨extendPacket4 0x760067006a002b, extendPacket4 0xe000f0016000b, extendPacket4 0x4b000a0a08a24c80⟩,
      ⟨extendPacket4 0x79002900630076, extendPacket4 0x90011001b000e, extendPacket4 0x2a8022220a0a⟩,
      ⟨extendPacket4 0x79007e0068006f, extendPacket4 0x9000e000c000f, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x22082802306a2802⟩,
      ⟨0, 2, extendPacket4 0x2802088803260888⟩,
      ⟨0, 3, extendPacket4 0x41202a8010e04408⟩,
      ⟨0, 4, extendPacket4 0x2a8001a40000⟩,
      ⟨1, 2, extendPacket4 0x2a2122911a832a11⟩,
      ⟨1, 3, extendPacket4 0x4120000002820000⟩,
      ⟨1, 4, extendPacket4 0x22080000⟩,
      ⟨1, 5, extendPacket4 0x22610000⟩,
      ⟨2, 3, extendPacket4 0x412000001a830000⟩,
      ⟨2, 4, extendPacket4 0x8e10000⟩,
      ⟨2, 5, extendPacket4 0x22610000⟩,
      ⟨3, 4, extendPacket4 0x690000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x24001e005b0029, extendPacket4 0xc0006000f0011, extendPacket4 0x7800618008c42a80⟩,
      ⟨extendPacket4 0x38007900580062, extendPacket4 0x100009001c0012, extendPacket4 0x7800618008c42222⟩,
      ⟨extendPacket4 0x24001e005b007b, extendPacket4 0xc0006000f0013, extendPacket4 0x8a2⟩], [
      ⟨0, 1, extendPacket4 0x220810e00282⟩,
      ⟨0, 2, extendPacket4 0x280243a208882270⟩,
      ⟨0, 3, extendPacket4 0x2802208a01a40000⟩,
      ⟨0, 4, extendPacket4 0x2802000011440078⟩,
      ⟨1, 2, extendPacket4 0x63b119a52a11⟩,
      ⟨1, 3, extendPacket4 0x1a40000⟩,
      ⟨2, 3, extendPacket4 0x5420412000000000⟩,
      ⟨2, 4, extendPacket4 0x141400001c8d0000⟩,
      ⟨3, 4, extendPacket4 0x44080000048c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1373 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373

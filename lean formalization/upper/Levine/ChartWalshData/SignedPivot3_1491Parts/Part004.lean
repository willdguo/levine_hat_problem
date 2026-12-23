import Levine.ChartWalshData.SignedPivot3_1491Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x30003001c0009], 6, ![
    ⟨extendPacket1 0x63006300190072, extendPacket1 0x1e031e032a814b02⟩,
    ⟨extendPacket1 0x640064007a0064, extendPacket1 0x5548554834825548⟩,
    ⟨extendPacket1 0x80008006c0019, extendPacket1 0x7f807f802ac82a81⟩,
    ⟨extendPacket1 0x30003000380030, extendPacket1 0x54405447ac40544⟩,
    ⟨extendPacket1 0x20002000200020, extendPacket1 0x510051005100510⟩,
    ⟨extendPacket1 0x40004000400040, extendPacket1 0x2820282028202820⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2c002c007a0006, extendPacket1 0x2600260002001b, extendPacket1 0x2a802a834800606⟩,
      ⟨extendPacket1 0x3000300210002, extendPacket1 0x31003100090029, extendPacket1 0x1221122150050606⟩,
      ⟨extendPacket1 0x4000400020006, extendPacket1 0x320032002a001b, extendPacket1 0x1818181866000000⟩,
      ⟨extendPacket1 0xb000b000d0006, extendPacket1 0x350035002d001b, extendPacket1 0x891089102850000⟩], [
      ⟨0, 1, extendPacket1 0x1394139438040653⟩,
      ⟨0, 2, extendPacket1 0x281028102410000⟩,
      ⟨0, 3, extendPacket1 0x60e84158⟩,
      ⟨0, 4, extendPacket1 0xbbc0bbc0000470b⟩,
      ⟨0, 5, extendPacket1 0xc3c0c3c008f0203⟩,
      ⟨1, 2, extendPacket1 0x19c019c12840000⟩,
      ⟨1, 3, extendPacket1 0x54104114⟩,
      ⟨1, 4, extendPacket1 0x19c019c00004544⟩,
      ⟨1, 5, extendPacket1 0xda00da02c100450⟩,
      ⟨2, 3, extendPacket1 0x10060000⟩,
      ⟨2, 4, extendPacket1 0x19c019c00000000⟩,
      ⟨2, 5, extendPacket1 0x93d093d00000000⟩,
      ⟨3, 4, extendPacket1 0x4c⟩,
      ⟨3, 5, extendPacket1 0x4004004c⟩,
      ⟨4, 5, extendPacket1 0x8a108a100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x70007000f0009, extendPacket1 0x300030007001c, extendPacket1 0x9090909140a0285⟩,
      ⟨extendPacket1 0x800080001000d, extendPacket1 0x400040019002e, extendPacket1 0x1980198014140285⟩,
      ⟨extendPacket1 0xf000f000e0009, extendPacket1 0x70007001e001c, extendPacket1 0x10891089001e0000⟩], [
      ⟨0, 1, extendPacket1 0x19b419b404120351⟩,
      ⟨0, 2, extendPacket1 0x8a108a1004c0000⟩,
      ⟨0, 3, extendPacket1 0x4c4158⟩,
      ⟨0, 4, extendPacket1 0x4124209⟩,
      ⟨0, 5, extendPacket1 0x31d⟩,
      ⟨1, 2, extendPacket1 0x19c019c10c50081⟩,
      ⟨1, 3, extendPacket1 0x14d74114⟩,
      ⟨1, 4, extendPacket1 0x149b4046⟩,
      ⟨1, 5, extendPacket1 0x152⟩,
      ⟨2, 3, extendPacket1 0x8f0000⟩,
      ⟨2, 4, extendPacket1 0x49d0081⟩,
      ⟨2, 5, extendPacket1 0x81⟩,
      ⟨3, 4, extendPacket1 0x4c⟩,
      ⟨3, 5, extendPacket1 0x4c⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x44004400630044, extendPacket1 0x12001200030012, extendPacket1 0x505050501e005050⟩,
      ⟨extendPacket1 0x630063006c0004, extendPacket1 0x1000100040032, extendPacket1 0x1e001e002a801860⟩,
      ⟨extendPacket1 0x6400640042000b, extendPacket1 0x20002000a0035, extendPacket1 0x55005500060608a2⟩,
      ⟨extendPacket1 0x5b005b004d0074, extendPacket1 0xd000d000d001a, extendPacket1 0x24422442120c4114⟩,
      ⟨extendPacket1 0x5c005c002e007b, extendPacket1 0xe000e000e001d, extendPacket1 0x2d002d00208a0186⟩,
      ⟨extendPacket1 0x43004300630044, extendPacket1 0x11001100030012, extendPacket1 0x1212121200000000⟩], [
      ⟨0, 1, extendPacket1 0xc700c702c100450⟩,
      ⟨0, 2, extendPacket1 0x2802280208ee0000⟩,
      ⟨0, 3, extendPacket1 0x8a208a220ec024f⟩,
      ⟨0, 4, extendPacket1 0x1696169600004508⟩,
      ⟨0, 5, extendPacket1 0x823⟩,
      ⟨1, 2, extendPacket1 0x21702170008f0152⟩,
      ⟨1, 3, extendPacket1 0x1d001d014144114⟩,
      ⟨1, 4, extendPacket1 0x54d054d000004046⟩,
      ⟨1, 5, extendPacket1 0x1867⟩,
      ⟨2, 3, extendPacket1 0x100602ce⟩,
      ⟨2, 5, extendPacket1 0x8a2⟩,
      ⟨3, 4, extendPacket1 0x152⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x6b006b0019006b, extendPacket1 0x5000500010005, extendPacket1 0x618061802a806180⟩,
      ⟨extendPacket1 0x380038002c007d, extendPacket1 0xc000c00240006, extendPacket1 0x2a802a8002a80780⟩,
      ⟨extendPacket1 0x2800280003005b, extendPacket1 0x1400140033000d, extendPacket1 0x5280528022222442⟩,
      ⟨extendPacket1 0x73007300160032, extendPacket1 0x19001900060021, extendPacket1 0x180618060a0a2222⟩,
      ⟨extendPacket1 0x7b007b00190024, extendPacket1 0x1d001d00010022, extendPacket1 0x186018600006060⟩], [
      ⟨0, 1, extendPacket1 0x4114411408a24f64⟩,
      ⟨0, 2, extendPacket1 0x3c163c1600004396⟩,
      ⟨0, 3, extendPacket1 0x1208120800000203⟩,
      ⟨0, 4, extendPacket1 0x1fa81fa82a800000⟩,
      ⟨0, 5, extendPacket1 0x8a26336⟩,
      ⟨1, 2, extendPacket1 0x5010501008f21f2⟩,
      ⟨1, 3, extendPacket1 0x450⟩,
      ⟨1, 4, extendPacket1 0x55005500008f0000⟩,
      ⟨1, 5, extendPacket1 0x202f0971⟩,
      ⟨2, 3, extendPacket1 0x213c213c00002222⟩,
      ⟨2, 5, extendPacket1 0x82d0000⟩,
      ⟨4, 5, extendPacket1 0x82d0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xc000c000c0019, extendPacket1 0x36003600340004, extendPacket1 0x348034805502a80⟩,
      ⟨extendPacket1 0x530053005b000f, extendPacket1 0x90009000b0007, extendPacket1 0x942094224423480⟩,
      ⟨extendPacket1 0x37003700180042, extendPacket1 0xb000b00180009, extendPacket1 0xa0a0a0a61800606⟩,
      ⟨extendPacket1 0xc000c007b0026, extendPacket1 0x360036001b000b, extendPacket1 0x40921806⟩], [
      ⟨0, 1, extendPacket1 0x8ee08ee20a00823⟩,
      ⟨0, 2, extendPacket1 0x61c061c00002a80⟩,
      ⟨0, 3, extendPacket1 0x1208120840480a20⟩,
      ⟨0, 4, extendPacket1 0x780078024b20000⟩,
      ⟨0, 5, extendPacket1 0x61c061c00000000⟩,
      ⟨1, 2, extendPacket1 0x54d054d04d134b4⟩,
      ⟨1, 3, extendPacket1 0x1159115944991414⟩,
      ⟨1, 4, extendPacket1 0x54d054d04120000⟩,
      ⟨1, 5, extendPacket1 0x54d054d049d0000⟩,
      ⟨2, 3, extendPacket1 0xc30000⟩,
      ⟨2, 4, extendPacket1 0x1d30000⟩,
      ⟨2, 5, extendPacket1 0xc30000⟩,
      ⟨3, 4, extendPacket1 0x1100000⟩,
      ⟨4, 5, extendPacket1 0x1100000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x6c006c005a0016, extendPacket1 0x6000600120003, extendPacket1 0x2a802a8021120a0a⟩,
      ⟨extendPacket1 0x3f003f0043003f, extendPacket1 0xf000f0013000f, extendPacket1 0x208a208a1111208a⟩,
      ⟨extendPacket1 0x270027002f003d, extendPacket1 0x13001300170026, extendPacket1 0xa0a0a0a300302a8⟩,
      ⟨extendPacket1 0x6c006c005a0014, extendPacket1 0x600060012002a, extendPacket1 0x2828⟩], [
      ⟨0, 1, extendPacket1 0x780078010060000⟩,
      ⟨0, 2, extendPacket1 0x2f822f8220630282⟩,
      ⟨0, 3, extendPacket1 0x108a108a104a0203⟩,
      ⟨0, 4, extendPacket1 0x1aaa1aaa01100000⟩,
      ⟨0, 5, extendPacket1 0x2a01⟩,
      ⟨1, 2, extendPacket1 0x61c061c10060000⟩,
      ⟨1, 3, extendPacket1 0x1089108900000000⟩,
      ⟨1, 4, extendPacket1 0x1089108900000000⟩,
      ⟨2, 3, extendPacket1 0x20a020a000000282⟩,
      ⟨2, 5, extendPacket1 0x20a0⟩,
      ⟨3, 5, extendPacket1 0x823⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x4b004b00370029, extendPacket1 0x150015000f000c, extendPacket1 0x48304830a0a0285⟩,
      ⟨extendPacket1 0x4c004c0036004d, extendPacket1 0x1600160016000e, extendPacket1 0x4c804c80a0a0285⟩,
      ⟨extendPacket1 0x2f002f00370029, extendPacket1 0x170017000f000c, extendPacket1 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket1 0x7cf07cf10060351⟩,
      ⟨0, 2, extendPacket1 0x19c019c004c0000⟩,
      ⟨0, 3, extendPacket1 0x1a6a4158⟩,
      ⟨0, 4, extendPacket1 0xa200000⟩,
      ⟨1, 2, extendPacket1 0x281028110c50081⟩,
      ⟨1, 3, extendPacket1 0xc34114⟩,
      ⟨1, 4, extendPacket1 0x8f0000⟩,
      ⟨2, 3, extendPacket1 0x10890000⟩,
      ⟨2, 4, extendPacket1 0x8f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1491 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1491 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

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

end Levine.ChartWalshPrice.SignedPivot3_1491

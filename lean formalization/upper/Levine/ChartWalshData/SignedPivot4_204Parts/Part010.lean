import Levine.ChartWalshData.SignedPivot4_204Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 1 0

def packet6 : Section.Packet :=
  ⟨1, masks 8 1 [0x3700f8], 7, ![
    ⟨extendPacket6 0xd100f1, extendPacket6 0x3e513e41⟩,
    ⟨extendPacket6 0x920092, extendPacket6 0xc020c02⟩,
    ⟨extendPacket6 0xc800a4, extendPacket6 0x14801208⟩,
    ⟨extendPacket6 0x3000d8, extendPacket6 0x141484⟩,
    ⟨extendPacket6 0xa400e8, extendPacket6 0x12081490⟩,
    ⟨extendPacket6 0x800048, extendPacket6 0x6a607ee0⟩,
    ⟨extendPacket6 0xc000c0, extendPacket6 0x6b006b00⟩], [
    ⟨16, [
      ⟨extendPacket6 0x1f00b9, extendPacket6 0x1f0021, extendPacket6 0x108940a1⟩,
      ⟨extendPacket6 0x99001d, extendPacket6 0x250025, extendPacket6 0x40a14209⟩,
      ⟨extendPacket6 0xb0034, extendPacket6 0x27002c, extendPacket6 0x48302828⟩,
      ⟨extendPacket6 0x3d00c0, extendPacket6 0x350040, extendPacket6 0x42094b00⟩,
      ⟨extendPacket6 0xc00018, extendPacket6 0x400048, extendPacket6 0x4b006180⟩,
      ⟨extendPacket6 0x1100b9, extendPacket6 0x410021, extendPacket6 0x11110000⟩], [
      ⟨0, 1, extendPacket6 0x35d0000⟩,
      ⟨0, 2, extendPacket6 0x9572b2b⟩,
      ⟨0, 3, extendPacket6 0x17230da0⟩,
      ⟨0, 5, extendPacket6 0x421c6e3c⟩,
      ⟨0, 6, extendPacket6 0x19bf6e3c⟩,
      ⟨1, 2, extendPacket6 0x10890000⟩,
      ⟨1, 4, extendPacket6 0x3290000⟩,
      ⟨1, 5, extendPacket6 0x4ce10000⟩,
      ⟨2, 3, extendPacket6 0x4830329⟩,
      ⟨2, 4, extendPacket6 0x13a00000⟩,
      ⟨2, 5, extendPacket6 0x45c24120⟩,
      ⟨3, 4, extendPacket6 0x3290000⟩,
      ⟨3, 5, extendPacket6 0x45a3⟩,
      ⟨3, 6, extendPacket6 0x7aa⟩,
      ⟨4, 5, extendPacket6 0x42090000⟩,
      ⟨5, 6, extendPacket6 0x42090000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1900a2, extendPacket6 0x5001a, extendPacket6 0x8910c12⟩,
      ⟨extendPacket6 0xa2001b, extendPacket6 0xa003b, extendPacket6 0xc124c80⟩,
      ⟨extendPacket6 0x29002d, extendPacket6 0xd003d, extendPacket6 0x285002d⟩,
      ⟨extendPacket6 0x36001e, extendPacket6 0x120056, extendPacket6 0x140a4092⟩,
      ⟨extendPacket6 0x940005, extendPacket6 0x18006d, extendPacket6 0x120c002d⟩], [
      ⟨0, 1, extendPacket6 0xe9c0000⟩,
      ⟨0, 2, extendPacket6 0x140a1a56⟩,
      ⟨0, 3, extendPacket6 0x1e151ae2⟩,
      ⟨0, 4, extendPacket6 0x173607cb⟩,
      ⟨0, 5, extendPacket6 0x4b9e⟩,
      ⟨0, 6, extendPacket6 0x61⟩,
      ⟨1, 2, extendPacket6 0x1d290437⟩,
      ⟨1, 3, extendPacket6 0x4830923⟩,
      ⟨1, 4, extendPacket6 0x7aa0000⟩,
      ⟨1, 6, extendPacket6 0x437⟩,
      ⟨2, 3, extendPacket6 0x4961723⟩,
      ⟨2, 4, extendPacket6 0x1723039d⟩,
      ⟨2, 5, extendPacket6 0x4141⟩,
      ⟨2, 6, extendPacket6 0xa0a⟩,
      ⟨3, 4, extendPacket6 0x33c0437⟩,
      ⟨3, 5, extendPacket6 0x45c2⟩,
      ⟨3, 6, extendPacket6 0x437⟩,
      ⟨4, 5, extendPacket6 0x61⟩,
      ⟨4, 6, extendPacket6 0xb4⟩,
      ⟨5, 6, extendPacket6 0x4268⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x270036, extendPacket6 0x530006, extendPacket6 0x4b1e00⟩,
      ⟨extendPacket6 0x3e0029, extendPacket6 0x560009, extendPacket6 0x208a0285⟩,
      ⟨extendPacket6 0xe004a, extendPacket6 0x5e000a, extendPacket6 0x1861806⟩,
      ⟨extendPacket6 0x3001f, extendPacket6 0x63000f, extendPacket6 0x21210483⟩,
      ⟨extendPacket6 0x2a0036, extendPacket6 0x6e0006, extendPacket6 0x660000⟩], [
      ⟨0, 1, extendPacket6 0x140a1723⟩,
      ⟨0, 2, extendPacket6 0x36021a37⟩,
      ⟨0, 3, extendPacket6 0x7aa1314⟩,
      ⟨0, 4, extendPacket6 0x38ff0000⟩,
      ⟨0, 5, extendPacket6 0x26ff0000⟩,
      ⟨0, 6, extendPacket6 0x3480000⟩,
      ⟨1, 2, extendPacket6 0x140a0437⟩,
      ⟨1, 3, extendPacket6 0x1d9d⟩,
      ⟨1, 4, extendPacket6 0x4830000⟩,
      ⟨1, 5, extendPacket6 0x4830000⟩,
      ⟨2, 3, extendPacket6 0x4830483⟩,
      ⟨2, 4, extendPacket6 0x140a0000⟩,
      ⟨2, 5, extendPacket6 0x610000⟩,
      ⟨2, 6, extendPacket6 0x3290000⟩,
      ⟨3, 4, extendPacket6 0x150000⟩,
      ⟨3, 5, extendPacket6 0x740000⟩,
      ⟨3, 6, extendPacket6 0x3290000⟩,
      ⟨4, 6, extendPacket6 0x9230000⟩,
      ⟨5, 6, extendPacket6 0x3480000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2f00c7, extendPacket6 0x170007, extendPacket6 0x2442004b⟩,
      ⟨extendPacket6 0x60019, extendPacket6 0x1a0011, extendPacket6 0x60602d0⟩,
      ⟨extendPacket6 0x12004c, extendPacket6 0x220014, extendPacket6 0x22220618⟩,
      ⟨extendPacket6 0x22002f, extendPacket6 0x2a0017, extendPacket6 0x660483⟩], [
      ⟨0, 1, extendPacket6 0x9420348⟩,
      ⟨0, 2, extendPacket6 0x3f400348⟩,
      ⟨0, 3, extendPacket6 0x7aa0000⟩,
      ⟨0, 4, extendPacket6 0x3676077f⟩,
      ⟨0, 5, extendPacket6 0x2fdc0000⟩,
      ⟨1, 2, extendPacket6 0x9230329⟩,
      ⟨1, 4, extendPacket6 0x483⟩,
      ⟨1, 5, extendPacket6 0xdc10000⟩,
      ⟨2, 4, extendPacket6 0x1723039d⟩,
      ⟨3, 4, extendPacket6 0x150000⟩,
      ⟨3, 5, extendPacket6 0x740000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x3b002b, extendPacket6 0x2f0023, extendPacket6 0x4c8040a1⟩,
      ⟨extendPacket6 0x240032, extendPacket6 0x300032, extendPacket6 0x28286060⟩,
      ⟨extendPacket6 0xd0031, extendPacket6 0x3d0041, extendPacket6 0x2a84141⟩,
      ⟨extendPacket6 0x8002e, extendPacket6 0x44004e, extendPacket6 0x66006180⟩], [
      ⟨0, 1, extendPacket6 0x1d480329⟩,
      ⟨0, 2, extendPacket6 0x2b4a2c54⟩,
      ⟨0, 3, extendPacket6 0xda026ea⟩,
      ⟨0, 4, extendPacket6 0x2fa82140⟩,
      ⟨0, 5, extendPacket6 0x25a22577⟩,
      ⟨0, 6, extendPacket6 0x64822577⟩,
      ⟨1, 2, extendPacket6 0x10890000⟩,
      ⟨1, 5, extendPacket6 0x41414141⟩,
      ⟨1, 6, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x483⟩,
      ⟨2, 4, extendPacket6 0x7aa0000⟩,
      ⟨2, 5, extendPacket6 0x614141⟩,
      ⟨2, 6, extendPacket6 0x923⟩,
      ⟨3, 4, extendPacket6 0x3290000⟩,
      ⟨3, 5, extendPacket6 0x412045c2⟩,
      ⟨3, 6, extendPacket6 0x7aa⟩,
      ⟨4, 5, extendPacket6 0x4120⟩,
      ⟨5, 6, extendPacket6 0x42090000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xa90006, extendPacket6 0x2d001e, extendPacket6 0x40a1001e⟩,
      ⟨extendPacket6 0x140002, extendPacket6 0x38002a, extendPacket6 0x60600066⟩,
      ⟨extendPacket6 0x210004, extendPacket6 0x490034, extendPacket6 0x41410078⟩,
      ⟨extendPacket6 0x380006, extendPacket6 0x4c001e, extendPacket6 0x61800000⟩], [
      ⟨0, 1, extendPacket6 0x1d480348⟩,
      ⟨0, 2, extendPacket6 0x2fc91742⟩,
      ⟨0, 3, extendPacket6 0x10e8⟩,
      ⟨0, 4, extendPacket6 0x214004e2⟩,
      ⟨0, 5, extendPacket6 0x2863071e⟩,
      ⟨0, 6, extendPacket6 0x25c30000⟩,
      ⟨1, 2, extendPacket6 0x1d29071e⟩,
      ⟨1, 4, extendPacket6 0x437⟩,
      ⟨1, 5, extendPacket6 0xdc10437⟩,
      ⟨2, 3, extendPacket6 0x103d⟩,
      ⟨2, 5, extendPacket6 0x4e20329⟩,
      ⟨2, 6, extendPacket6 0x7aa0000⟩,
      ⟨3, 4, extendPacket6 0xb4⟩,
      ⟨3, 5, extendPacket6 0xb4⟩,
      ⟨4, 5, extendPacket6 0x412000b4⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x350001, extendPacket6 0x710059, extendPacket6 0xc214141⟩,
      ⟨extendPacket6 0x2c0037, extendPacket6 0x74005f, extendPacket6 0x6604803⟩,
      ⟨extendPacket6 0x5001a, extendPacket6 0x790062, extendPacket6 0x2d1980⟩,
      ⟨extendPacket6 0x1c0033, extendPacket6 0x7c006b, extendPacket6 0x783003⟩,
      ⟨extendPacket6 0xd1008b, extendPacket6 0x10013, extendPacket6 0x221120c1⟩,
      ⟨extendPacket6 0x430001, extendPacket6 0x30059, extendPacket6 0x30030000⟩,
      ⟨extendPacket6 0x6a0001, extendPacket6 0xe0059, extendPacket6 0x18060000⟩], [
      ⟨0, 1, extendPacket6 0x28171375⟩,
      ⟨0, 2, extendPacket6 0x140a0d75⟩,
      ⟨0, 3, extendPacket6 0x1d5d3bc3⟩,
      ⟨0, 4, extendPacket6 0xa0a2b2b⟩,
      ⟨0, 5, extendPacket6 0xa0a6a0b⟩,
      ⟨0, 6, extendPacket6 0xa0a671f⟩,
      ⟨1, 2, extendPacket6 0x9230437⟩,
      ⟨1, 3, extendPacket6 0x4961089⟩,
      ⟨1, 4, extendPacket6 0x483⟩,
      ⟨1, 5, extendPacket6 0x4517⟩,
      ⟨1, 6, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x150000⟩,
      ⟨2, 4, extendPacket6 0x3290000⟩,
      ⟨2, 5, extendPacket6 0x4141⟩,
      ⟨3, 4, extendPacket6 0x150483⟩,
      ⟨3, 5, extendPacket6 0x150483⟩,
      ⟨3, 6, extendPacket6 0x1507aa⟩,
      ⟨4, 6, extendPacket6 0x329⟩,
      ⟨5, 6, extendPacket6 0x348⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x170007, extendPacket6 0x5b0047, extendPacket6 0x9424141⟩,
      ⟨extendPacket6 0x1a0028, extendPacket6 0x660050, extendPacket6 0x19806180⟩,
      ⟨extendPacket6 0x33008d, extendPacket6 0x6b000d, extendPacket6 0x300320c1⟩,
      ⟨extendPacket6 0x8b0007, extendPacket6 0x70047, extendPacket6 0x20c10000⟩], [
      ⟨0, 1, extendPacket6 0x329⟩,
      ⟨0, 2, extendPacket6 0x3bc32c54⟩,
      ⟨0, 3, extendPacket6 0x3bc325c3⟩,
      ⟨0, 4, extendPacket6 0x4e226ea⟩,
      ⟨0, 5, extendPacket6 0x6a0b4194⟩,
      ⟨0, 6, extendPacket6 0x67ab2577⟩,
      ⟨1, 4, extendPacket6 0x4830000⟩,
      ⟨1, 5, extendPacket6 0x4834141⟩,
      ⟨1, 6, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x483⟩,
      ⟨2, 5, extendPacket6 0x4834141⟩,
      ⟨2, 6, extendPacket6 0x7aa0923⟩,
      ⟨3, 4, extendPacket6 0x483⟩,
      ⟨3, 6, extendPacket6 0x3290483⟩,
      ⟨4, 5, extendPacket6 0x4141⟩,
      ⟨4, 6, extendPacket6 0x9230329⟩,
      ⟨5, 6, extendPacket6 0x3480000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 204 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204

import Levine.ChartWalshData.SignedPivot3_1166Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x5a0058], 6, ![
    ⟨extendPacket3 0x490049, extendPacket3 0x2810281⟩,
    ⟨extendPacket3 0x3c0072, extendPacket3 0x6884f42⟩,
    ⟨extendPacket3 0x7a003c, extendPacket3 0x30c20688⟩,
    ⟨extendPacket3 0x200020, extendPacket3 0x1440144⟩,
    ⟨extendPacket3 0x680068, extendPacket3 0x56905690⟩,
    ⟨extendPacket3 0x500050, extendPacket3 0x28602860⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1c0021, extendPacket3 0xa0011, extendPacket3 0x4c84411⟩,
      ⟨extendPacket3 0x19001a, extendPacket3 0x210012, extendPacket3 0x20c110c2⟩,
      ⟨extendPacket3 0x16001d, extendPacket3 0x260015, extendPacket3 0x140a5280⟩,
      ⟨extendPacket3 0x50001, extendPacket3 0x2b0019, extendPacket3 0x28050055⟩,
      ⟨extendPacket3 0xa0006, extendPacket3 0x2c001e, extendPacket3 0x18060606⟩], [
      ⟨0, 1, extendPacket3 0x4830000⟩,
      ⟨0, 2, extendPacket3 0x10740282⟩,
      ⟨0, 3, extendPacket3 0xfd00ff⟩,
      ⟨0, 4, extendPacket3 0x140a140a⟩,
      ⟨0, 5, extendPacket3 0x8460000⟩,
      ⟨1, 2, extendPacket3 0x344e0667⟩,
      ⟨1, 3, extendPacket3 0x47e0667⟩,
      ⟨1, 4, extendPacket3 0x1089⟩,
      ⟨1, 5, extendPacket3 0xc5e0000⟩,
      ⟨2, 3, extendPacket3 0x30560066⟩,
      ⟨2, 4, extendPacket3 0x5002⟩,
      ⟨2, 5, extendPacket3 0x8dd0000⟩,
      ⟨3, 4, extendPacket3 0x99⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1d001c, extendPacket3 0x13000c, extendPacket3 0x42090348⟩,
      ⟨extendPacket3 0x2a0019, extendPacket3 0x240021, extendPacket3 0x8a220c1⟩,
      ⟨extendPacket3 0x4001e, extendPacket3 0x320026, extendPacket3 0x5028208a⟩,
      ⟨extendPacket3 0xb0002, extendPacket3 0x35002a, extendPacket3 0x4830606⟩,
      ⟨extendPacket3 0x180005, extendPacket3 0x38002d, extendPacket3 0x1e000505⟩], [
      ⟨0, 1, extendPacket3 0x2190160⟩,
      ⟨0, 2, extendPacket3 0x9b0483⟩,
      ⟨0, 3, extendPacket3 0x28200ff⟩,
      ⟨0, 4, extendPacket3 0x44080000⟩,
      ⟨0, 5, extendPacket3 0x21922c4⟩,
      ⟨1, 2, extendPacket3 0x167506fe⟩,
      ⟨1, 3, extendPacket3 0x4830066⟩,
      ⟨1, 5, extendPacket3 0xfd2140⟩,
      ⟨2, 3, extendPacket3 0x303000ff⟩,
      ⟨2, 4, extendPacket3 0x2820000⟩,
      ⟨2, 5, extendPacket3 0x82020df⟩,
      ⟨3, 5, extendPacket3 0x28020000⟩,
      ⟨4, 5, extendPacket3 0x48ab0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x210007, extendPacket3 0x110007, extendPacket3 0x44114803⟩,
      ⟨extendPacket3 0x12001b, extendPacket3 0x14000b, extendPacket3 0x24424803⟩,
      ⟨extendPacket3 0x10007, extendPacket3 0x190007, extendPacket3 0x550000⟩,
      ⟨extendPacket3 0xe0007, extendPacket3 0x1e0007, extendPacket3 0x60060000⟩], [
      ⟨0, 1, extendPacket3 0x698⟩,
      ⟨0, 2, extendPacket3 0x601⟩,
      ⟨0, 3, extendPacket3 0xfd021b⟩,
      ⟨0, 4, extendPacket3 0x44080000⟩,
      ⟨1, 2, extendPacket3 0x36574ab2⟩,
      ⟨1, 3, extendPacket3 0x664a2b⟩,
      ⟨1, 4, extendPacket3 0x50020000⟩,
      ⟨2, 3, extendPacket3 0x20df0000⟩,
      ⟨2, 4, extendPacket3 0x42090000⟩,
      ⟨3, 4, extendPacket3 0x40100000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf0003, extendPacket3 0x70033, extendPacket3 0x30033300⟩,
      ⟨extendPacket3 0x130018, extendPacket3 0xd0038, extendPacket3 0x30033300⟩], [
      ⟨0, 1, extendPacket3 0x48307f8⟩,
      ⟨0, 2, extendPacket3 0x12900000⟩,
      ⟨0, 3, extendPacket3 0x9b0282⟩,
      ⟨0, 4, extendPacket3 0x140a140a⟩,
      ⟨0, 5, extendPacket3 0x2046⟩,
      ⟨1, 2, extendPacket3 0x32b20000⟩,
      ⟨1, 3, extendPacket3 0x160⟩,
      ⟨1, 4, extendPacket3 0x1089⟩,
      ⟨1, 5, extendPacket3 0x2140⟩,
      ⟨2, 3, extendPacket3 0x30ab0000⟩,
      ⟨3, 4, extendPacket3 0x1089⟩,
      ⟨3, 5, extendPacket3 0x2140⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7a0070, extendPacket3 0x40028, extendPacket3 0x10c20924⟩,
      ⟨extendPacket3 0x330004, extendPacket3 0x50034, extendPacket3 0x30035028⟩,
      ⟨extendPacket3 0x46001f, extendPacket3 0x6003f, extendPacket3 0x24421089⟩,
      ⟨extendPacket3 0x550072, extendPacket3 0xb0002, extendPacket3 0x5054b00⟩,
      ⟨extendPacket3 0x5a0069, extendPacket3 0xc0009, extendPacket3 0x1860285⟩], [
      ⟨0, 1, extendPacket3 0x483027d⟩,
      ⟨0, 2, extendPacket3 0x30ab0099⟩,
      ⟨0, 3, extendPacket3 0x19f0066⟩,
      ⟨0, 4, extendPacket3 0x1089⟩,
      ⟨0, 5, extendPacket3 0x99⟩,
      ⟨1, 2, extendPacket3 0x24c740ed⟩,
      ⟨1, 3, extendPacket3 0x5870b59⟩,
      ⟨1, 4, extendPacket3 0x5064⟩,
      ⟨1, 5, extendPacket3 0x4950⟩,
      ⟨2, 3, extendPacket3 0x19f0099⟩,
      ⟨2, 5, extendPacket3 0x66⟩,
      ⟨3, 4, extendPacket3 0x1089⟩,
      ⟨3, 5, extendPacket3 0x66⟩,
      ⟨4, 5, extendPacket3 0x66⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1166 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1166 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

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

end Levine.ChartWalshPrice.SignedPivot3_1166

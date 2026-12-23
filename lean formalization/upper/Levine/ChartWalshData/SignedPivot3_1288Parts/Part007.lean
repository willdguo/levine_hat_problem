import Levine.ChartWalshData.SignedPivot3_1288Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x45006d], 6, ![
    ⟨extendPacket3 0x22002a, extendPacket3 0x674218c2⟩,
    ⟨extendPacket3 0x710019, extendPacket3 0x7c012a81⟩,
    ⟨extendPacket3 0x80054, extendPacket3 0x7f805008⟩,
    ⟨extendPacket3 0x200028, extendPacket3 0x1247ea4⟩,
    ⟨extendPacket3 0x300038, extendPacket3 0x1707ef0⟩,
    ⟨extendPacket3 0x540060, extendPacket3 0x50082900⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2a0065, extendPacket3 0x5000e, extendPacket3 0x10c2002d⟩,
      ⟨extendPacket3 0xa0007, extendPacket3 0xd0027, extendPacket3 0x18060348⟩,
      ⟨extendPacket3 0x250005, extendPacket3 0x22002e, extendPacket3 0x24090505⟩,
      ⟨extendPacket3 0xf000c, extendPacket3 0x270034, extendPacket3 0x4c80660⟩,
      ⟨extendPacket3 0x50065, extendPacket3 0x2a000e, extendPacket3 0x28050000⟩], [
      ⟨0, 1, extendPacket3 0x485802d0⟩,
      ⟨0, 2, extendPacket3 0x5151089⟩,
      ⟨0, 3, extendPacket3 0x23971909⟩,
      ⟨0, 4, extendPacket3 0xc5⟩,
      ⟨0, 5, extendPacket3 0x45cc1909⟩,
      ⟨1, 2, extendPacket3 0x199e0000⟩,
      ⟨1, 3, extendPacket3 0x111f0420⟩,
      ⟨1, 4, extendPacket3 0x282⟩,
      ⟨1, 5, extendPacket3 0x5c000097⟩,
      ⟨2, 3, extendPacket3 0x3141089⟩,
      ⟨2, 5, extendPacket3 0x1089101e⟩,
      ⟨3, 4, extendPacket3 0x420⟩,
      ⟨3, 5, extendPacket3 0x19609b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x80002, extendPacket3 0x40009, extendPacket3 0x4c800066⟩,
      ⟨extendPacket3 0x2000b, extendPacket3 0x90013, extendPacket3 0x6060033⟩,
      ⟨extendPacket3 0x590009, extendPacket3 0xe001a, extendPacket3 0x2850055⟩,
      ⟨extendPacket3 0x70002, extendPacket3 0x230009, extendPacket3 0x48030000⟩], [
      ⟨0, 1, extendPacket3 0x5b9710db⟩,
      ⟨0, 2, extendPacket3 0x471c0000⟩,
      ⟨0, 3, extendPacket3 0x1960097⟩,
      ⟨0, 4, extendPacket3 0x52⟩,
      ⟨0, 5, extendPacket3 0x50020000⟩,
      ⟨1, 2, extendPacket3 0x8810000⟩,
      ⟨1, 3, extendPacket3 0x51510bd⟩,
      ⟨1, 5, extendPacket3 0x8810000⟩,
      ⟨2, 3, extendPacket3 0x1960000⟩,
      ⟨3, 4, extendPacket3 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xd0019, extendPacket3 0x2e0002, extendPacket3 0x52802a80⟩,
      ⟨extendPacket3 0x22004d, extendPacket3 0x10006, extendPacket3 0x24425280⟩,
      ⟨extendPacket3 0x71007c, extendPacket3 0x2000c, extendPacket3 0x78002828⟩,
      ⟨extendPacket3 0x530056, extendPacket3 0x3000d, extendPacket3 0xa410660⟩,
      ⟨extendPacket3 0x5b0021, extendPacket3 0x70012, extendPacket3 0x4835050⟩,
      ⟨extendPacket3 0xd006c, extendPacket3 0x2e0014, extendPacket3 0x618⟩], [
      ⟨0, 1, extendPacket3 0x6dce19cc⟩,
      ⟨0, 2, extendPacket3 0x468a0945⟩,
      ⟨0, 3, extendPacket3 0x44081ff9⟩,
      ⟨0, 4, extendPacket3 0x104c⟩,
      ⟨0, 5, extendPacket3 0x3140000⟩,
      ⟨1, 2, extendPacket3 0x111f2300⟩,
      ⟨1, 3, extendPacket3 0x140a332a⟩,
      ⟨1, 4, extendPacket3 0x2b6⟩,
      ⟨1, 5, extendPacket3 0x50020000⟩,
      ⟨2, 3, extendPacket3 0x2821089⟩,
      ⟨2, 4, extendPacket3 0x401c⟩,
      ⟨2, 5, extendPacket3 0x1960000⟩,
      ⟨3, 4, extendPacket3 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x51007e, extendPacket3 0xa0005, extendPacket3 0x9244848⟩,
      ⟨extendPacket3 0x730067, extendPacket3 0xb0007, extendPacket3 0x1806004b⟩,
      ⟨extendPacket3 0x1a0028, extendPacket3 0x150008, extendPacket3 0x11224c80⟩,
      ⟨extendPacket3 0x51001b, extendPacket3 0xa000b, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0xc02104c⟩,
      ⟨0, 2, extendPacket3 0x5475982⟩,
      ⟨0, 3, extendPacket3 0x4b71d8a⟩,
      ⟨0, 4, extendPacket3 0x4830000⟩,
      ⟨1, 2, extendPacket3 0x140a1089⟩,
      ⟨1, 3, extendPacket3 0x15a80483⟩,
      ⟨1, 4, extendPacket3 0x140a0000⟩,
      ⟨2, 3, extendPacket3 0x5002⟩,
      ⟨2, 4, extendPacket3 0x660000⟩,
      ⟨3, 4, extendPacket3 0x1a20000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x630012, extendPacket3 0x130011, extendPacket3 0x332222⟩,
      ⟨extendPacket3 0x6b0046, extendPacket3 0x170015, extendPacket3 0x331212⟩,
      ⟨extendPacket3 0x63005f, extendPacket3 0x130017, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x630023, extendPacket3 0x13001b, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0xd940000⟩,
      ⟨0, 2, extendPacket3 0xc025095⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x5150215⟩,
      ⟨1, 3, extendPacket3 0x310b⟩,
      ⟨1, 4, extendPacket3 0x34⟩,
      ⟨2, 3, extendPacket3 0xa3⟩,
      ⟨2, 4, extendPacket3 0x340000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7b000e, extendPacket3 0xf003d, extendPacket3 0x60066006⟩,
      ⟨extendPacket3 0x320033, extendPacket3 0x190003, extendPacket3 0x60063003⟩,
      ⟨extendPacket3 0x7b0031, extendPacket3 0xf000a, extendPacket3 0x5005⟩], [
      ⟨0, 1, extendPacket3 0x619e388b⟩,
      ⟨0, 2, extendPacket3 0x605a5002⟩,
      ⟨0, 3, extendPacket3 0x1f010ef⟩,
      ⟨0, 4, extendPacket3 0x61aa102a⟩,
      ⟨0, 5, extendPacket3 0x388b⟩,
      ⟨1, 2, extendPacket3 0x7180⟩,
      ⟨1, 3, extendPacket3 0x1962115⟩,
      ⟨1, 4, extendPacket3 0x2182⟩,
      ⟨1, 5, extendPacket3 0x2802⟩,
      ⟨2, 3, extendPacket3 0x340097⟩,
      ⟨2, 4, extendPacket3 0x665002⟩,
      ⟨2, 5, extendPacket3 0x5002⟩,
      ⟨3, 4, extendPacket3 0x1c400c5⟩,
      ⟨3, 5, extendPacket3 0x97⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1288 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1288 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1288 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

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

end Levine.ChartWalshPrice.SignedPivot3_1288

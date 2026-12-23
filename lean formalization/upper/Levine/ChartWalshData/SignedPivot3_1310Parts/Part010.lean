import Levine.ChartWalshData.SignedPivot3_1310Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 1 0

def packet6 : Section.Packet :=
  ⟨1, masks 7 1 [0x19001b], 6, ![
    ⟨extendPacket6 0x220011, extendPacket6 0x67425501⟩,
    ⟨extendPacket6 0x3c003c, extendPacket6 0x6880688⟩,
    ⟨extendPacket6 0x11002a, extendPacket6 0x550118c2⟩,
    ⟨extendPacket6 0x400040, extendPacket6 0x50045004⟩,
    ⟨extendPacket6 0x580058, extendPacket6 0x2fd02fd0⟩,
    ⟨extendPacket6 0x600060, extendPacket6 0x51205120⟩], [
    ⟨16, [
      ⟨extendPacket6 0x110007, extendPacket6 0x40007, extendPacket6 0x5500004b⟩,
      ⟨extendPacket6 0xf0009, extendPacket6 0x70019, extendPacket6 0x10890055⟩,
      ⟨extendPacket6 0x51000e, extendPacket6 0xc001e, extendPacket6 0x505001e⟩,
      ⟨extendPacket6 0x7a0007, extendPacket6 0x110007, extendPacket6 0x40920000⟩,
      ⟨extendPacket6 0x60007, extendPacket6 0x1b0007, extendPacket6 0x1e0000⟩], [
      ⟨0, 1, extendPacket6 0x4830419⟩,
      ⟨0, 2, extendPacket6 0x17451027⟩,
      ⟨0, 3, extendPacket6 0x47471027⟩,
      ⟨0, 4, extendPacket6 0x418c0419⟩,
      ⟨1, 2, extendPacket6 0x6991075⟩,
      ⟨1, 3, extendPacket6 0x123f10bd⟩,
      ⟨1, 4, extendPacket6 0x980419⟩,
      ⟨2, 3, extendPacket6 0x402710ef⟩,
      ⟨2, 4, extendPacket6 0x11440052⟩,
      ⟨3, 4, extendPacket6 0x10770000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x90011, extendPacket6 0x1c0001, extendPacket6 0x2855500⟩,
      ⟨extendPacket6 0x4d0051, extendPacket6 0x260009, extendPacket6 0x2a80505⟩,
      ⟨extendPacket6 0xd000d, extendPacket6 0x2e002b, extendPacket6 0x2d5005⟩], [
      ⟨0, 1, extendPacket6 0x4025⟩,
      ⟨0, 2, extendPacket6 0x41144114⟩,
      ⟨0, 3, extendPacket6 0x52185002⟩,
      ⟨0, 5, extendPacket6 0x150d541b⟩,
      ⟨1, 2, extendPacket6 0x10250000⟩,
      ⟨1, 3, extendPacket6 0x10bd14a4⟩,
      ⟨1, 4, extendPacket6 0x2820000⟩,
      ⟨1, 5, extendPacket6 0x2820483⟩,
      ⟨2, 3, extendPacket6 0x50025098⟩,
      ⟨2, 4, extendPacket6 0x10250000⟩,
      ⟨2, 5, extendPacket6 0x150d118c⟩,
      ⟨3, 4, extendPacket6 0x10250000⟩,
      ⟨3, 5, extendPacket6 0x10251116⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2000a, extendPacket6 0x29002c, extendPacket6 0x60601860⟩,
      ⟨extendPacket6 0x40004, extendPacket6 0x320032, extendPacket6 0x60601860⟩], [
      ⟨0, 1, extendPacket6 0x64e41116⟩,
      ⟨0, 2, extendPacket6 0x16245050⟩,
      ⟨0, 3, extendPacket6 0x71710528⟩,
      ⟨0, 4, extendPacket6 0x61cc1144⟩,
      ⟨0, 5, extendPacket6 0x1611116⟩,
      ⟨1, 2, extendPacket6 0x7320840⟩,
      ⟨1, 3, extendPacket6 0x483⟩,
      ⟨1, 5, extendPacket6 0x1330131⟩,
      ⟨2, 3, extendPacket6 0x58d8⟩,
      ⟨2, 4, extendPacket6 0x840⟩,
      ⟨2, 5, extendPacket6 0x1075⟩,
      ⟨3, 5, extendPacket6 0x1330131⟩,
      ⟨4, 5, extendPacket6 0x1610163⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xb003b, extendPacket6 0x350005, extendPacket6 0x4834803⟩,
      ⟨extendPacket6 0x220016, extendPacket6 0x10006, extendPacket6 0x66000a0a⟩,
      ⟨extendPacket6 0x1e007c, extendPacket6 0x3000a, extendPacket6 0x208a408c⟩,
      ⟨extendPacket6 0x2d006d, extendPacket6 0x6000b, extendPacket6 0x42090285⟩], [
      ⟨0, 1, extendPacket6 0x619e42a7⟩,
      ⟨0, 2, extendPacket6 0x47474837⟩,
      ⟨0, 3, extendPacket6 0x4025⟩,
      ⟨0, 4, extendPacket6 0x7aa0000⟩,
      ⟨0, 5, extendPacket6 0x21a0000⟩,
      ⟨1, 2, extendPacket6 0x1ab0a0a⟩,
      ⟨1, 3, extendPacket6 0x218⟩,
      ⟨1, 4, extendPacket6 0x2820000⟩,
      ⟨1, 5, extendPacket6 0x2820000⟩,
      ⟨2, 4, extendPacket6 0x1610000⟩,
      ⟨2, 5, extendPacket6 0x41b0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x62004d, extendPacket6 0x90023, extendPacket6 0x224402a8⟩,
      ⟨extendPacket6 0x730003, extendPacket6 0xd0035, extendPacket6 0x22441221⟩,
      ⟨extendPacket6 0x62002d, extendPacket6 0x90003, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0x1595⟩,
      ⟨0, 2, extendPacket6 0x72581595⟩,
      ⟨0, 3, extendPacket6 0x51310000⟩,
      ⟨0, 4, extendPacket6 0x150f⟩,
      ⟨0, 5, extendPacket6 0x150f⟩,
      ⟨1, 2, extendPacket6 0x601⟩,
      ⟨1, 4, extendPacket6 0x601⟩,
      ⟨1, 5, extendPacket6 0x528⟩,
      ⟨2, 3, extendPacket6 0x41140000⟩,
      ⟨2, 5, extendPacket6 0x1f9⟩,
      ⟨4, 5, extendPacket6 0x163⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 1310 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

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

end Levine.ChartWalshPrice.SignedPivot3_1310

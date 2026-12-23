import Levine.ChartWalshData.SignedPivot3_1281Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x510021], 6, ![
    ⟨extendPacket2 0x220052, extendPacket2 0x67424032⟩,
    ⟨extendPacket2 0x740004, extendPacket2 0x5f087878⟩,
    ⟨extendPacket2 0x80048, extendPacket2 0x7f805980⟩,
    ⟨extendPacket2 0x110010, extendPacket2 0x55010054⟩,
    ⟨extendPacket2 0x200021, extendPacket2 0x1245471⟩,
    ⟨extendPacket2 0x700040, extendPacket2 0x27702600⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a0004, extendPacket2 0x50002, extendPacket2 0x10c21860⟩,
      ⟨extendPacket2 0x110048, extendPacket2 0x80004, extendPacket2 0x55001980⟩,
      ⟨extendPacket2 0xc0042, extendPacket2 0x260009, extendPacket2 0x4c80066⟩,
      ⟨extendPacket2 0x72000a, extendPacket2 0x31000d, extendPacket2 0x41140186⟩,
      ⟨extendPacket2 0xe0004, extendPacket2 0x370002, extendPacket2 0x1e0000⟩], [
      ⟨0, 1, extendPacket2 0x3c5a0034⟩,
      ⟨0, 2, extendPacket2 0xd8c019f⟩,
      ⟨0, 3, extendPacket2 0x44100079⟩,
      ⟨0, 4, extendPacket2 0x408b0000⟩,
      ⟨0, 5, extendPacket2 0x44420000⟩,
      ⟨1, 2, extendPacket2 0x31841801⟩,
      ⟨1, 3, extendPacket2 0x11160052⟩,
      ⟨1, 4, extendPacket2 0x2ae0000⟩,
      ⟨1, 5, extendPacket2 0x340000⟩,
      ⟨2, 3, extendPacket2 0x19f⟩,
      ⟨2, 4, extendPacket2 0x3050000⟩,
      ⟨2, 5, extendPacket2 0x19f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8000e, extendPacket2 0x4000f, extendPacket2 0x1e000198⟩,
      ⟨extendPacket2 0x2000c, extendPacket2 0x110026, extendPacket2 0x6600198⟩,
      ⟨extendPacket2 0x4000e, extendPacket2 0x22000f, extendPacket2 0x18600000⟩], [
      ⟨0, 1, extendPacket2 0x4d⟩,
      ⟨0, 2, extendPacket2 0x6010180⟩,
      ⟨0, 3, extendPacket2 0x79⟩,
      ⟨0, 4, extendPacket2 0x7f80000⟩,
      ⟨0, 5, extendPacket2 0x1cd0000⟩,
      ⟨1, 2, extendPacket2 0x18010000⟩,
      ⟨1, 3, extendPacket2 0x2b⟩,
      ⟨1, 5, extendPacket2 0x1867001f⟩,
      ⟨2, 3, extendPacket2 0x180⟩,
      ⟨2, 5, extendPacket2 0x180⟩,
      ⟨4, 5, extendPacket2 0x1ab0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa0008, extendPacket2 0x150024, extendPacket2 0x18066600⟩,
      ⟨extendPacket2 0x60002, extendPacket2 0x330029, extendPacket2 0x18066600⟩], [
      ⟨0, 1, extendPacket2 0x9172a80⟩,
      ⟨0, 2, extendPacket2 0x917481c⟩,
      ⟨0, 3, extendPacket2 0x40a0⟩,
      ⟨0, 4, extendPacket2 0x1f90000⟩,
      ⟨0, 5, extendPacket2 0x1ab0601⟩,
      ⟨1, 2, extendPacket2 0x18012217⟩,
      ⟨1, 3, extendPacket2 0x2223⟩,
      ⟨1, 4, extendPacket2 0x3050000⟩,
      ⟨1, 5, extendPacket2 0x18010000⟩,
      ⟨2, 4, extendPacket2 0x3050000⟩,
      ⟨2, 5, extendPacket2 0x601⟩,
      ⟨3, 5, extendPacket2 0x601⟩,
      ⟨4, 5, extendPacket2 0x1cd0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x220073, extendPacket2 0x10011, extendPacket2 0x42421441⟩,
      ⟨extendPacket2 0x740025, extendPacket2 0x20012, extendPacket2 0x4b002409⟩,
      ⟨extendPacket2 0x5e001e, extendPacket2 0x70007, extendPacket2 0x348410a⟩,
      ⟨extendPacket2 0x3b0014, extendPacket2 0xd000a, extendPacket2 0x48037800⟩,
      ⟨extendPacket2 0x540046, extendPacket2 0x12000b, extendPacket2 0x120c1806⟩,
      ⟨extendPacket2 0x310058, extendPacket2 0x18000c, extendPacket2 0x50051144⟩], [
      ⟨0, 1, extendPacket2 0x6a590888⟩,
      ⟨0, 2, extendPacket2 0x4243410b⟩,
      ⟨0, 3, extendPacket2 0x19f40c6⟩,
      ⟨0, 4, extendPacket2 0x42110601⟩,
      ⟨1, 2, extendPacket2 0x281a115b⟩,
      ⟨1, 3, extendPacket2 0x1b043a44⟩,
      ⟨1, 4, extendPacket2 0x19f34cd⟩,
      ⟨2, 3, extendPacket2 0x3050917⟩,
      ⟨3, 4, extendPacket2 0x19f0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x190077, extendPacket2 0xc0013, extendPacket2 0x2a800033⟩,
      ⟨extendPacket2 0x4f0069, extendPacket2 0xf0014, extendPacket2 0x108904b0⟩,
      ⟨extendPacket2 0x76006d, extendPacket2 0x130016, extendPacket2 0x18063480⟩,
      ⟨extendPacket2 0x5c003f, extendPacket2 0x160017, extendPacket2 0x210c3003⟩,
      ⟨extendPacket2 0x130077, extendPacket2 0x190013, extendPacket2 0x3030000⟩], [
      ⟨0, 1, extendPacket2 0x19f32b5⟩,
      ⟨0, 2, extendPacket2 0xb8d002b⟩,
      ⟨0, 3, extendPacket2 0x20920000⟩,
      ⟨0, 4, extendPacket2 0x270c0000⟩,
      ⟨1, 2, extendPacket2 0x38931096⟩,
      ⟨1, 3, extendPacket2 0x1a9b0000⟩,
      ⟨1, 4, extendPacket2 0x1a9b1e00⟩,
      ⟨2, 3, extendPacket2 0x3050000⟩,
      ⟨2, 4, extendPacket2 0x3051801⟩,
      ⟨3, 4, extendPacket2 0x49b0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x560006, extendPacket2 0x3002b, extendPacket2 0x30481818⟩,
      ⟨extendPacket2 0x33001a, extendPacket2 0x90005, extendPacket2 0x30031980⟩,
      ⟨extendPacket2 0x47004c, extendPacket2 0xb0006, extendPacket2 0x4b0198⟩], [
      ⟨0, 1, extendPacket2 0x2092004d⟩,
      ⟨0, 2, extendPacket2 0x180⟩,
      ⟨0, 3, extendPacket2 0x20c00079⟩,
      ⟨1, 2, extendPacket2 0x199e⟩,
      ⟨1, 3, extendPacket2 0x1089182a⟩,
      ⟨1, 5, extendPacket2 0x181e⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x280021, extendPacket2 0x140010, extendPacket2 0x78004411⟩,
      ⟨extendPacket2 0x390031, extendPacket2 0x1c0018, extendPacket2 0x28055005⟩,
      ⟨extendPacket2 0x4d0063, extendPacket2 0x1e0019, extendPacket2 0x50051414⟩], [
      ⟨0, 1, extendPacket2 0x505010c4⟩,
      ⟨0, 3, extendPacket2 0x70904094⟩,
      ⟨0, 4, extendPacket2 0x64c⟩,
      ⟨1, 3, extendPacket2 0x18010000⟩,
      ⟨1, 4, extendPacket2 0x340000⟩,
      ⟨1, 5, extendPacket2 0x660000⟩,
      ⟨3, 4, extendPacket2 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1281 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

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

end Levine.ChartWalshPrice.SignedPivot3_1281

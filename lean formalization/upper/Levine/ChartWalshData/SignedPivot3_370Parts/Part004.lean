import Levine.ChartWalshData.SignedPivot3_370Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x11001100360037], 6, ![
    ⟨extendPacket1 0x22002200250011, extendPacket1 0x660266022d495541⟩,
    ⟨extendPacket1 0x44004400220022, extendPacket1 0x7d587d5866026602⟩,
    ⟨extendPacket1 0x8000800080008, extendPacket1 0x7f807f807f807f80⟩,
    ⟨extendPacket1 0x11001100540054, extendPacket1 0x554155417d4c7d4c⟩,
    ⟨extendPacket1 0x60006000700070, extendPacket1 0x544054405500550⟩,
    ⟨extendPacket1 0x40004000400040, extendPacket1 0x520052005200520⟩], [
    ⟨16, [
      ⟨extendPacket1 0x220022002a0011, extendPacket1 0x1000100060001, extendPacket1 0x6600660019804141⟩,
      ⟨extendPacket1 0x8000800700022, extendPacket1 0x4000400100002, extendPacket1 0x3480348005506600⟩,
      ⟨extendPacket1 0x4c004c00090045, extendPacket1 0x60006001d0009, extendPacket1 0x2d002d008912805⟩,
      ⟨extendPacket1 0x110011001c0070, extendPacket1 0x80008002c0010, extendPacket1 0x4141414104c80550⟩,
      ⟨extendPacket1 0x40004001d0006, extendPacket1 0x2200220035001a, extendPacket1 0x1818181810890a14⟩,
      ⟨extendPacket1 0x150015002a0011, extendPacket1 0x2a002a00060001, extendPacket1 0x909090900000000⟩], [
      ⟨0, 1, extendPacket1 0x1e001e00eb061b4⟩,
      ⟨0, 2, extendPacket1 0x2208220806600964⟩,
      ⟨0, 3, extendPacket1 0x604c604c1cbb0055⟩,
      ⟨0, 4, extendPacket1 0xc320000⟩,
      ⟨0, 5, extendPacket1 0x2588258800550000⟩,
      ⟨1, 2, extendPacket1 0x16f116f110840931⟩,
      ⟨1, 3, extendPacket1 0x284f284f00002204⟩,
      ⟨1, 4, extendPacket1 0x635⟩,
      ⟨1, 5, extendPacket1 0x3554355407800000⟩,
      ⟨2, 4, extendPacket1 0x11310964⟩,
      ⟨2, 5, extendPacket1 0x12060000⟩,
      ⟨3, 4, extendPacket1 0x580055⟩,
      ⟨3, 5, extendPacket1 0x4d004d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a002a00710019, extendPacket1 0x5000500090005, extendPacket1 0x19801980500520c1⟩,
      ⟨extendPacket1 0x19001900010017, extendPacket1 0xc000c0019001b, extendPacket1 0xa410a411144004b⟩,
      ⟨extendPacket1 0xc000c0014000e, extendPacket1 0x2600260028001e, extendPacket1 0x34803484848208a⟩,
      ⟨extendPacket1 0x1d001d00150019, extendPacket1 0x2e002e00310005, extendPacket1 0x1089108909090000⟩], [
      ⟨0, 1, extendPacket1 0x1f811f81458420d3⟩,
      ⟨0, 2, extendPacket1 0x1ad01ad116404b7⟩,
      ⟨0, 3, extendPacket1 0x2208220819b9055b⟩,
      ⟨0, 4, extendPacket1 0x9654167⟩,
      ⟨0, 5, extendPacket1 0x2588258805570000⟩,
      ⟨1, 2, extendPacket1 0x1e001e0000004b7⟩,
      ⟨1, 3, extendPacket1 0x396b396b00002431⟩,
      ⟨1, 4, extendPacket1 0x6001⟩,
      ⟨1, 5, extendPacket1 0x3501350145840000⟩,
      ⟨2, 3, extendPacket1 0x1e001e0000001b9⟩,
      ⟨2, 4, extendPacket1 0x116401e0⟩,
      ⟨2, 5, extendPacket1 0x282028200000000⟩,
      ⟨3, 4, extendPacket1 0xd0000⟩,
      ⟨3, 5, extendPacket1 0x4d004d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6000600080008, extendPacket1 0x13001300040004, extendPacket1 0x1e001e07804c80⟩,
      ⟨extendPacket1 0xe000e0013001f, extendPacket1 0x170017002b001f, extendPacket1 0x1e001e030304c8⟩,
      ⟨extendPacket1 0x60006001b0014, extendPacket1 0x130013002f0028, extendPacket1 0x4834848⟩], [
      ⟨0, 1, extendPacket1 0x780078001b80780⟩,
      ⟨0, 2, extendPacket1 0x5020502028f4ad4⟩,
      ⟨0, 3, extendPacket1 0x4cb8⟩,
      ⟨0, 4, extendPacket1 0x4e2⟩,
      ⟨0, 5, extendPacket1 0x5020000⟩,
      ⟨1, 2, extendPacket1 0x6780678028201b5⟩,
      ⟨1, 3, extendPacket1 0x6380059⟩,
      ⟨1, 5, extendPacket1 0x4205⟩,
      ⟨2, 3, extendPacket1 0x1b80888⟩,
      ⟨2, 4, extendPacket1 0x4d004d00000884⟩,
      ⟨2, 5, extendPacket1 0x2820a06⟩,
      ⟨3, 4, extendPacket1 0x888⟩,
      ⟨3, 5, extendPacket1 0x59⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1700170007000d, extendPacket1 0x1b001b0003002d, extendPacket1 0x4b004b004b1221⟩,
      ⟨extendPacket1 0x1f001f000f0012, extendPacket1 0x1f001f00070032, extendPacket1 0x4b004b004b2222⟩,
      ⟨extendPacket1 0x17001700070003, extendPacket1 0x1b001b00030033, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x780078007803783⟩,
      ⟨0, 2, extendPacket1 0x5020502066d1d03⟩,
      ⟨0, 3, extendPacket1 0x1d03⟩,
      ⟨0, 4, extendPacket1 0x1587⟩,
      ⟨0, 5, extendPacket1 0x4132⟩,
      ⟨1, 2, extendPacket1 0x62d062d05020635⟩,
      ⟨1, 3, extendPacket1 0x660⟩,
      ⟨1, 4, extendPacket1 0x660⟩,
      ⟨1, 5, extendPacket1 0x43b0⟩,
      ⟨2, 3, extendPacket1 0x4d004d00000000⟩,
      ⟨2, 5, extendPacket1 0x337⟩,
      ⟨3, 5, extendPacket1 0x1e0⟩,
      ⟨4, 5, extendPacket1 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2000200060005, extendPacket1 0x310031001a0029, extendPacket1 0x660066001e0528⟩,
      ⟨extendPacket1 0xa000a000e001c, extendPacket1 0x350035001e002c, extendPacket1 0x660066001e0528⟩], [
      ⟨0, 1, extendPacket1 0x7800000⟩,
      ⟨0, 2, extendPacket1 0x502050206600c66⟩,
      ⟨0, 3, extendPacket1 0x888⟩,
      ⟨0, 5, extendPacket1 0x780078000004132⟩,
      ⟨1, 2, extendPacket1 0x502050205020000⟩,
      ⟨1, 5, extendPacket1 0x502050200004205⟩,
      ⟨2, 3, extendPacket1 0xd0059⟩,
      ⟨2, 4, extendPacket1 0x4d004d00550000⟩,
      ⟨2, 5, extendPacket1 0x32f032f00000337⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 370 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 370 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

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

end Levine.ChartWalshPrice.SignedPivot3_370

import Levine.ChartWalshData.SignedPivot4_737Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 737 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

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

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x5600b4, 0x3800ab], 6, ![
    ⟨extendPacket2 0xd90031, extendPacket2 0x33c15501⟩,
    ⟨extendPacket2 0x9a0072, extendPacket2 0x1c26702⟩,
    ⟨extendPacket2 0xf00098, extendPacket2 0x194467a4⟩,
    ⟨extendPacket2 0x28002c, extendPacket2 0x7fd007a8⟩,
    ⟨extendPacket2 0x440040, extendPacket2 0x79480130⟩,
    ⟨extendPacket2 0x8000e0, extendPacket2 0x18201940⟩], [
    ⟨16, [
      ⟨extendPacket2 0xf00031, extendPacket2 0x40001, extendPacket2 0x11445500⟩,
      ⟨extendPacket2 0x6a0043, extendPacket2 0x60003, extendPacket2 0x18063003⟩,
      ⟨extendPacket2 0xf1006c, extendPacket2 0x90018, extendPacket2 0x44110618⟩,
      ⟨extendPacket2 0x1001e, extendPacket2 0xd001a, extendPacket2 0x5506018⟩,
      ⟨extendPacket2 0x70017, extendPacket2 0x13002f, extendPacket2 0x48030303⟩], [
      ⟨0, 1, extendPacket2 0x12736350⟩,
      ⟨0, 2, extendPacket2 0x163⟩,
      ⟨0, 3, extendPacket2 0x9230433⟩,
      ⟨0, 4, extendPacket2 0x934408⟩,
      ⟨0, 5, extendPacket2 0x40f⟩,
      ⟨1, 2, extendPacket2 0x5f0232⟩,
      ⟨1, 3, extendPacket2 0x4209615e⟩,
      ⟨1, 4, extendPacket2 0x932234⟩,
      ⟨1, 5, extendPacket2 0x171f⟩,
      ⟨2, 3, extendPacket2 0x4100000⟩,
      ⟨2, 4, extendPacket2 0x8630000⟩,
      ⟨3, 4, extendPacket2 0x40470000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6c002c, extendPacket2 0x180008, extendPacket2 0x61802a8⟩,
      ⟨extendPacket2 0x2f001d, extendPacket2 0x1b0009, extendPacket2 0x4831089⟩,
      ⟨extendPacket2 0x1b0003, extendPacket2 0x2f0013, extendPacket2 0x331221⟩,
      ⟨extendPacket2 0x1c002c, extendPacket2 0x3c0008, extendPacket2 0x2a80000⟩], [
      ⟨0, 1, extendPacket2 0xcc1041⟩,
      ⟨0, 2, extendPacket2 0x3a090282⟩,
      ⟨0, 3, extendPacket2 0x410107d⟩,
      ⟨0, 4, extendPacket2 0x8631041⟩,
      ⟨0, 5, extendPacket2 0x12bf0000⟩,
      ⟨1, 2, extendPacket2 0x8630000⟩,
      ⟨1, 3, extendPacket2 0x4100351⟩,
      ⟨1, 4, extendPacket2 0x93036d⟩,
      ⟨1, 5, extendPacket2 0x8630000⟩,
      ⟨2, 3, extendPacket2 0x930163⟩,
      ⟨2, 4, extendPacket2 0x287a0163⟩,
      ⟨2, 5, extendPacket2 0x18010000⟩,
      ⟨3, 4, extendPacket2 0x930000⟩,
      ⟨3, 5, extendPacket2 0x5f0000⟩,
      ⟨4, 5, extendPacket2 0x83c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2e002f, extendPacket2 0x16001b, extendPacket2 0x1860483⟩,
      ⟨extendPacket2 0x60026, extendPacket2 0x1e002e, extendPacket2 0x18060606⟩,
      ⟨extendPacket2 0x1a0009, extendPacket2 0x220035, extendPacket2 0x19800285⟩], [
      ⟨0, 1, extendPacket2 0x122c015f⟩,
      ⟨0, 2, extendPacket2 0x9b0063d⟩,
      ⟨0, 3, extendPacket2 0x10624007⟩,
      ⟨0, 4, extendPacket2 0x19d2056c⟩,
      ⟨0, 5, extendPacket2 0x18c040f⟩,
      ⟨1, 2, extendPacket2 0x10f101ef⟩,
      ⟨1, 3, extendPacket2 0x24e6350⟩,
      ⟨1, 4, extendPacket2 0x163⟩,
      ⟨1, 5, extendPacket2 0x20e⟩,
      ⟨2, 3, extendPacket2 0x8af21d5⟩,
      ⟨2, 4, extendPacket2 0x863020e⟩,
      ⟨2, 5, extendPacket2 0x18010282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2900aa, extendPacket2 0x50016, extendPacket2 0x2a800186⟩,
      ⟨extendPacket2 0x28000a, extendPacket2 0x80026, extendPacket2 0x2a800186⟩], [
      ⟨0, 1, extendPacket2 0x1310⟩,
      ⟨0, 2, extendPacket2 0x2af80232⟩,
      ⟨0, 3, extendPacket2 0x22c44164⟩,
      ⟨1, 3, extendPacket2 0x4164⟩,
      ⟨1, 4, extendPacket2 0x163⟩,
      ⟨1, 5, extendPacket2 0x111e⟩,
      ⟨2, 3, extendPacket2 0x8630000⟩,
      ⟨2, 4, extendPacket2 0x8c⟩,
      ⟨2, 5, extendPacket2 0x8c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737

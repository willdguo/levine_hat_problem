import Levine.ChartWalshData.SignedPivot4_4650Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4650 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4650 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4650 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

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

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0xb300bb], 7, ![
    ⟨extendPacket3 0x110079, extendPacket3 0x55412581⟩,
    ⟨extendPacket3 0x9400fc, extendPacket3 0x86878a8⟩,
    ⟨extendPacket3 0x4800aa, extendPacket3 0x718068a2⟩,
    ⟨extendPacket3 0xc200c8, extendPacket3 0x18620184⟩,
    ⟨extendPacket3 0xa00068, extendPacket3 0x714470c0⟩,
    ⟨extendPacket3 0x400040, extendPacket3 0xe000e00⟩,
    ⟨extendPacket3 0x900090, extendPacket3 0x70107010⟩], [
    ⟨16, [
      ⟨extendPacket3 0x590011, extendPacket3 0x50011, extendPacket3 0x20c11441⟩,
      ⟨extendPacket3 0xc20025, extendPacket3 0x8001b, extendPacket3 0x1860002d⟩,
      ⟨extendPacket3 0x1e000a, extendPacket3 0xe001c, extendPacket3 0x208a0066⟩,
      ⟨extendPacket3 0x250016, extendPacket3 0x130026, extendPacket3 0x2d140a⟩,
      ⟨extendPacket3 0x2a0011, extendPacket3 0x1c0011, extendPacket3 0x18060000⟩], [
      ⟨0, 1, extendPacket3 0x4f0c0b⟩,
      ⟨0, 2, extendPacket3 0x20db06e4⟩,
      ⟨0, 3, extendPacket3 0x113800cf⟩,
      ⟨0, 4, extendPacket3 0x1097175c⟩,
      ⟨0, 5, extendPacket3 0xcc4⟩,
      ⟨1, 2, extendPacket3 0x2afb002a⟩,
      ⟨1, 3, extendPacket3 0x2a00cf⟩,
      ⟨1, 4, extendPacket3 0xa6f10bd⟩,
      ⟨1, 5, extendPacket3 0x10bd⟩,
      ⟨2, 3, extendPacket3 0x31ac00cf⟩,
      ⟨2, 4, extendPacket3 0x4f1072⟩,
      ⟨2, 5, extendPacket3 0x2a⟩,
      ⟨3, 4, extendPacket3 0x4f01ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1100c2, extendPacket3 0x10014, extendPacket3 0x55001860⟩,
      ⟨extendPacket3 0x480028, extendPacket3 0x40030, extendPacket3 0x61805280⟩,
      ⟨extendPacket3 0xf0007, extendPacket3 0xf0037, extendPacket3 0x34804848⟩,
      ⟨extendPacket3 0x11001c, extendPacket3 0x1003a, extendPacket3 0x2a8⟩], [
      ⟨0, 1, extendPacket3 0x16964b9a⟩,
      ⟨0, 2, extendPacket3 0x67ca2094⟩,
      ⟨0, 3, extendPacket3 0x784265a⟩,
      ⟨0, 4, extendPacket3 0x1058⟩,
      ⟨0, 6, extendPacket3 0x30cc⟩,
      ⟨1, 2, extendPacket3 0x20f15028⟩,
      ⟨1, 3, extendPacket3 0x21bb⟩,
      ⟨1, 4, extendPacket3 0xe5⟩,
      ⟨1, 5, extendPacket3 0x1ab7⟩,
      ⟨1, 6, extendPacket3 0xe5⟩,
      ⟨2, 3, extendPacket3 0x31ac0000⟩,
      ⟨2, 4, extendPacket3 0x10bd⟩,
      ⟨2, 6, extendPacket3 0x3029⟩,
      ⟨3, 5, extendPacket3 0x601⟩,
      ⟨4, 5, extendPacket3 0xcf⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x19002f, extendPacket3 0x250007, extendPacket3 0x2a800483⟩,
      ⟨extendPacket3 0xf1001b, extendPacket3 0x31000d, extendPacket3 0x28050483⟩,
      ⟨extendPacket3 0x2d002f, extendPacket3 0x370007, extendPacket3 0x2850000⟩], [
      ⟨0, 1, extendPacket3 0x7e11793⟩,
      ⟨0, 2, extendPacket3 0x30032094⟩,
      ⟨0, 3, extendPacket3 0x11380601⟩,
      ⟨0, 4, extendPacket3 0x26da0000⟩,
      ⟨0, 6, extendPacket3 0x30cc⟩,
      ⟨1, 2, extendPacket3 0xba51097⟩,
      ⟨1, 3, extendPacket3 0x1e0⟩,
      ⟨1, 4, extendPacket3 0xa450000⟩,
      ⟨1, 5, extendPacket3 0x6010000⟩,
      ⟨1, 6, extendPacket3 0xe5⟩,
      ⟨2, 3, extendPacket3 0x1138002a⟩,
      ⟨2, 4, extendPacket3 0x20940000⟩,
      ⟨2, 6, extendPacket3 0x3029⟩,
      ⟨4, 5, extendPacket3 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8000d, extendPacket3 0x24002b, extendPacket3 0x1e004224⟩,
      ⟨extendPacket3 0x160022, extendPacket3 0x2a002c, extendPacket3 0x1e004224⟩], [
      ⟨0, 1, extendPacket3 0x10f24d54⟩,
      ⟨0, 2, extendPacket3 0x6e4⟩,
      ⟨0, 3, extendPacket3 0x1e02094⟩,
      ⟨0, 5, extendPacket3 0xa0a⟩,
      ⟨1, 2, extendPacket3 0xa204070⟩,
      ⟨1, 3, extendPacket3 0xa452174⟩,
      ⟨1, 5, extendPacket3 0x6010601⟩,
      ⟨2, 3, extendPacket3 0x113800e5⟩,
      ⟨2, 5, extendPacket3 0x6010601⟩,
      ⟨3, 5, extendPacket3 0x6010000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4650

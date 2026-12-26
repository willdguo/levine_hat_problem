import Levine.ChartWalshData.SignedPivot4_1246Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 1246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1246 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 1246 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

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

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 1 0

def packet7 : Section.Packet :=
  ⟨1, masks 8 1 [0xd900bc], 7, ![
    ⟨extendPacket7 0x720031, extendPacket7 0x60225501⟩,
    ⟨extendPacket7 0x240072, extendPacket7 0x78286022⟩,
    ⟨extendPacket7 0x310024, extendPacket7 0x55017828⟩,
    ⟨extendPacket7 0x900090, extendPacket7 0x7a047a04⟩,
    ⟨extendPacket7 0xc00040, extendPacket7 0x7c100610⟩,
    ⟨extendPacket7 0xe000e0, extendPacket7 0x7c407c40⟩,
    ⟨extendPacket7 0x880088, extendPacket7 0x5800580⟩], [
    ⟨16, [
      ⟨extendPacket7 0x240015, extendPacket7 0x20005, extendPacket7 0x78000909⟩,
      ⟨extendPacket7 0x310003, extendPacket7 0x40013, extendPacket7 0x55000303⟩,
      ⟨extendPacket7 0x180016, extendPacket7 0x480016, extendPacket7 0x7800a0a⟩,
      ⟨extendPacket7 0x290015, extendPacket7 0x4c0005, extendPacket7 0x2a800000⟩], [
      ⟨0, 1, extendPacket7 0x1ab⟩,
      ⟨0, 2, extendPacket7 0x207451a9⟩,
      ⟨0, 3, extendPacket7 0x5a5a⟩,
      ⟨0, 4, extendPacket7 0x181⟩,
      ⟨0, 6, extendPacket7 0x20740000⟩,
      ⟨1, 2, extendPacket7 0x5874404f⟩,
      ⟨1, 3, extendPacket7 0x28024829⟩,
      ⟨1, 6, extendPacket7 0x10770000⟩,
      ⟨2, 3, extendPacket7 0xf081273⟩,
      ⟨2, 4, extendPacket7 0xd0c084c⟩,
      ⟨2, 6, extendPacket7 0x11dc0000⟩,
      ⟨4, 6, extendPacket7 0xd0c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x150024, extendPacket7 0x60004, extendPacket7 0x9092828⟩,
      ⟨extendPacket7 0x40027, extendPacket7 0x320017, extendPacket7 0x18180a0a⟩,
      ⟨extendPacket7 0x110002, extendPacket7 0x34002a, extendPacket7 0x11112222⟩], [
      ⟨0, 1, extendPacket7 0x449e⟩,
      ⟨0, 2, extendPacket7 0x449e⟩,
      ⟨0, 3, extendPacket7 0xa58⟩,
      ⟨1, 2, extendPacket7 0x150d602b⟩,
      ⟨1, 3, extendPacket7 0x2802⟩,
      ⟨1, 4, extendPacket7 0x85c002a⟩,
      ⟨1, 5, extendPacket7 0xc8d249f⟩,
      ⟨2, 3, extendPacket7 0xa72⟩,
      ⟨2, 4, extendPacket7 0x9dd002a⟩,
      ⟨2, 5, extendPacket7 0x1810cb7⟩,
      ⟨3, 4, extendPacket7 0xe89⟩,
      ⟨3, 5, extendPacket7 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x220026, extendPacket7 0x19002e, extendPacket7 0x6060606⟩,
      ⟨extendPacket7 0x60017, extendPacket7 0x1b002f, extendPacket7 0x6060303⟩,
      ⟨extendPacket7 0x220001, extendPacket7 0x190039, extendPacket7 0x505⟩], [
      ⟨0, 1, extendPacket7 0x5002451f⟩,
      ⟨0, 2, extendPacket7 0x50281d51⟩,
      ⟨0, 3, extendPacket7 0x584e⟩,
      ⟨0, 4, extendPacket7 0x470b⟩,
      ⟨1, 2, extendPacket7 0x44a40000⟩,
      ⟨1, 3, extendPacket7 0x2044065⟩,
      ⟨1, 4, extendPacket7 0x4065⟩,
      ⟨2, 3, extendPacket7 0x1067⟩,
      ⟨2, 4, extendPacket7 0x866⟩,
      ⟨3, 4, extendPacket7 0x84c⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x20014, extendPacket7 0x29003c, extendPacket7 0x6062828⟩,
      ⟨extendPacket7 0x260025, extendPacket7 0x2b003d, extendPacket7 0x606002d⟩,
      ⟨extendPacket7 0x20029, extendPacket7 0x290049, extendPacket7 0x2805⟩], [
      ⟨0, 1, extendPacket7 0x5002704c⟩,
      ⟨0, 2, extendPacket7 0x50284829⟩,
      ⟨0, 3, extendPacket7 0x4cd2⟩,
      ⟨0, 4, extendPacket7 0x404f⟩,
      ⟨0, 5, extendPacket7 0x4803⟩,
      ⟨0, 6, extendPacket7 0x404f⟩,
      ⟨1, 2, extendPacket7 0x44a47800⟩,
      ⟨1, 3, extendPacket7 0x2044829⟩,
      ⟨1, 4, extendPacket7 0x6001⟩,
      ⟨1, 5, extendPacket7 0x6001⟩,
      ⟨1, 6, extendPacket7 0x6001⟩,
      ⟨2, 3, extendPacket7 0x866⟩,
      ⟨3, 4, extendPacket7 0x84c⟩,
      ⟨3, 5, extendPacket7 0xc9d⟩,
      ⟨3, 6, extendPacket7 0x84c⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x130031, extendPacket7 0x1d0001, extendPacket7 0x3035500⟩,
      ⟨extendPacket7 0x170018, extendPacket7 0x2f0048, extendPacket7 0x3030780⟩,
      ⟨extendPacket7 0x13000d, extendPacket7 0x1d004d, extendPacket7 0x5280⟩], [
      ⟨0, 1, extendPacket7 0x28025028⟩,
      ⟨0, 2, extendPacket7 0x41e4⟩,
      ⟨0, 3, extendPacket7 0x28280550⟩,
      ⟨0, 4, extendPacket7 0x2a0744⟩,
      ⟨0, 5, extendPacket7 0x2a0000⟩,
      ⟨0, 6, extendPacket7 0x11cc⟩,
      ⟨1, 2, extendPacket7 0x1811801⟩,
      ⟨1, 3, extendPacket7 0x22704829⟩,
      ⟨1, 4, extendPacket7 0xca70000⟩,
      ⟨1, 5, extendPacket7 0xca70000⟩,
      ⟨1, 6, extendPacket7 0x4065⟩,
      ⟨2, 3, extendPacket7 0x1273⟩,
      ⟨2, 4, extendPacket7 0x1810000⟩,
      ⟨2, 5, extendPacket7 0x1810000⟩,
      ⟨2, 6, extendPacket7 0x9e7⟩,
      ⟨3, 4, extendPacket7 0xe890000⟩,
      ⟨3, 5, extendPacket7 0xe890000⟩,
      ⟨3, 6, extendPacket7 0xa58⟩,
      ⟨4, 6, extendPacket7 0x744⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 1246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1246 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 1246 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

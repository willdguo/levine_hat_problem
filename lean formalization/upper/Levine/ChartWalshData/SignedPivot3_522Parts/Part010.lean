import Levine.ChartWalshData.SignedPivot3_522Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x6f], 6, ![
    ⟨extendPacket6 0x19, extendPacket6 0x2ac1⟩,
    ⟨extendPacket6 0x42, extendPacket6 0x6022⟩,
    ⟨extendPacket6 0x54, extendPacket6 0x7e28⟩,
    ⟨extendPacket6 0x28, extendPacket6 0x7ec4⟩,
    ⟨extendPacket6 0x38, extendPacket6 0x7ed0⟩,
    ⟨extendPacket6 0x60, extendPacket6 0x700⟩], [
    ⟨16, [
      ⟨extendPacket6 0x19, extendPacket6 0x1, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0x16, extendPacket6 0x6, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x31, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x11, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x19, extendPacket6 0x55⟩], [
      ⟨0, 1, extendPacket6 0xb00⟩,
      ⟨0, 2, extendPacket6 0x1e00⟩,
      ⟨1, 2, extendPacket6 0x1500⟩,
      ⟨1, 3, extendPacket6 0x4061⟩,
      ⟨1, 4, extendPacket6 0x4061⟩,
      ⟨2, 3, extendPacket6 0x1063⟩,
      ⟨2, 4, extendPacket6 0x563⟩,
      ⟨3, 4, extendPacket6 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xf, extendPacket6 0x7, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x6c, extendPacket6 0x14, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x1e, extendPacket6 0x1e1e⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x2a, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x2c, extendPacket6 0x2a8⟩], [
      ⟨0, 1, extendPacket6 0x20a0⟩,
      ⟨0, 2, extendPacket6 0x2828⟩,
      ⟨0, 3, extendPacket6 0xc0⟩,
      ⟨0, 4, extendPacket6 0xb00⟩,
      ⟨0, 5, extendPacket6 0xedc⟩,
      ⟨1, 2, extendPacket6 0x2302⟩,
      ⟨1, 4, extendPacket6 0x7f⟩,
      ⟨1, 5, extendPacket6 0x2a⟩,
      ⟨2, 3, extendPacket6 0x536⟩,
      ⟨2, 4, extendPacket6 0x1500⟩,
      ⟨2, 5, extendPacket6 0x101c⟩,
      ⟨3, 4, extendPacket6 0x55⟩,
      ⟨3, 5, extendPacket6 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1f, extendPacket6 0x1f, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x32, extendPacket6 0x1122⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x33, extendPacket6 0x33⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x34, extendPacket6 0x198⟩], [
      ⟨0, 1, extendPacket6 0xea⟩,
      ⟨0, 2, extendPacket6 0x161d⟩,
      ⟨0, 3, extendPacket6 0x589⟩,
      ⟨0, 4, extendPacket6 0x51c⟩,
      ⟨0, 5, extendPacket6 0x268b⟩,
      ⟨1, 2, extendPacket6 0x31d⟩,
      ⟨1, 4, extendPacket6 0x55⟩,
      ⟨1, 5, extendPacket6 0x2328⟩,
      ⟨2, 3, extendPacket6 0x1049⟩,
      ⟨2, 4, extendPacket6 0x55⟩,
      ⟨2, 5, extendPacket6 0x132b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x13, extendPacket6 0x2b, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x2d, extendPacket6 0x2121⟩], [
      ⟨0, 1, extendPacket6 0x31d⟩,
      ⟨0, 2, extendPacket6 0x601⟩,
      ⟨0, 5, extendPacket6 0x261e⟩,
      ⟨1, 2, extendPacket6 0x2035⟩,
      ⟨1, 5, extendPacket6 0x2328⟩,
      ⟨2, 5, extendPacket6 0x337⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x15, extendPacket6 0x35, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x54, extendPacket6 0x4, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x4d, extendPacket6 0x5, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x8, extendPacket6 0x4c80⟩], [
      ⟨0, 1, extendPacket6 0x2060⟩,
      ⟨0, 2, extendPacket6 0x3ea0⟩,
      ⟨0, 3, extendPacket6 0x888⟩,
      ⟨0, 4, extendPacket6 0x2503⟩,
      ⟨0, 5, extendPacket6 0x601⟩,
      ⟨1, 2, extendPacket6 0x6001⟩,
      ⟨1, 3, extendPacket6 0x4061⟩,
      ⟨1, 5, extendPacket6 0x2035⟩,
      ⟨2, 3, extendPacket6 0x563⟩,
      ⟨2, 4, extendPacket6 0x549⟩,
      ⟨2, 5, extendPacket6 0x62b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 522 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 522 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 522 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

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

end Levine.ChartWalshPrice.SignedPivot3_522

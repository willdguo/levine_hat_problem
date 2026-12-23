import Levine.ChartWalshData.SignedPivot4_1586Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xd9], 7, ![
    ⟨extendPacket2 0xb2, extendPacket2 0x4022⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7828⟩,
    ⟨extendPacket2 0xf1, extendPacket2 0x7901⟩,
    ⟨extendPacket2 0xd8, extendPacket2 0x5384⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x5990⟩,
    ⟨extendPacket2 0xa8, extendPacket2 0x59c0⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x2c00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x24, extendPacket2 0x2, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x67, extendPacket2 0x7, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x29, extendPacket2 0xc, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0xd, extendPacket2 0xe, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x1d, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x405f⟩,
      ⟨0, 2, extendPacket2 0x155⟩,
      ⟨0, 3, extendPacket2 0x37b⟩,
      ⟨0, 4, extendPacket2 0x2a⟩,
      ⟨1, 2, extendPacket2 0x6503⟩,
      ⟨1, 3, extendPacket2 0x287a⟩,
      ⟨1, 4, extendPacket2 0xca7⟩,
      ⟨2, 3, extendPacket2 0x1cd0⟩,
      ⟨2, 4, extendPacket2 0xc8d⟩,
      ⟨3, 4, extendPacket2 0xf08⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0x13, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x21, extendPacket2 0x942⟩,
      ⟨extendPacket2 0x59, extendPacket2 0x24, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x2f, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x6456⟩,
      ⟨0, 2, extendPacket2 0x17f⟩,
      ⟨0, 3, extendPacket2 0x410a⟩,
      ⟨0, 4, extendPacket2 0x40a1⟩,
      ⟨0, 5, extendPacket2 0x4075⟩,
      ⟨1, 2, extendPacket2 0x6825⟩,
      ⟨1, 3, extendPacket2 0x181⟩,
      ⟨1, 4, extendPacket2 0x2423⟩,
      ⟨1, 5, extendPacket2 0x2423⟩,
      ⟨2, 3, extendPacket2 0xc59⟩,
      ⟨2, 5, extendPacket2 0xd4⟩,
      ⟨3, 4, extendPacket2 0x181⟩,
      ⟨3, 5, extendPacket2 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9, extendPacket2 0x3c, extendPacket2 0x891⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x3e, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x48, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x7a, extendPacket2 0x198⟩], [
      ⟨1, 2, extendPacket2 0xc59⟩,
      ⟨1, 3, extendPacket2 0x1d51⟩,
      ⟨1, 4, extendPacket2 0x3454⟩,
      ⟨1, 5, extendPacket2 0x1c04⟩,
      ⟨1, 6, extendPacket2 0x105d⟩,
      ⟨2, 3, extendPacket2 0x1cd0⟩,
      ⟨2, 4, extendPacket2 0xd4⟩,
      ⟨3, 4, extendPacket2 0x181⟩,
      ⟨3, 5, extendPacket2 0x181⟩,
      ⟨4, 6, extendPacket2 0x2850⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4, extendPacket2 0x32, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x44, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x46, extendPacket2 0x2d00⟩], [
      ⟨0, 4, extendPacket2 0x40a1⟩,
      ⟨0, 5, extendPacket2 0x40a1⟩,
      ⟨0, 6, extendPacket2 0x4075⟩,
      ⟨1, 2, extendPacket2 0x7852⟩,
      ⟨1, 3, extendPacket2 0x181⟩,
      ⟨1, 4, extendPacket2 0x10a3⟩,
      ⟨1, 5, extendPacket2 0x3827⟩,
      ⟨1, 6, extendPacket2 0x2423⟩,
      ⟨2, 6, extendPacket2 0x1108⟩,
      ⟨3, 6, extendPacket2 0x181⟩,
      ⟨4, 6, extendPacket2 0x2884⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1586 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1586 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1586 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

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

end Levine.ChartWalshPrice.SignedPivot4_1586

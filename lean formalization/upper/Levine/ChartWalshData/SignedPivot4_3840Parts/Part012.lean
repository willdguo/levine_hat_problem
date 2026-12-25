import Levine.ChartWalshData.SignedPivot4_3840Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 3840 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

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

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0xa9], 7, ![
    ⟨extendPacket7 0xe2, extendPacket7 0x3b02⟩,
    ⟨extendPacket7 0xf4, extendPacket7 0x2508⟩,
    ⟨extendPacket7 0x71, extendPacket7 0x5001⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x524⟩,
    ⟨extendPacket7 0x50, extendPacket7 0x530⟩,
    ⟨extendPacket7 0xa0, extendPacket7 0x5840⟩,
    ⟨extendPacket7 0xc8, extendPacket7 0x2280⟩], [
    ⟨16, [
      ⟨extendPacket7 0x16, extendPacket7 0x3, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x1b, extendPacket7 0x606⟩,
      ⟨extendPacket7 0x61, extendPacket7 0x1c, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x29, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x2a, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x7c, extendPacket7 0x4a, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x4d, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x31d7⟩,
      ⟨0, 2, extendPacket7 0x42c3⟩,
      ⟨0, 3, extendPacket7 0x3a3d⟩,
      ⟨0, 4, extendPacket7 0x13eb⟩,
      ⟨0, 5, extendPacket7 0x1b9d⟩,
      ⟨0, 6, extendPacket7 0x13df⟩,
      ⟨1, 2, extendPacket7 0x502⟩,
      ⟨1, 3, extendPacket7 0x2496⟩,
      ⟨1, 4, extendPacket7 0x502⟩,
      ⟨1, 5, extendPacket7 0x41c⟩,
      ⟨1, 6, extendPacket7 0x69e⟩,
      ⟨2, 3, extendPacket7 0x11e⟩,
      ⟨2, 4, extendPacket7 0x4041⟩,
      ⟨2, 5, extendPacket7 0x5002⟩,
      ⟨2, 6, extendPacket7 0x12c1⟩,
      ⟨3, 5, extendPacket7 0x12a⟩,
      ⟨3, 6, extendPacket7 0x12a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x12, extendPacket7 0x31, extendPacket7 0x2442⟩,
      ⟨extendPacket7 0x4, extendPacket7 0x32, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0xc1, extendPacket7 0x3c, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0x41, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x3c, extendPacket7 0x42, extendPacket7 0x780⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x4e, extendPacket7 0x120c⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x55, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x1801⟩,
      ⟨0, 2, extendPacket7 0x42c3⟩,
      ⟨0, 3, extendPacket7 0xee8⟩,
      ⟨0, 4, extendPacket7 0x95c⟩,
      ⟨0, 5, extendPacket7 0x595e⟩,
      ⟨0, 6, extendPacket7 0x388b⟩,
      ⟨1, 2, extendPacket7 0x11e⟩,
      ⟨1, 3, extendPacket7 0x11e⟩,
      ⟨1, 4, extendPacket7 0x428⟩,
      ⟨1, 5, extendPacket7 0x41c⟩,
      ⟨1, 6, extendPacket7 0x2588⟩,
      ⟨2, 3, extendPacket7 0x1169⟩,
      ⟨2, 5, extendPacket7 0x1043⟩,
      ⟨2, 6, extendPacket7 0x1043⟩,
      ⟨3, 4, extendPacket7 0x11e⟩,
      ⟨3, 5, extendPacket7 0x95c⟩,
      ⟨3, 6, extendPacket7 0x11e⟩,
      ⟨4, 5, extendPacket7 0x34⟩,
      ⟨4, 6, extendPacket7 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1d, extendPacket7 0x56, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x64, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0xf, extendPacket7 0x67, extendPacket7 0x3048⟩], [
      ⟨0, 1, extendPacket7 0x3a09⟩,
      ⟨0, 2, extendPacket7 0x5840⟩,
      ⟨0, 3, extendPacket7 0x21a0⟩,
      ⟨0, 4, extendPacket7 0x3a8⟩,
      ⟨0, 5, extendPacket7 0x43dd⟩,
      ⟨1, 2, extendPacket7 0x1043⟩,
      ⟨1, 3, extendPacket7 0x21a0⟩,
      ⟨1, 4, extendPacket7 0x12a⟩,
      ⟨1, 5, extendPacket7 0x95c⟩,
      ⟨1, 6, extendPacket7 0x282⟩,
      ⟨2, 4, extendPacket7 0x1043⟩,
      ⟨2, 5, extendPacket7 0x1801⟩,
      ⟨4, 6, extendPacket7 0x282⟩,
      ⟨5, 6, extendPacket7 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xd8, extendPacket7 0x58, extendPacket7 0x2094⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x7c, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x7f, extendPacket7 0x34cb⟩,
      ⟨extendPacket7 0x93, extendPacket7 0x5, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x67, extendPacket7 0x7, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0xa2, extendPacket7 0x9, extendPacket7 0x606⟩,
      ⟨extendPacket7 0x56, extendPacket7 0xb, extendPacket7 0x1806⟩], [
      ⟨0, 1, extendPacket7 0x12c1⟩,
      ⟨0, 2, extendPacket7 0x3995⟩,
      ⟨0, 3, extendPacket7 0x2a4a⟩,
      ⟨0, 4, extendPacket7 0x1043⟩,
      ⟨0, 5, extendPacket7 0x324b⟩,
      ⟨0, 6, extendPacket7 0x31d7⟩,
      ⟨1, 2, extendPacket7 0x5500⟩,
      ⟨1, 3, extendPacket7 0x20be⟩,
      ⟨1, 4, extendPacket7 0x428⟩,
      ⟨1, 5, extendPacket7 0xc5e⟩,
      ⟨1, 6, extendPacket7 0x2588⟩,
      ⟨2, 3, extendPacket7 0x34⟩,
      ⟨2, 4, extendPacket7 0x34⟩,
      ⟨2, 6, extendPacket7 0x282⟩,
      ⟨3, 5, extendPacket7 0x34⟩,
      ⟨4, 5, extendPacket7 0x34⟩,
      ⟨5, 6, extendPacket7 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840

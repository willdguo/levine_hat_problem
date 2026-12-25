import Levine.ChartWalshData.SignedPivot4_3840Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet7 = true)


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
def block7 : Section.Block 4 3840 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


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
theorem paid7 : Section.Scores.paid block7 = true :=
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
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x8b], 7, ![
    ⟨extendPacket8 0xb1, extendPacket8 0xd01⟩,
    ⟨extendPacket8 0x34, extendPacket8 0x7808⟩,
    ⟨extendPacket8 0xe2, extendPacket8 0x3b02⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x524⟩,
    ⟨extendPacket8 0x50, extendPacket8 0x530⟩,
    ⟨extendPacket8 0x60, extendPacket8 0x540⟩,
    ⟨extendPacket8 0xc8, extendPacket8 0x2280⟩], [
    ⟨16, [
      ⟨extendPacket8 0x34, extendPacket8 0x2, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0xd6, extendPacket8 0x6, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x13, extendPacket8 0xd, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x15, extendPacket8 0x33⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x27, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0xc1, extendPacket8 0x39, extendPacket8 0x55⟩,
      ⟨extendPacket8 0x2a, extendPacket8 0x44, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x4b, extendPacket8 0x285⟩], [
      ⟨0, 1, extendPacket8 0x208a⟩,
      ⟨0, 2, extendPacket8 0x282⟩,
      ⟨0, 6, extendPacket8 0x3d5⟩,
      ⟨1, 2, extendPacket8 0x79d4⟩,
      ⟨1, 3, extendPacket8 0x29d6⟩,
      ⟨1, 5, extendPacket8 0x95c⟩,
      ⟨1, 6, extendPacket8 0x1a83⟩,
      ⟨2, 3, extendPacket8 0xf8b⟩,
      ⟨2, 4, extendPacket8 0x157⟩,
      ⟨2, 5, extendPacket8 0xc5e⟩,
      ⟨2, 6, extendPacket8 0x3d5⟩,
      ⟨3, 4, extendPacket8 0x34⟩,
      ⟨3, 5, extendPacket8 0x157⟩,
      ⟨3, 6, extendPacket8 0x3d5⟩,
      ⟨4, 5, extendPacket8 0x157⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x17, extendPacket8 0x3f, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x53, extendPacket8 0x4209⟩], [
      ⟨0, 1, extendPacket8 0x1956⟩,
      ⟨0, 2, extendPacket8 0x1801⟩,
      ⟨0, 3, extendPacket8 0x80b⟩,
      ⟨0, 5, extendPacket8 0x80b⟩,
      ⟨0, 6, extendPacket8 0x80b⟩,
      ⟨1, 2, extendPacket8 0x6b5c⟩,
      ⟨1, 3, extendPacket8 0x4008⟩,
      ⟨1, 5, extendPacket8 0x4008⟩,
      ⟨1, 6, extendPacket8 0x6a0b⟩,
      ⟨2, 3, extendPacket8 0xa89⟩,
      ⟨2, 5, extendPacket8 0xa89⟩,
      ⟨2, 6, extendPacket8 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x14, extendPacket8 0x2a, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x46, extendPacket8 0x6180⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x61, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0xe2, extendPacket8 0x4, extendPacket8 0x3300⟩], [
      ⟨0, 1, extendPacket8 0x29d6⟩,
      ⟨0, 6, extendPacket8 0x282⟩,
      ⟨1, 2, extendPacket8 0x5280⟩,
      ⟨1, 3, extendPacket8 0x7883⟩,
      ⟨1, 5, extendPacket8 0x5002⟩,
      ⟨1, 6, extendPacket8 0x4a81⟩,
      ⟨2, 6, extendPacket8 0x3d5⟩,
      ⟨5, 6, extendPacket8 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840

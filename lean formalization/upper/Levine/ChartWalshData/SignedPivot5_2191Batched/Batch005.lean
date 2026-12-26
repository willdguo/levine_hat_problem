import Levine.ChartWalshData.SignedPivot5_2191Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2191 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2191 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2191 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket4 0x1f1, extendPacket4 0x6401⟩,
    ⟨extendPacket4 0x192, extendPacket4 0x5642⟩,
    ⟨extendPacket4 0x124, extendPacket4 0x5008⟩,
    ⟨extendPacket4 0x148, extendPacket4 0x5680⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x50⟩,
    ⟨extendPacket4 0x180, extendPacket4 0x3020⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1800⟩,
    ⟨extendPacket4 0x1c0, extendPacket4 0x3100⟩], [
    ⟨16, [
      ⟨extendPacket4 0x148, extendPacket4 0x8, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x23, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x42, extendPacket4 0x6600⟩], [
      ⟨0, 1, extendPacket4 0x4408⟩,
      ⟨0, 2, extendPacket4 0x483⟩,
      ⟨0, 3, extendPacket4 0x408b⟩,
      ⟨0, 5, extendPacket4 0x2121⟩,
      ⟨0, 6, extendPacket4 0x7800⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x1fab⟩,
      ⟨1, 5, extendPacket4 0x19aa⟩,
      ⟨1, 6, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x104, extendPacket4 0x24, extendPacket4 0x5050⟩,
      ⟨extendPacket4 0x96, extendPacket4 0x26, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x4d, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x52, extendPacket4 0x660⟩], [
      ⟨0, 1, extendPacket4 0x4408⟩,
      ⟨0, 2, extendPacket4 0x4408⟩,
      ⟨0, 3, extendPacket4 0x4408⟩,
      ⟨0, 5, extendPacket4 0x4408⟩,
      ⟨0, 6, extendPacket4 0x5da2⟩,
      ⟨1, 2, extendPacket4 0x40d9⟩,
      ⟨1, 3, extendPacket4 0x1d29⟩,
      ⟨1, 4, extendPacket4 0x1ff9⟩,
      ⟨1, 5, extendPacket4 0x2d0⟩,
      ⟨1, 6, extendPacket4 0x19f8⟩,
      ⟨2, 3, extendPacket4 0x1b28⟩,
      ⟨2, 5, extendPacket4 0x19aa⟩,
      ⟨2, 6, extendPacket4 0x19aa⟩,
      ⟨3, 6, extendPacket4 0x1b28⟩,
      ⟨4, 6, extendPacket4 0x19aa⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2191 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2191 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2191 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

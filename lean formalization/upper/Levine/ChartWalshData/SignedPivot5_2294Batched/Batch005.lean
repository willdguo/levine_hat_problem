import Levine.ChartWalshData.SignedPivot5_2294Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2294 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2294 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2294 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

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

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0x19d], 3, ![
    ⟨extendPacket4 0x2, extendPacket4 0x6666⟩,
    ⟨extendPacket4 0x5, extendPacket4 0x2d2d⟩,
    ⟨extendPacket4 0x9, extendPacket4 0x2ad5⟩], [
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x3, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x4, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x6, extendPacket4 0x2d0⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x7, extendPacket4 0x6180⟩], [
      ⟨0, 1, extendPacket4 0x1285⟩,
      ⟨0, 2, extendPacket4 0x6a85⟩,
      ⟨1, 2, extendPacket4 0x3b54⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2, extendPacket4 0x1, extendPacket4 0x2424⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x2, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x5, extendPacket4 0xc21⟩], [
      ⟨0, 1, extendPacket4 0x1285⟩,
      ⟨0, 2, extendPacket4 0x3920⟩,
      ⟨1, 2, extendPacket4 0x2e03⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2294 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2294 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2294 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

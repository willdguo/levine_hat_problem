import Levine.ChartWalshData.SignedPivot5_2636Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2636 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2636 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2636 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x62], 3, ![
    ⟨extendPacket1 0x1, extendPacket1 0x5555⟩,
    ⟨extendPacket1 0x185, extendPacket1 0x552d⟩,
    ⟨extendPacket1 0x1ca, extendPacket1 0x64e6⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1, extendPacket1 0x1, extendPacket1 0x5050⟩,
      ⟨extendPacket1 0x1ca, extendPacket1 0x4, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x1cb, extendPacket1 0x5, extendPacket1 0x3030⟩], [
      ⟨0, 1, extendPacket1 0x4e0⟩,
      ⟨0, 2, extendPacket1 0x7d50⟩,
      ⟨1, 2, extendPacket1 0x550⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4f, extendPacket1 0x6, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x4e, extendPacket1 0x7, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x4ca⟩,
      ⟨0, 2, extendPacket1 0x2f82⟩,
      ⟨1, 2, extendPacket1 0x550⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2636 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2636 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2636 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2636

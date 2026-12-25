import Levine.ChartWalshData.SignedPivot5_3571Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3571 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3571


namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3571 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x121, 0x74], 7, ![
    ⟨extendPacket0 0x1e2, extendPacket0 0x922⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x5580⟩,
    ⟨extendPacket0 0x160, extendPacket0 0x4544⟩,
    ⟨extendPacket0 0x151, extendPacket0 0x1041⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x130⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2a00⟩,
    ⟨extendPacket0 0x174, extendPacket0 0x3d28⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x2, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x160, extendPacket0 0x4, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x7, extendPacket0 0x1144⟩], [
      ⟨0, 1, extendPacket0 0x1405⟩,
      ⟨0, 2, extendPacket0 0x56d⟩,
      ⟨1, 2, extendPacket0 0x444d⟩,
      ⟨2, 6, extendPacket0 0x10b3⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3b, extendPacket0 0xb, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x31, extendPacket0 0xc, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x22, extendPacket0 0x1980⟩], [
      ⟨0, 1, extendPacket0 0x4084⟩,
      ⟨0, 3, extendPacket0 0xb94⟩,
      ⟨0, 5, extendPacket0 0x299c⟩,
      ⟨0, 6, extendPacket0 0x2684⟩,
      ⟨1, 2, extendPacket0 0x555a⟩,
      ⟨1, 3, extendPacket0 0x10cc⟩,
      ⟨1, 5, extendPacket0 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3571


namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3571 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3571 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3571


namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3571 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3571

import Levine.ChartWalshData.SignedPivot5_3819Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3819 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3819 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x26, 0x1cb], 7, ![
    ⟨extendPacket0 0x111, extendPacket0 0x441⟩,
    ⟨extendPacket0 0x1e2, extendPacket0 0x3822⟩,
    ⟨extendPacket0 0x140, extendPacket0 0x5404⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0x150, extendPacket0 0x5410⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0xf00⟩,
    ⟨extendPacket0 0x108, extendPacket0 0x2e80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x34, extendPacket0 0x8, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x96, extendPacket0 0xe, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x1d1, extendPacket0 0x21, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x23, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x173, extendPacket0 0x27, extendPacket0 0x660⟩], [
      ⟨0, 1, extendPacket0 0x296b⟩,
      ⟨0, 2, extendPacket0 0x15ca⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x292a⟩,
      ⟨1, 5, extendPacket0 0x2aaa⟩,
      ⟨2, 3, extendPacket0 0x158b⟩,
      ⟨2, 5, extendPacket0 0x160b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x51, extendPacket0 0x5, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x11, extendPacket0 0x5050⟩,
      ⟨extendPacket0 0x101, extendPacket0 0x15, extendPacket0 0x55⟩], [
      ⟨0, 2, extendPacket0 0x15ca⟩,
      ⟨0, 4, extendPacket0 0x158b⟩,
      ⟨2, 4, extendPacket0 0x5597⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3819 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3819 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3819 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819

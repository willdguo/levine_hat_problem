import Levine.ChartWalshData.SignedPivot4_2661Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2661


namespace Levine.ChartWalshPrice.SignedPivot4_2661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2661 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2661


namespace Levine.ChartWalshPrice.SignedPivot4_2661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2661 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf8], 7, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x4901⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6022⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1c04⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x1a10⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7980⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x1a40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x20, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x26, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x2d, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x31, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x33, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x49d7⟩,
      ⟨0, 2, extendPacket0 0x95c⟩,
      ⟨0, 3, extendPacket0 0x588a⟩,
      ⟨0, 4, extendPacket0 0x1980⟩,
      ⟨0, 5, extendPacket0 0x10dc⟩,
      ⟨1, 2, extendPacket0 0x602b⟩,
      ⟨1, 4, extendPacket0 0x8f7⟩,
      ⟨1, 5, extendPacket0 0x181⟩,
      ⟨2, 3, extendPacket0 0x182b⟩,
      ⟨2, 5, extendPacket0 0x181⟩,
      ⟨4, 5, extendPacket0 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3, extendPacket0 0x13, extendPacket0 0x330⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x17, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x32, extendPacket0 0x1a, extendPacket0 0x4224⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x2a⟩,
      ⟨0, 2, extendPacket0 0x410a⟩,
      ⟨0, 3, extendPacket0 0x588a⟩,
      ⟨0, 4, extendPacket0 0x5ada⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x40a1⟩,
      ⟨2, 3, extendPacket0 0x8dd⟩,
      ⟨2, 4, extendPacket0 0x8f7⟩,
      ⟨3, 4, extendPacket0 0x250⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f, extendPacket0 0x2f, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x35, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x38, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x43, extendPacket0 0x2121⟩], [
      ⟨0, 2, extendPacket0 0x181⟩,
      ⟨0, 3, extendPacket0 0x5453⟩,
      ⟨0, 4, extendPacket0 0x5386⟩,
      ⟨0, 5, extendPacket0 0x181⟩,
      ⟨0, 6, extendPacket0 0x181⟩,
      ⟨1, 2, extendPacket0 0x287d⟩,
      ⟨1, 3, extendPacket0 0x6cd8⟩,
      ⟨1, 4, extendPacket0 0x40a1⟩,
      ⟨1, 5, extendPacket0 0x2121⟩,
      ⟨1, 6, extendPacket0 0x20a0⟩,
      ⟨2, 3, extendPacket0 0xcd9⟩,
      ⟨2, 4, extendPacket0 0xa8d⟩,
      ⟨2, 5, extendPacket0 0x181⟩,
      ⟨3, 4, extendPacket0 0xe89⟩,
      ⟨3, 5, extendPacket0 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x34, extendPacket0 0x4, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x31, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x5, extendPacket0 0xd, extendPacket0 0x2805⟩], [
      ⟨0, 1, extendPacket0 0x20a0⟩,
      ⟨0, 2, extendPacket0 0x40a1⟩,
      ⟨0, 3, extendPacket0 0x588a⟩,
      ⟨1, 3, extendPacket0 0x20a0⟩,
      ⟨2, 3, extendPacket0 0x10f6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x22, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x2b, extendPacket0 0x8a2⟩], [
      ⟨0, 1, extendPacket0 0x2a⟩,
      ⟨0, 3, extendPacket0 0x1980⟩,
      ⟨0, 5, extendPacket0 0x10dc⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x181⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2661


namespace Levine.ChartWalshPrice.SignedPivot4_2661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2661 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2661 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2661

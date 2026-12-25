import Levine.ChartWalshData.SignedPivot5_319Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 319 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_319


namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 319 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xa5, 0xf9], 7, ![
    ⟨extendPacket0 0x52, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0x171, extendPacket0 0x4401⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f84⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x1120⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x310⟩,
    ⟨extendPacket0 0x148, extendPacket0 0x6ec0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x4, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x36, extendPacket0 0x9, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0xd, extendPacket0 0x208a⟩], [
      ⟨0, 2, extendPacket0 0x292⟩,
      ⟨0, 3, extendPacket0 0x2a54⟩,
      ⟨2, 3, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x15, extendPacket0 0x1a, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x47, extendPacket0 0x1b, extendPacket0 0x909⟩], [
      ⟨0, 1, extendPacket0 0x4219⟩,
      ⟨0, 2, extendPacket0 0x978⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0xa1a⟩,
      ⟨1, 3, extendPacket0 0x4c44⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_319


namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 319 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 319 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_319


namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 319 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_319

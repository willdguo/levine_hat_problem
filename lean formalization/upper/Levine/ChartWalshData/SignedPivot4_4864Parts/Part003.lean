import Levine.ChartWalshData.SignedPivot4_4864Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4864 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4864 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4864 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4864 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0x62], 6, ![
    ⟨extendPacket0 0x64, extendPacket0 0x7f38⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x71, extendPacket0 0x5201⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6722⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x740⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x5f04⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4, extendPacket0 0x11, extendPacket0 0x4830⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x13, extendPacket0 0x330⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x14, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x16, extendPacket0 0xa41⟩], [
      ⟨0, 1, extendPacket0 0xa71⟩,
      ⟨0, 2, extendPacket0 0x4b02⟩,
      ⟨0, 4, extendPacket0 0x1b00⟩,
      ⟨1, 2, extendPacket0 0x301⟩,
      ⟨1, 4, extendPacket0 0x942⟩,
      ⟨2, 4, extendPacket0 0x138c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x5, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x7, extendPacket0 0x4209⟩], [
      ⟨0, 1, extendPacket0 0xa69⟩,
      ⟨0, 2, extendPacket0 0x4ae6⟩,
      ⟨0, 3, extendPacket0 0x1b00⟩,
      ⟨1, 2, extendPacket0 0x301⟩,
      ⟨1, 3, extendPacket0 0x968⟩,
      ⟨2, 3, extendPacket0 0x1268⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864

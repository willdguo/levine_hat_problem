import Levine.ChartWalshData.SignedPivot4_3888Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3888


namespace Levine.ChartWalshPrice.SignedPivot4_3888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3888 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3888


namespace Levine.ChartWalshPrice.SignedPivot4_3888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3888 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x81], 7, ![
    ⟨extendPacket0 0x62, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7980⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x64⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x70⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x600⟩,
    ⟨extendPacket0 0x91, extendPacket0 0x3d61⟩], [
    ⟨16, [
      ⟨extendPacket0 0x42, extendPacket0 0x9, extendPacket0 0x66⟩,
      ⟨extendPacket0 0xa, extendPacket0 0xd, extendPacket0 0x66⟩], [
      ⟨0, 2, extendPacket0 0x210a⟩,
      ⟨0, 6, extendPacket0 0x6180⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 6, extendPacket0 0x2802⟩,
      ⟨2, 3, extendPacket0 0x55⟩,
      ⟨2, 6, extendPacket0 0x4836⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4, extendPacket0 0x12, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x16, extendPacket0 0x78⟩], [
      ⟨1, 2, extendPacket0 0x908⟩,
      ⟨1, 6, extendPacket0 0x4982⟩,
      ⟨2, 3, extendPacket0 0x60⟩,
      ⟨2, 4, extendPacket0 0x35⟩,
      ⟨2, 6, extendPacket0 0x4836⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3888


namespace Levine.ChartWalshPrice.SignedPivot4_3888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3888 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3888 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3888

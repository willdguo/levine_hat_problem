import Levine.ChartWalshData.SignedPivot4_2546Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2546


namespace Levine.ChartWalshPrice.SignedPivot4_2546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2546 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2546


namespace Levine.ChartWalshPrice.SignedPivot4_2546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2546 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x52, 0x74], 6, ![
    ⟨extendPacket0 0x51, extendPacket0 0x5041⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x5480⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x4822⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x2e14⟩,
    ⟨extendPacket0 0xf4, extendPacket0 0x5628⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3b, extendPacket0 0x7, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x9, extendPacket0 0xb, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x32, extendPacket0 0xc, extendPacket0 0x606⟩], [
      ⟨0, 2, extendPacket0 0x198f⟩,
      ⟨0, 3, extendPacket0 0x4e0d⟩,
      ⟨1, 2, extendPacket0 0x198f⟩,
      ⟨1, 3, extendPacket0 0xe86⟩,
      ⟨2, 3, extendPacket0 0x4387⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x18, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x4e, extendPacket0 0x1e, extendPacket0 0x6018⟩], [
      ⟨1, 2, extendPacket0 0x442d⟩,
      ⟨1, 3, extendPacket0 0x2110⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2690⟩,
      ⟨2, 4, extendPacket0 0x30c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2546


namespace Levine.ChartWalshPrice.SignedPivot4_2546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2546 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2546 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2546

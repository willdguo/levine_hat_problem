import Levine.ChartWalshData.SignedPivot5_3347Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3347

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3347


namespace Levine.ChartWalshPrice.SignedPivot5_3347

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3347 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3347


namespace Levine.ChartWalshPrice.SignedPivot5_3347

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3347 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x67, 0x1b8], 7, ![
    ⟨extendPacket0 0x151, extendPacket0 0x241⟩,
    ⟨extendPacket0 0x122, extendPacket0 0x3002⟩,
    ⟨extendPacket0 0x160, extendPacket0 0x5744⟩,
    ⟨extendPacket0 0x1b4, extendPacket0 0xc08⟩,
    ⟨extendPacket0 0x1f0, extendPacket0 0x7550⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x5d80⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x7420⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x5, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x42, extendPacket0 0x6, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x1b, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x10e3⟩,
      ⟨0, 2, extendPacket0 0x160f⟩,
      ⟨0, 3, extendPacket0 0x205⟩,
      ⟨0, 4, extendPacket0 0x205⟩,
      ⟨1, 2, extendPacket0 0x159e⟩,
      ⟨1, 3, extendPacket0 0x10b6⟩,
      ⟨1, 4, extendPacket0 0x10e3⟩,
      ⟨2, 3, extendPacket0 0x1122⟩,
      ⟨2, 4, extendPacket0 0x1122⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3347


namespace Levine.ChartWalshPrice.SignedPivot5_3347

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3347 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3347 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3347

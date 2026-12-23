import Levine.ChartWalshData.SignedPivot5_3165Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3165 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3165 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165


namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165


namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3165 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165


namespace Levine.ChartWalshPrice.SignedPivot5_3165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3165 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x132], 8, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x5001⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x7908⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6702⟩,
    ⟨extendPacket0 0x110, extendPacket0 0x2210⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x120⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x504⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x2240⟩], [
    ⟨16, [
      ⟨extendPacket0 0x85, extendPacket0 0x3, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x9b, extendPacket0 0xd, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x34, extendPacket0 0x22, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x48, extendPacket0 0x24, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0x26, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x2c, extendPacket0 0x8a2⟩], [
      ⟨0, 1, extendPacket0 0x1089⟩,
      ⟨0, 2, extendPacket0 0x1127⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x34d5⟩,
      ⟨1, 3, extendPacket0 0xbf4⟩,
      ⟨1, 5, extendPacket0 0x19af⟩,
      ⟨2, 3, extendPacket0 0x888⟩,
      ⟨2, 5, extendPacket0 0x926⟩,
      ⟨3, 5, extendPacket0 0x1ae⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x16, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩], [
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x2a80⟩,
      ⟨2, 3, extendPacket0 0x2d2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3165

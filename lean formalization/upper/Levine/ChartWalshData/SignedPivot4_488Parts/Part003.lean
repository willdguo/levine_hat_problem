import Levine.ChartWalshData.SignedPivot4_488Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 488 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 488 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 488 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 488 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x56, 0x3a], 6, ![
    ⟨extendPacket0 0xd9, extendPacket0 0x3881⟩,
    ⟨extendPacket0 0xba, extendPacket0 0x882⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7c84⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1150⟩,
    ⟨extendPacket0 0x6c, extendPacket0 0x4c8⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x6ee0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x63, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x58, extendPacket0 0x4, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x59, extendPacket0 0x9, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x3a, extendPacket0 0xa, extendPacket0 0x942⟩,
      ⟨extendPacket0 0x1, extendPacket0 0xd, extendPacket0 0x550⟩], [
      ⟨0, 1, extendPacket0 0x3817⟩,
      ⟨0, 2, extendPacket0 0x208a⟩,
      ⟨0, 3, extendPacket0 0x1105⟩,
      ⟨0, 4, extendPacket0 0x454⟩,
      ⟨1, 3, extendPacket0 0x1c7⟩,
      ⟨2, 3, extendPacket0 0x1551⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3b, extendPacket0 0x7, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x35, extendPacket0 0x19, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x56, extendPacket0 0x1a, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x1e, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0x827⟩,
      ⟨0, 2, extendPacket0 0x1439⟩,
      ⟨0, 3, extendPacket0 0x1105⟩,
      ⟨0, 4, extendPacket0 0xaf⟩,
      ⟨1, 2, extendPacket0 0x10ba⟩,
      ⟨1, 3, extendPacket0 0x11aa⟩,
      ⟨1, 4, extendPacket0 0xaf⟩,
      ⟨2, 3, extendPacket0 0x1551⟩,
      ⟨2, 4, extendPacket0 0x4fb⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488

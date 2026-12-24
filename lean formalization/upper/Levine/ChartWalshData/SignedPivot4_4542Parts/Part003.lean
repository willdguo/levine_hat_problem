import Levine.ChartWalshData.SignedPivot4_4542Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4542 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4542 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4542 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4542 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xf200b4, 0x8c0038], 6, ![
    ⟨extendPacket0 0x310031, extendPacket0 0x54015401⟩,
    ⟨extendPacket0 0xf40042, extendPacket0 0x6d286022⟩,
    ⟨extendPacket0 0x420040, extendPacket0 0x60220644⟩,
    ⟨extendPacket0 0x6000f4, extendPacket0 0x7046d28⟩,
    ⟨extendPacket0 0x500070, extendPacket0 0x6500710⟩,
    ⟨extendPacket0 0xa800a8, extendPacket0 0x6c806c80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x870003, extendPacket0 0x70013, extendPacket0 0x48033003⟩,
      ⟨extendPacket0 0x120001, extendPacket0 0x140015, extendPacket0 0x44225005⟩,
      ⟨extendPacket0 0x230084, extendPacket0 0x150018, extendPacket0 0x336018⟩,
      ⟨extendPacket0 0x860086, extendPacket0 0x1e001e, extendPacket0 0xc12001e⟩], [
      ⟨0, 1, extendPacket0 0x4925308b⟩,
      ⟨0, 2, extendPacket0 0x5417⟩,
      ⟨0, 3, extendPacket0 0x3184416⟩,
      ⟨0, 4, extendPacket0 0x429f0000⟩,
      ⟨1, 2, extendPacket0 0x4b7⟩,
      ⟨1, 3, extendPacket0 0x8a2250f⟩,
      ⟨1, 4, extendPacket0 0xd330118⟩,
      ⟨2, 3, extendPacket0 0x2a05af⟩,
      ⟨2, 4, extendPacket0 0x2a0118⟩,
      ⟨3, 4, extendPacket0 0x5910000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x220002, extendPacket0 0xc0006, extendPacket0 0x6064422⟩,
      ⟨extendPacket0 0x130087, extendPacket0 0xd000b, extendPacket0 0x303410a⟩,
      ⟨extendPacket0 0x10085, extendPacket0 0x19000d, extendPacket0 0x5050528⟩], [
      ⟨0, 1, extendPacket0 0x126002a⟩,
      ⟨0, 2, extendPacket0 0x4b70000⟩,
      ⟨0, 3, extendPacket0 0x10c4416⟩,
      ⟨0, 4, extendPacket0 0x6890000⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x5af⟩,
      ⟨2, 3, extendPacket0 0x10c0118⟩,
      ⟨3, 4, extendPacket0 0x10c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542

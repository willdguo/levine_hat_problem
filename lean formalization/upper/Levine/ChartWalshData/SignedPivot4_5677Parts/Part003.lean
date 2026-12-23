import Levine.ChartWalshData.SignedPivot4_5677Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5677 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5677 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x43, 0x65], 6, ![
    ⟨extendPacket0 0x41, extendPacket0 0x4151⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x14⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x5f48⟩,
    ⟨extendPacket0 0xf2, extendPacket0 0x5552⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2420⟩], [
    ⟨16, [
      ⟨extendPacket0 0x41, extendPacket0 0x1, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0xf5, extendPacket0 0x9, extendPacket0 0x618⟩,
      ⟨extendPacket0 0xf2, extendPacket0 0x10, extendPacket0 0x550⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x18, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x19, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x4436⟩,
      ⟨0, 3, extendPacket0 0x4b⟩,
      ⟨0, 4, extendPacket0 0x17⟩,
      ⟨1, 3, extendPacket0 0xf21⟩,
      ⟨1, 4, extendPacket0 0xc35⟩,
      ⟨3, 4, extendPacket0 0x5c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5677 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5677 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677

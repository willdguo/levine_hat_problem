import Levine.ChartWalshData.SignedPivot4_2467Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2467 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2467 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x36, 0x19], 6, ![
    ⟨extendPacket0 0x62, extendPacket0 0x6502⟩,
    ⟨extendPacket0 0xb1, extendPacket0 0x7d01⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2804⟩,
    ⟨extendPacket0 0x38, extendPacket0 0x7fd0⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x320⟩,
    ⟨extendPacket0 0xdc, extendPacket0 0x2cc8⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x6, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x38, extendPacket0 0x8, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x89, extendPacket0 0xa, extendPacket0 0x2d0⟩,
      ⟨extendPacket0 0x9, extendPacket0 0xe, extendPacket0 0x55⟩], [
      ⟨0, 1, extendPacket0 0x2404⟩,
      ⟨0, 2, extendPacket0 0x2c19⟩,
      ⟨0, 3, extendPacket0 0xf05⟩,
      ⟨0, 4, extendPacket0 0x718⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0x885⟩,
      ⟨1, 4, extendPacket0 0x718⟩,
      ⟨2, 3, extendPacket0 0x976⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467


namespace Levine.ChartWalshPrice.SignedPivot4_2467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2467 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2467 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2467

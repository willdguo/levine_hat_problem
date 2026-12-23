import Levine.ChartWalshData.SignedPivot4_241Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 241 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 241 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0x9c], 6, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x4421⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x6908⟩,
    ⟨extendPacket0 0xd2, extendPacket0 0x7422⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7ca4⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x330⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6dc0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x63, extendPacket0 0x5, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0xe, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0xc4, extendPacket0 0x12, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x15, extendPacket0 0x1111⟩], [
      ⟨0, 1, extendPacket0 0x4120⟩,
      ⟨0, 2, extendPacket0 0x204e⟩,
      ⟨0, 3, extendPacket0 0x4078⟩,
      ⟨0, 4, extendPacket0 0x37⟩,
      ⟨1, 2, extendPacket0 0x687a⟩,
      ⟨1, 3, extendPacket0 0x158⟩,
      ⟨1, 4, extendPacket0 0x6159⟩,
      ⟨2, 3, extendPacket0 0x87b⟩,
      ⟨2, 4, extendPacket0 0x1031⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x15, extendPacket0 0x3, extendPacket0 0x909⟩,
      ⟨extendPacket0 0xc7, extendPacket0 0x7, extendPacket0 0x909⟩], [
      ⟨0, 1, extendPacket0 0x6036⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x496c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 241 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 241 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241

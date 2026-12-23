import Levine.ChartWalshData.SignedPivot4_3948Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3948

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3948


namespace Levine.ChartWalshPrice.SignedPivot4_3948

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3948 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3948


namespace Levine.ChartWalshPrice.SignedPivot4_3948

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3948 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x9c], 7, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x4601⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x6ca4⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x1430⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x700⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x6cc0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x77, extendPacket0 0x17, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x7a, extendPacket0 0x1a, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x74, extendPacket0 0x24, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x79, extendPacket0 0x29, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x303⟩,
      ⟨0, 2, extendPacket0 0x4803⟩,
      ⟨0, 3, extendPacket0 0x337⟩,
      ⟨0, 4, extendPacket0 0x462f⟩,
      ⟨0, 5, extendPacket0 0x303⟩,
      ⟨1, 2, extendPacket0 0x4803⟩,
      ⟨1, 3, extendPacket0 0x557⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨2, 5, extendPacket0 0x2b01⟩,
      ⟨3, 4, extendPacket0 0x84c⟩,
      ⟨3, 5, extendPacket0 0x557⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0xb, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xd, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x6302⟩,
      ⟨0, 2, extendPacket0 0x6d1a⟩,
      ⟨1, 2, extendPacket0 0x404f⟩,
      ⟨1, 3, extendPacket0 0x3f3⟩,
      ⟨2, 3, extendPacket0 0xdeb⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3, extendPacket0 0x33, extendPacket0 0x2121⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x35, extendPacket0 0x2121⟩], [
      ⟨0, 1, extendPacket0 0x6655⟩,
      ⟨0, 2, extendPacket0 0x6655⟩,
      ⟨0, 5, extendPacket0 0x654⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x660⟩,
      ⟨1, 5, extendPacket0 0x234d⟩,
      ⟨2, 3, extendPacket0 0x563⟩,
      ⟨2, 5, extendPacket0 0x2b01⟩,
      ⟨3, 5, extendPacket0 0xe18⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3948


namespace Levine.ChartWalshPrice.SignedPivot4_3948

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3948 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3948 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3948

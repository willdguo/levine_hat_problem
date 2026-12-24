import Levine.ChartWalshData.SignedPivot4_2937Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2937

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2937


namespace Levine.ChartWalshPrice.SignedPivot4_2937

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2937 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2937


namespace Levine.ChartWalshPrice.SignedPivot4_2937

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2937 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1], 7, ![
    ⟨extendPacket0 0x72, extendPacket0 0x6512⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x6118⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6580⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x14⟩,
    ⟨extendPacket0 0x91, extendPacket0 0x4c41⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x1960⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa4, extendPacket0 0x2, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0xc8, extendPacket0 0x4, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x7, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xb4, extendPacket0 0xa, extendPacket0 0x210c⟩,
      ⟨extendPacket0 0xc6, extendPacket0 0xb, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x6001⟩,
      ⟨0, 2, extendPacket0 0x408b⟩,
      ⟨0, 3, extendPacket0 0x213e⟩,
      ⟨1, 2, extendPacket0 0x1aa⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe, extendPacket0 0xf, extendPacket0 0x4114⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x1a, extendPacket0 0x210c⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x22, extendPacket0 0x6018⟩], [
      ⟨0, 2, extendPacket0 0x4121⟩,
      ⟨0, 3, extendPacket0 0x61b5⟩,
      ⟨0, 4, extendPacket0 0x2120⟩,
      ⟨0, 5, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x1aa⟩,
      ⟨1, 4, extendPacket0 0x1e⟩,
      ⟨1, 5, extendPacket0 0x1e⟩,
      ⟨2, 3, extendPacket0 0x1e⟩,
      ⟨3, 4, extendPacket0 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x47, extendPacket0 0x13, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x15, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x45a2⟩,
      ⟨0, 2, extendPacket0 0x413f⟩,
      ⟨1, 2, extendPacket0 0x537⟩,
      ⟨1, 4, extendPacket0 0xa21⟩,
      ⟨2, 4, extendPacket0 0xa21⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2937


namespace Levine.ChartWalshPrice.SignedPivot4_2937

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2937 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2937 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2937

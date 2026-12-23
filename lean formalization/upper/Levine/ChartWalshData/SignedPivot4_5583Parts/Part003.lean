import Levine.ChartWalshData.SignedPivot4_5583Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5583 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5583 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5583 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5583 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xd100d7, 0x60099], 6, ![
    ⟨extendPacket0 0x560062, extendPacket0 0x140a6d02⟩,
    ⟨extendPacket0 0xc80011, extendPacket0 0x61805541⟩,
    ⟨extendPacket0 0x110020, extendPacket0 0x55410164⟩,
    ⟨extendPacket0 0x2000f4, extendPacket0 0x1646708⟩,
    ⟨extendPacket0 0xb000b0, extendPacket0 0x15701570⟩,
    ⟨extendPacket0 0xc000c8, extendPacket0 0x1e006180⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd70011, extendPacket0 0x1d0002, extendPacket0 0x5054141⟩,
      ⟨extendPacket0 0x1f0042, extendPacket0 0x1f0005, extendPacket0 0x4834444⟩,
      ⟨extendPacket0 0x870087, extendPacket0 0x25000b, extendPacket0 0x3030303⟩,
      ⟨extendPacket0 0x890006, extendPacket0 0x3e001d, extendPacket0 0x2850606⟩], [
      ⟨0, 1, extendPacket0 0x78661cb⟩,
      ⟨0, 2, extendPacket0 0x195453b⟩,
      ⟨0, 3, extendPacket0 0x6270584⟩,
      ⟨0, 4, extendPacket0 0x627042f⟩,
      ⟨0, 5, extendPacket0 0x6130000⟩,
      ⟨1, 2, extendPacket0 0x6460000⟩,
      ⟨1, 3, extendPacket0 0x5522d7⟩,
      ⟨1, 4, extendPacket0 0x1ca⟩,
      ⟨1, 5, extendPacket0 0x7860000⟩,
      ⟨2, 3, extendPacket0 0x1a103f6⟩,
      ⟨2, 4, extendPacket0 0x1a1044e⟩,
      ⟨3, 4, extendPacket0 0x3a3⟩,
      ⟨3, 5, extendPacket0 0x6270000⟩,
      ⟨4, 5, extendPacket0 0x6270000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4f0081, extendPacket0 0x270016, extendPacket0 0x4830055⟩,
      ⟨extendPacket0 0x410044, extendPacket0 0x3c0018, extendPacket0 0x5050078⟩,
      ⟨extendPacket0 0x17000d, extendPacket0 0x3d002e, extendPacket0 0x303002d⟩,
      ⟨extendPacket0 0xdf0081, extendPacket0 0x3f0016, extendPacket0 0x2850000⟩], [
      ⟨0, 1, extendPacket0 0x6132140⟩,
      ⟨0, 2, extendPacket0 0x19505d1⟩,
      ⟨0, 3, extendPacket0 0x6270000⟩,
      ⟨0, 4, extendPacket0 0x6270000⟩,
      ⟨1, 2, extendPacket0 0x646047a⟩,
      ⟨1, 3, extendPacket0 0x1f420df⟩,
      ⟨1, 4, extendPacket0 0x1a1019f⟩,
      ⟨1, 5, extendPacket0 0x613041b⟩,
      ⟨2, 3, extendPacket0 0x1a1019f⟩,
      ⟨2, 4, extendPacket0 0x1a10034⟩,
      ⟨2, 5, extendPacket0 0x34⟩,
      ⟨3, 4, extendPacket0 0x19f⟩,
      ⟨3, 5, extendPacket0 0x41b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583

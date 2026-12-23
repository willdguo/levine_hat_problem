import Levine.ChartWalshData.SignedPivot4_3368Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3368 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3368 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3368 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3368 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xf500a5, 0x990099], 6, ![
    ⟨extendPacket0 0xaa00aa, extendPacket0 0x38823882⟩,
    ⟨extendPacket0 0x110071, extendPacket0 0x55415221⟩,
    ⟨extendPacket0 0xc800a8, extendPacket0 0x59845ee4⟩,
    ⟨extendPacket0 0xb400d4, extendPacket0 0x59085e68⟩,
    ⟨extendPacket0 0x600040, extendPacket0 0x7600700⟩,
    ⟨extendPacket0 0x9000f0, extendPacket0 0x21102670⟩], [
    ⟨16, [
      ⟨extendPacket0 0x620071, extendPacket0 0x50002, extendPacket0 0x60061221⟩,
      ⟨extendPacket0 0x1e0002, extendPacket0 0x90005, extendPacket0 0x61802222⟩,
      ⟨extendPacket0 0xf000f, extendPacket0 0xb000b, extendPacket0 0x4830483⟩,
      ⟨extendPacket0 0x6000ea, extendPacket0 0x100011, extendPacket0 0x6603480⟩,
      ⟨extendPacket0 0x20071, extendPacket0 0x150002, extendPacket0 0x660000⟩,
      ⟨extendPacket0 0x130071, extendPacket0 0x170002, extendPacket0 0x3030000⟩], [
      ⟨0, 1, extendPacket0 0x440132f⟩,
      ⟨0, 2, extendPacket0 0x20122012⟩,
      ⟨0, 3, extendPacket0 0x20120086⟩,
      ⟨0, 4, extendPacket0 0x2202094⟩,
      ⟨1, 2, extendPacket0 0x408b00da⟩,
      ⟨1, 3, extendPacket0 0x45110061⟩,
      ⟨1, 4, extendPacket0 0x601160e⟩,
      ⟨2, 3, extendPacket0 0x521⟩,
      ⟨2, 4, extendPacket0 0x37c0601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368

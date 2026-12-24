import Levine.ChartWalshData.SignedPivot4_4233Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4233 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4233 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4233 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4233 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xd10036, 0xec00da], 6, ![
    ⟨extendPacket0 0xea0039, extendPacket0 0xa822b81⟩,
    ⟨extendPacket0 0x9400ea, extendPacket0 0x68280a82⟩,
    ⟨extendPacket0 0x390088, extendPacket0 0x2b816fc4⟩,
    ⟨extendPacket0 0x2800dc, extendPacket0 0x7ec015c8⟩,
    ⟨extendPacket0 0xc00048, extendPacket0 0x12247de0⟩,
    ⟨extendPacket0 0xb000b0, extendPacket0 0x11101110⟩], [
    ⟨16, [
      ⟨extendPacket0 0x28000f, extendPacket0 0x8000b, extendPacket0 0x66003003⟩,
      ⟨extendPacket0 0x110013, extendPacket0 0xc0017, extendPacket0 0x55003003⟩,
      ⟨extendPacket0 0x13000f, extendPacket0 0x15000b, extendPacket0 0x33000000⟩], [
      ⟨0, 1, extendPacket0 0x20650000⟩,
      ⟨0, 2, extendPacket0 0x23dc2049⟩,
      ⟨0, 3, extendPacket0 0x32992025⟩,
      ⟨0, 4, extendPacket0 0xa202049⟩,
      ⟨1, 2, extendPacket0 0x60c200c3⟩,
      ⟨1, 3, extendPacket0 0x20a60207⟩,
      ⟨1, 4, extendPacket0 0x280200c3⟩,
      ⟨2, 3, extendPacket0 0x5921253⟩,
      ⟨2, 4, extendPacket0 0x1d200c3⟩,
      ⟨3, 4, extendPacket0 0x10bb1054⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233

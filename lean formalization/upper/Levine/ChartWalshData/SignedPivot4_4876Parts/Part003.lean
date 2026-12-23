import Levine.ChartWalshData.SignedPivot4_4876Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4876 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4876 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4876 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4876 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x110034, 0xe200cb], 6, ![
    ⟨extendPacket0 0x640071, extendPacket0 0x7f385201⟩,
    ⟨extendPacket0 0x80042, extendPacket0 0x7f806062⟩,
    ⟨extendPacket0 0x7100c0, extendPacket0 0x52017604⟩,
    ⟨extendPacket0 0x220030, extendPacket0 0x67220150⟩,
    ⟨extendPacket0 0x6000d4, extendPacket0 0x7400e68⟩,
    ⟨extendPacket0 0xc00088, extendPacket0 0x76040f80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x40042, extendPacket0 0x110002, extendPacket0 0x48306060⟩,
      ⟨extendPacket0 0xc0003, extendPacket0 0x13000b, extendPacket0 0x3303003⟩,
      ⟨extendPacket0 0x110014, extendPacket0 0x140014, extendPacket0 0x41415028⟩,
      ⟨extendPacket0 0x190017, extendPacket0 0x16001f, extendPacket0 0xa41004b⟩], [
      ⟨0, 1, extendPacket0 0xa7512f8⟩,
      ⟨0, 2, extendPacket0 0x4b023003⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x1b00102f⟩,
      ⟨1, 2, extendPacket0 0x30542fa⟩,
      ⟨1, 3, extendPacket0 0x61e1⟩,
      ⟨1, 4, extendPacket0 0x94242fa⟩,
      ⟨1, 5, extendPacket0 0x31d⟩,
      ⟨2, 4, extendPacket0 0x13880000⟩,
      ⟨3, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8000a, extendPacket0 0x20026, extendPacket0 0x4b0008c4⟩,
      ⟨extendPacket0 0x150009, extendPacket0 0x5002d, extendPacket0 0x90908c4⟩,
      ⟨extendPacket0 0x1d000a, extendPacket0 0x70026, extendPacket0 0x42090000⟩], [
      ⟨0, 1, extendPacket0 0xa6d202c⟩,
      ⟨0, 2, extendPacket0 0x4ae22006⟩,
      ⟨0, 3, extendPacket0 0x1b0001ca⟩,
      ⟨0, 4, extendPacket0 0x8a2⟩,
      ⟨0, 5, extendPacket0 0x190⟩,
      ⟨1, 2, extendPacket0 0x305028d⟩,
      ⟨1, 3, extendPacket0 0x96801e0⟩,
      ⟨1, 4, extendPacket0 0xa05⟩,
      ⟨1, 5, extendPacket0 0x190⟩,
      ⟨2, 3, extendPacket0 0x1268028d⟩,
      ⟨3, 4, extendPacket0 0x8a2⟩,
      ⟨3, 5, extendPacket0 0x28d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876

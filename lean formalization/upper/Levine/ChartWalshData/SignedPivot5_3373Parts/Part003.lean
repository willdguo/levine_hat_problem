import Levine.ChartWalshData.SignedPivot5_3373Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3373


namespace Levine.ChartWalshPrice.SignedPivot5_3373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3373 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3373


namespace Levine.ChartWalshPrice.SignedPivot5_3373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3373 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0xd20115, 0x11500c8], 7, ![
    ⟨extendPacket0 0x9100e2, extendPacket0 0x71414302⟩,
    ⟨extendPacket0 0x80011, extendPacket0 0x7f805541⟩,
    ⟨extendPacket0 0x620020, extendPacket0 0x67020044⟩,
    ⟨extendPacket0 0x2000f4, extendPacket0 0x445d08⟩,
    ⟨extendPacket0 0x7400c0, extendPacket0 0x79082520⟩,
    ⟨extendPacket0 0xc00088, extendPacket0 0x25205b80⟩,
    ⟨extendPacket0 0x15001d0, extendPacket0 0x41106510⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80007, extendPacket0 0x2000b, extendPacket0 0x1e000303⟩,
      ⟨extendPacket0 0x420033, extendPacket0 0xc0013, extendPacket0 0x6060303⟩,
      ⟨extendPacket0 0x4a0007, extendPacket0 0xe000b, extendPacket0 0x18060000⟩], [
      ⟨0, 1, extendPacket0 0x37c0700⟩,
      ⟨0, 2, extendPacket0 0x13b00000⟩,
      ⟨0, 3, extendPacket0 0x11320282⟩,
      ⟨0, 4, extendPacket0 0x479b⟩,
      ⟨1, 2, extendPacket0 0xf130000⟩,
      ⟨1, 3, extendPacket0 0xf560933⟩,
      ⟨1, 4, extendPacket0 0x409b⟩,
      ⟨1, 5, extendPacket0 0xa0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3373


namespace Levine.ChartWalshPrice.SignedPivot5_3373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3373 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3373

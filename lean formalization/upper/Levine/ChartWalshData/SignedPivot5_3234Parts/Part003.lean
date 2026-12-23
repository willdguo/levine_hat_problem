import Levine.ChartWalshData.SignedPivot5_3234Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3234


namespace Levine.ChartWalshPrice.SignedPivot5_3234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3234 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3234


namespace Levine.ChartWalshPrice.SignedPivot5_3234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3234 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x52, 0x3d], 7, ![
    ⟨extendPacket0 0x179, extendPacket0 0x5981⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0x6a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x604⟩,
    ⟨extendPacket0 0x158, extendPacket0 0xc90⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x79c0⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x7420⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x96, extendPacket0 0xe, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x1a4, extendPacket0 0x1a, extendPacket0 0xc0c⟩], [
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 3, extendPacket0 0x10b8⟩,
      ⟨0, 4, extendPacket0 0x888⟩,
      ⟨1, 2, extendPacket0 0xeb8⟩,
      ⟨1, 3, extendPacket0 0xdb⟩,
      ⟨1, 4, extendPacket0 0x888⟩,
      ⟨2, 3, extendPacket0 0x2d7⟩,
      ⟨3, 4, extendPacket0 0x4e7⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3234


namespace Levine.ChartWalshPrice.SignedPivot5_3234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3234 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3234 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3234

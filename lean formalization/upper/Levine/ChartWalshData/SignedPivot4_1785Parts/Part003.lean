import Levine.ChartWalshData.SignedPivot4_1785Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1785

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1785


namespace Levine.ChartWalshPrice.SignedPivot4_1785

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1785 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1785


namespace Levine.ChartWalshPrice.SignedPivot4_1785

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1785 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x12, 0xa9], 6, ![
    ⟨extendPacket0 0xe4, extendPacket0 0x7708⟩,
    ⟨extendPacket0 0x61, extendPacket0 0x5005⟩,
    ⟨extendPacket0 0x52, extendPacket0 0x6342⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0xa50⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x520⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x7080⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb6, extendPacket0 0x5, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x16, extendPacket0 0xd, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0xe0, extendPacket0 0x18, extendPacket0 0x660⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x19, extendPacket0 0x78⟩], [
      ⟨0, 2, extendPacket0 0x428⟩,
      ⟨0, 3, extendPacket0 0x16e9⟩,
      ⟨0, 4, extendPacket0 0x428⟩,
      ⟨2, 3, extendPacket0 0x21a⟩,
      ⟨2, 4, extendPacket0 0x248⟩,
      ⟨3, 4, extendPacket0 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe4, extendPacket0 0x1, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x14, extendPacket0 0x6600⟩], [
      ⟨0, 2, extendPacket0 0x6331⟩,
      ⟨0, 4, extendPacket0 0x6503⟩,
      ⟨2, 4, extendPacket0 0x718⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1785


namespace Levine.ChartWalshPrice.SignedPivot4_1785

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1785 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1785 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1785

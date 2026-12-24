import Levine.ChartWalshData.SignedPivot4_3386Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3386 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3386 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x1b], 7, ![
    ⟨extendPacket0 0xf1, extendPacket0 0xa01⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7818⟩,
    ⟨extendPacket0 0x32, extendPacket0 0x6612⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7894⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x5820⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x700⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x5840⟩], [
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x2, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0xc3, extendPacket0 0x5, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x19, extendPacket0 0x2211⟩], [
      ⟨0, 1, extendPacket0 0x6b10⟩,
      ⟨0, 2, extendPacket0 0x303⟩,
      ⟨0, 3, extendPacket0 0x303⟩,
      ⟨0, 4, extendPacket0 0x303⟩,
      ⟨1, 2, extendPacket0 0x406e⟩,
      ⟨1, 3, extendPacket0 0x2010⟩,
      ⟨1, 4, extendPacket0 0x2010⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe7, extendPacket0 0x7, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x71, extendPacket0 0x11, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x1b, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1d, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x1072⟩,
      ⟨0, 2, extendPacket0 0x86d⟩,
      ⟨0, 3, extendPacket0 0x873⟩,
      ⟨0, 4, extendPacket0 0x1b02⟩,
      ⟨1, 2, extendPacket0 0x1e1e⟩,
      ⟨1, 3, extendPacket0 0x9a⟩,
      ⟨1, 4, extendPacket0 0x106c⟩,
      ⟨2, 3, extendPacket0 0x69b⟩,
      ⟨2, 4, extendPacket0 0x61f⟩,
      ⟨3, 4, extendPacket0 0x873⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xce, extendPacket0 0x1e, extendPacket0 0xc0c⟩,
      ⟨extendPacket0 0xcd, extendPacket0 0x2b, extendPacket0 0xc0c⟩], [
      ⟨0, 1, extendPacket0 0x1b1c⟩,
      ⟨0, 2, extendPacket0 0xb70⟩,
      ⟨0, 3, extendPacket0 0xb6e⟩,
      ⟨0, 4, extendPacket0 0x1b02⟩,
      ⟨0, 5, extendPacket0 0xe6c⟩,
      ⟨1, 2, extendPacket0 0x31d⟩,
      ⟨1, 3, extendPacket0 0x873⟩,
      ⟨1, 4, extendPacket0 0x1e⟩,
      ⟨1, 5, extendPacket0 0x1e⟩,
      ⟨2, 3, extendPacket0 0x31d⟩,
      ⟨2, 4, extendPacket0 0x601⟩,
      ⟨2, 5, extendPacket0 0x601⟩,
      ⟨3, 4, extendPacket0 0x1e⟩,
      ⟨3, 5, extendPacket0 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x28, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x2c, extendPacket0 0x1980⟩], [
      ⟨0, 1, extendPacket0 0xb70⟩,
      ⟨0, 2, extendPacket0 0xe6c⟩,
      ⟨0, 3, extendPacket0 0xb70⟩,
      ⟨0, 5, extendPacket0 0xe6c⟩,
      ⟨1, 2, extendPacket0 0x1371⟩,
      ⟨1, 3, extendPacket0 0x873⟩,
      ⟨1, 5, extendPacket0 0x873⟩,
      ⟨2, 3, extendPacket0 0x399⟩,
      ⟨2, 5, extendPacket0 0x31d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386


namespace Levine.ChartWalshPrice.SignedPivot4_3386

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3386 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3386 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3386

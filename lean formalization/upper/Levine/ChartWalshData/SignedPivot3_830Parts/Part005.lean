import Levine.ChartWalshData.SignedPivot3_830Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate1_0_ok : Section.Common.valid 3 830 exterior1 rate1_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior1_ok
    (by kernel_check_true : Section.Common.parallel 3 830 exterior1 rate1_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates1 : Section.Rates := [rate1_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates1_ok : rates1.all (Section.Common.valid 3 830 exterior1) = true := by
  unfold rates1
  refine Pivot.valid_cons rate1_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger1 : Section.Ledger 3 830 :=
  ⟨exterior1, rates1, planes1, ⟨exterior1_ok⟩, ⟨rates1_ok⟩, ⟨planes1_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x61, 0x1a], 5, ![
    ⟨extendPacket0 0x64, extendPacket0 0x7e18⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6012⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f94⟩,
    ⟨extendPacket0 0x59, extendPacket0 0x2f81⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x660⟩], [
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x4, extendPacket0 0x780⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x7, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x60, extendPacket0 0x10, extendPacket0 0x660⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x11, extendPacket0 0x78⟩], [
      ⟨0, 1, extendPacket0 0x223c⟩,
      ⟨0, 2, extendPacket0 0x71b⟩,
      ⟨0, 3, extendPacket0 0x2094⟩,
      ⟨0, 4, extendPacket0 0x67e⟩,
      ⟨1, 2, extendPacket0 0x328⟩,
      ⟨1, 3, extendPacket0 0x2094⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x16, extendPacket0 0x3, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x41, extendPacket0 0xc, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x12, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0x15, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x16, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0xa, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x723e⟩,
      ⟨0, 2, extendPacket0 0x5099⟩,
      ⟨0, 3, extendPacket0 0x7420⟩,
      ⟨0, 4, extendPacket0 0x423d⟩,
      ⟨1, 2, extendPacket0 0x2b6⟩,
      ⟨1, 3, extendPacket0 0x200f⟩,
      ⟨1, 4, extendPacket0 0x22d⟩,
      ⟨2, 3, extendPacket0 0x85⟩,
      ⟨2, 4, extendPacket0 0x2d6⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x4f, extendPacket0 0xb, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x25, extendPacket0 0xd, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x57, extendPacket0 0xf, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x76, extendPacket0 0x13, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0x5d, extendPacket0 0x19, extendPacket0 0x78⟩], [
      ⟨0, 1, extendPacket0 0x80d⟩,
      ⟨0, 2, extendPacket0 0x2aaa⟩,
      ⟨0, 3, extendPacket0 0x3aa6⟩,
      ⟨0, 4, extendPacket0 0x181f⟩,
      ⟨1, 2, extendPacket0 0x1e⟩,
      ⟨1, 3, extendPacket0 0x2011⟩,
      ⟨1, 4, extendPacket0 0x60⟩,
      ⟨2, 3, extendPacket0 0x233⟩,
      ⟨3, 4, extendPacket0 0x60⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830

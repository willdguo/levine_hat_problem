import Levine.ChartWalshData.SignedPivot4_543Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 543 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 543 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket0 0xe2, extendPacket0 0x7a46⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7848⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x6a80⟩,
    ⟨extendPacket0 0x51, extendPacket0 0x5c41⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1c10⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x1c20⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x2, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0x88, extendPacket0 0x4, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x6a, extendPacket0 0x5, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x4e, extendPacket0 0x7, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x75, extendPacket0 0xa, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0xd, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x11, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x7177⟩,
      ⟨0, 2, extendPacket0 0x13bf⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0xf0e⟩,
      ⟨1, 3, extendPacket0 0x25bb⟩,
      ⟨2, 3, extendPacket0 0x4b⟩,
      ⟨3, 4, extendPacket0 0xd8a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6, extendPacket0 0x13, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x21, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x8f6⟩,
      ⟨0, 3, extendPacket0 0x2af8⟩,
      ⟨0, 4, extendPacket0 0xf0e⟩,
      ⟨0, 5, extendPacket0 0xf0e⟩,
      ⟨1, 2, extendPacket0 0xa72⟩,
      ⟨1, 3, extendPacket0 0x25f0⟩,
      ⟨2, 3, extendPacket0 0xa72⟩,
      ⟨3, 4, extendPacket0 0xd8a⟩,
      ⟨3, 5, extendPacket0 0xd8a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 543 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 543 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543

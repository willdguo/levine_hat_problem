import Levine.ChartWalshData.SignedPivot4_2198Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2198


namespace Levine.ChartWalshPrice.SignedPivot4_2198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2198 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2198


namespace Levine.ChartWalshPrice.SignedPivot4_2198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2198 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xbf], 7, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x201⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6702⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x2884⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x5710⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x120⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x5740⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0x6, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x9, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x27, extendPacket0 0xf, extendPacket0 0x4b00⟩], [
      ⟨0, 1, extendPacket0 0x657c⟩,
      ⟨0, 2, extendPacket0 0x4d6⟩,
      ⟨1, 2, extendPacket0 0x22d1⟩,
      ⟨1, 3, extendPacket0 0x6b79⟩,
      ⟨2, 3, extendPacket0 0xad3⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x21, extendPacket0 0x11, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x43, extendPacket0 0x13, extendPacket0 0x2211⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x18, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x6655⟩,
      ⟨1, 2, extendPacket0 0x3a5⟩,
      ⟨1, 3, extendPacket0 0x66d9⟩,
      ⟨1, 4, extendPacket0 0x225d⟩,
      ⟨2, 4, extendPacket0 0x3a5⟩,
      ⟨3, 4, extendPacket0 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x45, extendPacket0 0xd, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x3f, extendPacket0 0x17, extendPacket0 0x2409⟩], [
      ⟨0, 1, extendPacket0 0x329⟩,
      ⟨0, 3, extendPacket0 0x25b⟩,
      ⟨0, 4, extendPacket0 0x329⟩,
      ⟨1, 2, extendPacket0 0x8c⟩,
      ⟨1, 3, extendPacket0 0x24d0⟩,
      ⟨1, 4, extendPacket0 0x601⟩,
      ⟨2, 3, extendPacket0 0x25b⟩,
      ⟨2, 4, extendPacket0 0x8c⟩,
      ⟨3, 4, extendPacket0 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2198


namespace Levine.ChartWalshPrice.SignedPivot4_2198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2198 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2198 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2198

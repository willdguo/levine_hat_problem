import Levine.ChartWalshData.SignedPivot4_731Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_731

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 731 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_731


namespace Levine.ChartWalshPrice.SignedPivot4_731

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 731 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x81, 0xbe], 6, ![
    ⟨extendPacket0 0x7a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x4c, extendPacket0 0x6c8⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f84⟩,
    ⟨extendPacket0 0x28, extendPacket0 0x7fd0⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x7ee0⟩,
    ⟨extendPacket0 0xf9, extendPacket0 0x3f81⟩], [
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x4, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x7, extendPacket0 0x6180⟩], [
      ⟨0, 1, extendPacket0 0xab5⟩,
      ⟨0, 2, extendPacket0 0x6329⟩,
      ⟨1, 2, extendPacket0 0x6923⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x28, extendPacket0 0x8, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xb, extendPacket0 0x6180⟩], [
      ⟨0, 1, extendPacket0 0xab5⟩,
      ⟨0, 2, extendPacket0 0x6329⟩,
      ⟨1, 2, extendPacket0 0x6923⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6, extendPacket0 0xf, extendPacket0 0x618⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x1a, extendPacket0 0x618⟩], [
      ⟨0, 1, extendPacket0 0x678⟩,
      ⟨0, 3, extendPacket0 0x78⟩,
      ⟨1, 2, extendPacket0 0xe88⟩,
      ⟨1, 4, extendPacket0 0xe88⟩,
      ⟨2, 3, extendPacket0 0x78⟩,
      ⟨2, 4, extendPacket0 0x1d2⟩,
      ⟨3, 4, extendPacket0 0x115⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_731


namespace Levine.ChartWalshPrice.SignedPivot4_731

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 731 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 731 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_731


namespace Levine.ChartWalshPrice.SignedPivot4_731

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 731 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_731

import Levine.ChartWalshData.SignedPivot4_1837Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1837

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1837


namespace Levine.ChartWalshPrice.SignedPivot4_1837

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1837 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1837


namespace Levine.ChartWalshPrice.SignedPivot4_1837

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1837 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x9e], 7, ![
    ⟨extendPacket0 0xd1, extendPacket0 0x4941⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6f02⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x6d08⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x1504⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x910⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x960⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x6a80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x41, extendPacket0 0x9, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0xd0, extendPacket0 0x18, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x19, extendPacket0 0x55⟩], [
      ⟨0, 3, extendPacket0 0x1d8e⟩,
      ⟨0, 4, extendPacket0 0x41d5⟩,
      ⟨1, 4, extendPacket0 0x4485⟩,
      ⟨3, 4, extendPacket0 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd1, extendPacket0 0x1, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x7, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x22, extendPacket0 0x4242⟩], [
      ⟨0, 1, extendPacket0 0x4607⟩,
      ⟨0, 2, extendPacket0 0x531⟩,
      ⟨0, 5, extendPacket0 0x15e⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 5, extendPacket0 0x4357⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x25, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x3b, extendPacket0 0x1111⟩], [
      ⟨0, 1, extendPacket0 0xa39⟩,
      ⟨0, 2, extendPacket0 0xdeb⟩,
      ⟨0, 3, extendPacket0 0x146b⟩,
      ⟨0, 4, extendPacket0 0x4851⟩,
      ⟨0, 5, extendPacket0 0x984⟩,
      ⟨0, 6, extendPacket0 0xb06⟩,
      ⟨1, 2, extendPacket0 0x3bd⟩,
      ⟨1, 4, extendPacket0 0x4485⟩,
      ⟨2, 3, extendPacket0 0x113b⟩,
      ⟨2, 4, extendPacket0 0x13f⟩,
      ⟨2, 5, extendPacket0 0x15e⟩,
      ⟨2, 6, extendPacket0 0xb06⟩,
      ⟨3, 4, extendPacket0 0xd8a⟩,
      ⟨3, 5, extendPacket0 0x115a⟩,
      ⟨4, 5, extendPacket0 0x15e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1837


namespace Levine.ChartWalshPrice.SignedPivot4_1837

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1837 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1837 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1837

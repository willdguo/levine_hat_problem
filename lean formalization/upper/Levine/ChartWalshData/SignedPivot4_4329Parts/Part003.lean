import Levine.ChartWalshData.SignedPivot4_4329Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4329 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4329 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x1a], 7, ![
    ⟨extendPacket0 0x39, extendPacket0 0x2b81⟩,
    ⟨extendPacket0 0xdc, extendPacket0 0x3b88⟩,
    ⟨extendPacket0 0xca, extendPacket0 0x2582⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x504⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x78, extendPacket0 0x7a90⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x3820⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd2, extendPacket0 0x2c, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x2e, extendPacket0 0x4092⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x39, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0xdd, extendPacket0 0x3b, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x13f5⟩,
      ⟨0, 2, extendPacket0 0x684⟩,
      ⟨0, 3, extendPacket0 0x5d2⟩,
      ⟨0, 4, extendPacket0 0x282⟩,
      ⟨0, 5, extendPacket0 0x41c4⟩,
      ⟨1, 2, extendPacket0 0x10a3⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨1, 4, extendPacket0 0x10a3⟩,
      ⟨1, 5, extendPacket0 0x4010⟩,
      ⟨2, 5, extendPacket0 0x41c4⟩,
      ⟨4, 5, extendPacket0 0x408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xdc, extendPacket0 0x2, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x7, extendPacket0 0x3480⟩], [
      ⟨0, 2, extendPacket0 0x2c04⟩,
      ⟨0, 5, extendPacket0 0x11ec⟩,
      ⟨2, 5, extendPacket0 0x3cd⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x11, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xea, extendPacket0 0x14, extendPacket0 0x2442⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x17, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x10a3⟩,
      ⟨0, 2, extendPacket0 0x276b⟩,
      ⟨0, 4, extendPacket0 0x1d4⟩,
      ⟨0, 5, extendPacket0 0x11ec⟩,
      ⟨1, 2, extendPacket0 0x406⟩,
      ⟨2, 4, extendPacket0 0x1d4⟩,
      ⟨2, 5, extendPacket0 0x3cd⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x41, extendPacket0 0x21, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x28, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x29, extendPacket0 0x4411⟩], [
      ⟨0, 3, extendPacket0 0x549⟩,
      ⟨0, 5, extendPacket0 0x5028⟩,
      ⟨1, 3, extendPacket0 0x10a3⟩,
      ⟨3, 5, extendPacket0 0x9b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4329 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4329 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329

import Levine.ChartWalshData.SignedPivot5_3370Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3370 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3370


namespace Levine.ChartWalshPrice.SignedPivot5_3370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3370 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1930141, 0x1f40062, 0xf80074], 6, ![
    ⟨extendPacket0 0x1b90008, extendPacket0 0x5ca17f80⟩,
    ⟨extendPacket0 0x12a0080, extendPacket0 0x4da22224⟩,
    ⟨extendPacket0 0x18800b2, extendPacket0 0x9a44412⟩,
    ⟨extendPacket0 0x1340061, extendPacket0 0x2c285431⟩,
    ⟨extendPacket0 0x900174, extendPacket0 0x22302d08⟩,
    ⟨extendPacket0 0x1e801e0, extendPacket0 0x8c07740⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1880032, extendPacket0 0x40006, extendPacket0 0x9242222⟩,
      ⟨extendPacket0 0x31003a, extendPacket0 0x50007, extendPacket0 0x500508a2⟩,
      ⟨extendPacket0 0x1340026, extendPacket0 0x80034, extendPacket0 0x28280a0a⟩,
      ⟨extendPacket0 0x1e002e, extendPacket0 0xa0035, extendPacket0 0x6180208a⟩,
      ⟨extendPacket0 0x2f0032, extendPacket0 0xf0006, extendPacket0 0x10890000⟩], [
      ⟨0, 1, extendPacket0 0x503d0ba1⟩,
      ⟨0, 2, extendPacket0 0x48b40000⟩,
      ⟨0, 3, extendPacket0 0x584d0000⟩,
      ⟨0, 4, extendPacket0 0x888⟩,
      ⟨0, 5, extendPacket0 0x2a80⟩,
      ⟨1, 2, extendPacket0 0x1390000⟩,
      ⟨1, 3, extendPacket0 0x21d90000⟩,
      ⟨1, 4, extendPacket0 0x23c0⟩,
      ⟨2, 3, extendPacket0 0xf80000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x30008, extendPacket0 0x130001, extendPacket0 0x22222a80⟩,
      ⟨extendPacket0 0x320014, extendPacket0 0x160032, extendPacket0 0x22222828⟩,
      ⟨extendPacket0 0x3001c, extendPacket0 0x130033, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x1060ba1⟩,
      ⟨0, 2, extendPacket0 0x5320000⟩,
      ⟨0, 3, extendPacket0 0x20e00000⟩,
      ⟨0, 4, extendPacket0 0x2e80888⟩,
      ⟨0, 5, extendPacket0 0x2a80⟩,
      ⟨1, 2, extendPacket0 0x40b0000⟩,
      ⟨1, 4, extendPacket0 0x23c0⟩,
      ⟨2, 3, extendPacket0 0x20e00000⟩,
      ⟨2, 4, extendPacket0 0x2e80000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3370


namespace Levine.ChartWalshPrice.SignedPivot5_3370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3370 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3370


namespace Levine.ChartWalshPrice.SignedPivot5_3370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3370 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3370

import Levine.ChartWalshData.SignedPivot4_4175Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4175 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4175 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x110021, 0x3a003a], 6, ![
    ⟨extendPacket0 0xac00dc, extendPacket0 0x1e981d88⟩,
    ⟨extendPacket0 0xca00ca, extendPacket0 0x3820382⟩,
    ⟨extendPacket0 0x310040, extendPacket0 0x54010244⟩,
    ⟨extendPacket0 0x280031, extendPacket0 0x7ec05401⟩,
    ⟨extendPacket0 0x680058, extendPacket0 0x7c847dd0⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x18201820⟩], [
    ⟨16, [
      ⟨extendPacket0 0x840067, extendPacket0 0x9000f, extendPacket0 0x6018004b⟩,
      ⟨extendPacket0 0x68000e, extendPacket0 0x100017, extendPacket0 0x7800208a⟩,
      ⟨extendPacket0 0x2c0069, extendPacket0 0x210018, extendPacket0 0x4b020c1⟩,
      ⟨extendPacket0 0xb10067, extendPacket0 0x24000f, extendPacket0 0xc210000⟩,
      ⟨extendPacket0 0x1d0067, extendPacket0 0x25000f, extendPacket0 0x10890000⟩], [
      ⟨0, 1, extendPacket0 0x685⟩,
      ⟨0, 2, extendPacket0 0xcef06d1⟩,
      ⟨0, 3, extendPacket0 0x649a0419⟩,
      ⟨0, 4, extendPacket0 0x1c822409⟩,
      ⟨0, 5, extendPacket0 0xc390000⟩,
      ⟨1, 3, extendPacket0 0x483⟩,
      ⟨1, 4, extendPacket0 0x2242⟩,
      ⟨2, 3, extendPacket0 0x44080419⟩,
      ⟨2, 4, extendPacket0 0x44082242⟩,
      ⟨2, 5, extendPacket0 0x14200000⟩,
      ⟨3, 4, extendPacket0 0x208a2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x660027, extendPacket0 0x3000b, extendPacket0 0x140a4209⟩,
      ⟨extendPacket0 0x280084, extendPacket0 0x80011, extendPacket0 0x34806018⟩,
      ⟨extendPacket0 0x190029, extendPacket0 0xc001c, extendPacket0 0x20c12211⟩,
      ⟨extendPacket0 0x170027, extendPacket0 0x1f000b, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x1420029c⟩,
      ⟨0, 2, extendPacket0 0x44d0483⟩,
      ⟨0, 3, extendPacket0 0x14ee408b⟩,
      ⟨0, 4, extendPacket0 0x6c9609b⟩,
      ⟨1, 2, extendPacket0 0x48302c8⟩,
      ⟨1, 3, extendPacket0 0xce428d⟩,
      ⟨1, 4, extendPacket0 0x48302c8⟩,
      ⟨2, 3, extendPacket0 0x208a064b⟩,
      ⟨2, 4, extendPacket0 0x4832010⟩,
      ⟨3, 4, extendPacket0 0x24a6055⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe0016, extendPacket0 0x130003, extendPacket0 0x1e1e00⟩,
      ⟨extendPacket0 0x260018, extendPacket0 0x1b0014, extendPacket0 0x1e1e00⟩], [
      ⟨0, 1, extendPacket0 0x1e84⟩,
      ⟨0, 2, extendPacket0 0x1c82⟩,
      ⟨0, 3, extendPacket0 0x180000⟩,
      ⟨0, 4, extendPacket0 0x1c82⟩,
      ⟨1, 2, extendPacket0 0x2c8⟩,
      ⟨1, 3, extendPacket0 0x4830000⟩,
      ⟨1, 4, extendPacket0 0x6c902c8⟩,
      ⟨3, 4, extendPacket0 0x2840000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4175 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4175 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4175 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175

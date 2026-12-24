import Levine.ChartWalshData.SignedPivot4_3934Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3934


namespace Levine.ChartWalshPrice.SignedPivot4_3934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3934 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3934


namespace Levine.ChartWalshPrice.SignedPivot4_3934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3934 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb8007c], 7, ![
    ⟨extendPacket0 0x7100b1, extendPacket0 0x53011401⟩,
    ⟨extendPacket0 0xe200e2, extendPacket0 0x21022102⟩,
    ⟨extendPacket0 0x3400f4, extendPacket0 0x78083f08⟩,
    ⟨extendPacket0 0x400080, extendPacket0 0x6244124⟩,
    ⟨extendPacket0 0x900050, extendPacket0 0x41300630⟩,
    ⟨extendPacket0 0xa00060, extendPacket0 0x41400640⟩,
    ⟨extendPacket0 0xc800c8, extendPacket0 0x38803880⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe10062, extendPacket0 0x11000a, extendPacket0 0x12216006⟩,
      ⟨extendPacket0 0xa100e1, extendPacket0 0x190011, extendPacket0 0x14141221⟩,
      ⟨extendPacket0 0x20002, extendPacket0 0x2a002a, extendPacket0 0x22442222⟩,
      ⟨extendPacket0 0x40001, extendPacket0 0x340039, extendPacket0 0x785005⟩,
      ⟨extendPacket0 0x1e0062, extendPacket0 0x46000a, extendPacket0 0x208a0000⟩,
      ⟨extendPacket0 0x1b0062, extendPacket0 0x4b000a, extendPacket0 0x4830000⟩], [
      ⟨0, 1, extendPacket0 0x30030000⟩,
      ⟨0, 2, extendPacket0 0x31500000⟩,
      ⟨0, 3, extendPacket0 0x205508d⟩,
      ⟨0, 4, extendPacket0 0x23114e4⟩,
      ⟨0, 5, extendPacket0 0x128c0601⟩,
      ⟨0, 6, extendPacket0 0x13df0000⟩,
      ⟨1, 2, extendPacket0 0x388b0000⟩,
      ⟨1, 3, extendPacket0 0x26bf4004⟩,
      ⟨1, 4, extendPacket0 0x21ed026c⟩,
      ⟨1, 5, extendPacket0 0x21d9208a⟩,
      ⟨1, 6, extendPacket0 0x29510000⟩,
      ⟨2, 3, extendPacket0 0x18010000⟩,
      ⟨2, 4, extendPacket0 0x20be1786⟩,
      ⟨2, 5, extendPacket0 0x11da1786⟩,
      ⟨2, 6, extendPacket0 0x10890000⟩,
      ⟨3, 4, extendPacket0 0x5574366⟩,
      ⟨3, 5, extendPacket0 0x167413e⟩,
      ⟨3, 6, extendPacket0 0xe890000⟩,
      ⟨4, 5, extendPacket0 0x1530000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa70016, extendPacket0 0x70006, extendPacket0 0xa0a0a0a⟩,
      ⟨extendPacket0 0x50003, extendPacket0 0xd0013, extendPacket0 0x9090303⟩,
      ⟨extendPacket0 0x30015, extendPacket0 0x130015, extendPacket0 0x3030909⟩], [
      ⟨0, 1, extendPacket0 0x2050557⟩,
      ⟨0, 2, extendPacket0 0x2050e89⟩,
      ⟨0, 3, extendPacket0 0x153013a⟩,
      ⟨0, 4, extendPacket0 0x20514e4⟩,
      ⟨1, 2, extendPacket0 0x9db0ddf⟩,
      ⟨1, 3, extendPacket0 0x2310000⟩,
      ⟨1, 4, extendPacket0 0x167010e⟩,
      ⟨2, 3, extendPacket0 0x8880000⟩,
      ⟨2, 4, extendPacket0 0x1f0e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x60014, extendPacket0 0x1e002c, extendPacket0 0x1e4848⟩,
      ⟨extendPacket0 0x70017, extendPacket0 0x27003f, extendPacket0 0x4b4848⟩,
      ⟨extendPacket0 0x10014, extendPacket0 0x39002c, extendPacket0 0x550000⟩], [
      ⟨0, 1, extendPacket0 0x228f0000⟩,
      ⟨0, 2, extendPacket0 0x21d90888⟩,
      ⟨0, 3, extendPacket0 0x10bd4030⟩,
      ⟨0, 4, extendPacket0 0x10bd14e4⟩,
      ⟨0, 5, extendPacket0 0x128c14d0⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x3564030⟩,
      ⟨1, 4, extendPacket0 0x153026c⟩,
      ⟨1, 5, extendPacket0 0x1530258⟩,
      ⟨2, 3, extendPacket0 0x10bd0000⟩,
      ⟨2, 4, extendPacket0 0x10bd1f0e⟩,
      ⟨2, 5, extendPacket0 0x11da1786⟩,
      ⟨3, 4, extendPacket0 0x410a⟩,
      ⟨3, 5, extendPacket0 0x356013a⟩,
      ⟨4, 5, extendPacket0 0x153026c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3934


namespace Levine.ChartWalshPrice.SignedPivot4_3934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3934 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3934 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3934

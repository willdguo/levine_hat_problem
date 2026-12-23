import Levine.ChartWalshData.SignedPivot4_534Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_534

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_534


namespace Levine.ChartWalshPrice.SignedPivot4_534

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 534 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_534


namespace Levine.ChartWalshPrice.SignedPivot4_534

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 534 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xd300d6], 7, ![
    ⟨extendPacket0 0xd10091, extendPacket0 0x48414141⟩,
    ⟨extendPacket0 0x2400f2, extendPacket0 0x78487b42⟩,
    ⟨extendPacket0 0x80008, extendPacket0 0x7f807f80⟩,
    ⟨extendPacket0 0xf20050, extendPacket0 0x7b420904⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x1d101d10⟩,
    ⟨extendPacket0 0x500064, extendPacket0 0x9047148⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0x1d201d20⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2c0032, extendPacket0 0x60012, extendPacket0 0x3482442⟩,
      ⟨extendPacket0 0x3500a3, extendPacket0 0x130013, extendPacket0 0x9092112⟩,
      ⟨extendPacket0 0x19003a, extendPacket0 0x150016, extendPacket0 0x8910942⟩,
      ⟨extendPacket0 0x3d00ab, extendPacket0 0x170017, extendPacket0 0x52800891⟩,
      ⟨extendPacket0 0x32000f, extendPacket0 0x180027, extendPacket0 0x42420483⟩,
      ⟨extendPacket0 0x160032, extendPacket0 0x1a0012, extendPacket0 0x12120000⟩], [
      ⟨0, 1, extendPacket0 0x408b3a04⟩,
      ⟨0, 2, extendPacket0 0x53050632⟩,
      ⟨0, 3, extendPacket0 0x48340000⟩,
      ⟨0, 4, extendPacket0 0x8f4004b⟩,
      ⟨0, 5, extendPacket0 0x1105⟩,
      ⟨1, 2, extendPacket0 0x1acc0000⟩,
      ⟨1, 3, extendPacket0 0x11470000⟩,
      ⟨1, 4, extendPacket0 0x1fd004b⟩,
      ⟨1, 5, extendPacket0 0x282⟩,
      ⟨2, 3, extendPacket0 0x9090000⟩,
      ⟨2, 4, extendPacket0 0xa3d04b0⟩,
      ⟨2, 5, extendPacket0 0x7c6⟩,
      ⟨3, 4, extendPacket0 0x1fd0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x240090, extendPacket0 0x20018, extendPacket0 0x78001414⟩,
      ⟨extendPacket0 0x80009, extendPacket0 0x4001d, extendPacket0 0x2d002850⟩,
      ⟨extendPacket0 0x110096, extendPacket0 0x110022, extendPacket0 0x55000a0a⟩,
      ⟨extendPacket0 0x240034, extendPacket0 0x20028, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0x240006, extendPacket0 0x2003a, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x483423fc⟩,
      ⟨0, 2, extendPacket0 0x1d480376⟩,
      ⟨0, 3, extendPacket0 0x942⟩,
      ⟨0, 4, extendPacket0 0x40c001f4⟩,
      ⟨1, 2, extendPacket0 0x21772d78⟩,
      ⟨1, 3, extendPacket0 0xa7f⟩,
      ⟨1, 4, extendPacket0 0x11473886⟩,
      ⟨1, 5, extendPacket0 0x38cd⟩,
      ⟨2, 4, extendPacket0 0x506033d⟩,
      ⟨2, 5, extendPacket0 0x544⟩,
      ⟨3, 5, extendPacket0 0x1bf⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x230091, extendPacket0 0x90001, extendPacket0 0x3034141⟩,
      ⟨extendPacket0 0x70008, extendPacket0 0xb0004, extendPacket0 0x3033300⟩,
      ⟨extendPacket0 0x2300a2, extendPacket0 0x9000a, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0x230033, extendPacket0 0x9000b, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x1805714f⟩,
      ⟨0, 2, extendPacket0 0x184e0000⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0xa76330d⟩,
      ⟨1, 3, extendPacket0 0x1b632f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b00aa, extendPacket0 0xd000e, extendPacket0 0x4830186⟩,
      ⟨extendPacket0 0xf003b, extendPacket0 0xf000f, extendPacket0 0x4830483⟩,
      ⟨extendPacket0 0x2b0001, extendPacket0 0xd0019, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x180501bf⟩,
      ⟨0, 2, extendPacket0 0x184e04fb⟩,
      ⟨0, 3, extendPacket0 0x1f4⟩,
      ⟨0, 4, extendPacket0 0x50f⟩,
      ⟨1, 2, extendPacket0 0xdf20544⟩,
      ⟨1, 3, extendPacket0 0x1b601f4⟩,
      ⟨2, 3, extendPacket0 0x50f⟩,
      ⟨2, 4, extendPacket0 0x50f⟩,
      ⟨3, 4, extendPacket0 0x50f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_534


namespace Levine.ChartWalshPrice.SignedPivot4_534

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 534 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 534 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_534

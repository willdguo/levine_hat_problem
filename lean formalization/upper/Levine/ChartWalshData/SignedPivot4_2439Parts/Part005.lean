import Levine.ChartWalshData.SignedPivot4_2439Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2439 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2439 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x62, 0x1c], 6, ![
    ⟨extendPacket0 0x79, extendPacket0 0x2981⟩,
    ⟨extendPacket0 0xec, extendPacket0 0x3498⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f94⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x5602⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x340⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x3020⟩], [
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x4, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x4e, extendPacket0 0xa, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x37, extendPacket0 0xb, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0xf, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x315a⟩,
      ⟨0, 2, extendPacket0 0x21f9⟩,
      ⟨0, 3, extendPacket0 0x232e⟩,
      ⟨1, 2, extendPacket0 0x648⟩,
      ⟨1, 3, extendPacket0 0x1420⟩,
      ⟨2, 3, extendPacket0 0x648⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1, extendPacket0 0x15, extendPacket0 0x4114⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x1a, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0xda, extendPacket0 0x1c, extendPacket0 0xa14⟩,
      ⟨extendPacket0 0x36, extendPacket0 0x1e, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0x894⟩,
      ⟨0, 2, extendPacket0 0x41ce⟩,
      ⟨0, 3, extendPacket0 0x1c8⟩,
      ⟨1, 2, extendPacket0 0x4388⟩,
      ⟨1, 3, extendPacket0 0x91⟩,
      ⟨2, 3, extendPacket0 0x4006⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xdb, extendPacket0 0x9, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x11, extendPacket0 0x2a80⟩], [
      ⟨0, 1, extendPacket0 0x1d4⟩,
      ⟨0, 2, extendPacket0 0x392⟩,
      ⟨0, 3, extendPacket0 0x2828⟩,
      ⟨0, 4, extendPacket0 0x2ba6⟩,
      ⟨1, 2, extendPacket0 0x780⟩,
      ⟨1, 3, extendPacket0 0x6c5⟩,
      ⟨2, 3, extendPacket0 0x648⟩,
      ⟨2, 4, extendPacket0 0x303⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2439 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2439 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2439 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439

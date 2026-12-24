import Levine.ChartWalshData.SignedPivot4_2664Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2664 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2664 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x32003200320032, 0x5800650064006c], 6, ![
    ⟨extendPacket0 0xf100b100f100f1, extendPacket0 0x7a017c017a017a01⟩,
    ⟨extendPacket0 0x74000800080034, extendPacket0 0x7e287f807f807828⟩,
    ⟨extendPacket0 0x22006200620062, extendPacket0 0x6622602260226022⟩,
    ⟨extendPacket0 0x70003400340070, extendPacket0 0x650782878280650⟩,
    ⟨extendPacket0 0x48007000700048, extendPacket0 0x7980065006507980⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0x2904290429042904⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3c003c003c0034, extendPacket0 0x12000a000a0002, extendPacket0 0x2a8078007802828⟩,
      ⟨extendPacket0 0x1e004400440012, extendPacket0 0x1600180018000c, extendPacket0 0x208a181818182222⟩,
      ⟨extendPacket0 0x38004c004c0026, extendPacket0 0x18001a001a000e, extendPacket0 0x2a80019801980a0a⟩,
      ⟨extendPacket0 0x1a002600260034, extendPacket0 0x1c001c001c0002, extendPacket0 0x8a21e001e000000⟩], [
      ⟨0, 1, extendPacket0 0x26a4270a270a22b4⟩,
      ⟨0, 2, extendPacket0 0x2828180418042828⟩,
      ⟨0, 3, extendPacket0 0x268e000000002802⟩,
      ⟨0, 4, extendPacket0 0xe8c0e8c0000⟩,
      ⟨0, 5, extendPacket0 0x618061800000⟩,
      ⟨1, 2, extendPacket0 0x2a27202720002a⟩,
      ⟨1, 3, extendPacket0 0x2a002a002a⟩,
      ⟨1, 4, extendPacket0 0xb990d990000⟩,
      ⟨2, 3, extendPacket0 0x2a000000000000⟩,
      ⟨2, 5, extendPacket0 0x618061800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22000800080044, extendPacket0 0x400020002000a, extendPacket0 0x22222a802a802828⟩,
      ⟨extendPacket0 0x400120012002a, extendPacket0 0xa001400140014, extendPacket0 0x28282222222208a2⟩,
      ⟨extendPacket0 0x26001a001a001e, extendPacket0 0xe001600160016, extendPacket0 0xa0a08a208a2208a⟩], [
      ⟨0, 1, extendPacket0 0x26a4270a270a0000⟩,
      ⟨0, 2, extendPacket0 0x28280c1c0a1c0000⟩,
      ⟨0, 3, extendPacket0 0x268e000000002802⟩,
      ⟨0, 4, extendPacket0 0x268e268e0000⟩,
      ⟨0, 5, extendPacket0 0x618061800000⟩,
      ⟨1, 2, extendPacket0 0x2a07af01ae002a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0xe8c088d088d⟩,
      ⟨2, 3, extendPacket0 0x2a000000000000⟩,
      ⟨2, 4, extendPacket0 0x2828⟩,
      ⟨2, 5, extendPacket0 0x618061800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2664 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2664 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664

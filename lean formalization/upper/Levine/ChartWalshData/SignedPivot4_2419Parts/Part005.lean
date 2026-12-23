import Levine.ChartWalshData.SignedPivot4_2419Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2419 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2419


namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2419 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x2d0011], 7, ![
    ⟨extendPacket0 0xaa00a2, extendPacket0 0x1827e02⟩,
    ⟨extendPacket0 0x7100e4, extendPacket0 0x56016318⟩,
    ⟨extendPacket0 0xb40008, extendPacket0 0x60087f80⟩,
    ⟨extendPacket0 0x400071, extendPacket0 0x3045601⟩,
    ⟨extendPacket0 0x500040, extendPacket0 0x3100304⟩,
    ⟨extendPacket0 0x680060, extendPacket0 0x7cc00340⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x18201820⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3f0046, extendPacket0 0x170003, extendPacket0 0x483140a⟩,
      ⟨extendPacket0 0xba004e, extendPacket0 0x190007, extendPacket0 0x186208a⟩,
      ⟨extendPacket0 0xa4003f, extendPacket0 0x1c000f, extendPacket0 0x60183480⟩,
      ⟨extendPacket0 0xe0046, extendPacket0 0x1d0003, extendPacket0 0x1e0000⟩,
      ⟨extendPacket0 0x470046, extendPacket0 0x2f0003, extendPacket0 0x48030000⟩,
      ⟨extendPacket0 0x380046, extendPacket0 0x300003, extendPacket0 0x2d000000⟩], [
      ⟨0, 1, extendPacket0 0x780⟩,
      ⟨0, 2, extendPacket0 0x415f1723⟩,
      ⟨0, 3, extendPacket0 0x3031420⟩,
      ⟨0, 4, extendPacket0 0x2d70000⟩,
      ⟨0, 5, extendPacket0 0xd370000⟩,
      ⟨1, 2, extendPacket0 0x6440064c⟩,
      ⟨1, 3, extendPacket0 0x40492146⟩,
      ⟨1, 4, extendPacket0 0x40490000⟩,
      ⟨1, 5, extendPacket0 0x2cab0000⟩,
      ⟨2, 3, extendPacket0 0x611701cc⟩,
      ⟨2, 5, extendPacket0 0x68a30000⟩,
      ⟨3, 5, extendPacket0 0x8a20000⟩,
      ⟨4, 5, extendPacket0 0x8a20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x310048, extendPacket0 0xa0014, extendPacket0 0x55007800⟩,
      ⟨extendPacket0 0x2f0031, extendPacket0 0xf0018, extendPacket0 0x4835005⟩,
      ⟨extendPacket0 0x210039, extendPacket0 0x12001c, extendPacket0 0x11112805⟩,
      ⟨extendPacket0 0x4e0048, extendPacket0 0x150014, extendPacket0 0x40920000⟩], [
      ⟨0, 1, extendPacket0 0x470b0780⟩,
      ⟨0, 2, extendPacket0 0x5028⟩,
      ⟨0, 3, extendPacket0 0xc27800⟩,
      ⟨0, 4, extendPacket0 0x2d70780⟩,
      ⟨1, 2, extendPacket0 0x66550303⟩,
      ⟨1, 3, extendPacket0 0x532b0780⟩,
      ⟨1, 4, extendPacket0 0x523d0303⟩,
      ⟨1, 5, extendPacket0 0x208a0000⟩,
      ⟨2, 3, extendPacket0 0x3030303⟩,
      ⟨2, 4, extendPacket0 0x116054f⟩,
      ⟨3, 4, extendPacket0 0x3030000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x490026, extendPacket0 0x320023, extendPacket0 0x20c1140a⟩,
      ⟨extendPacket0 0x26002e, extendPacket0 0x350027, extendPacket0 0xa0a410a⟩,
      ⟨extendPacket0 0x90011, extendPacket0 0x3a0028, extendPacket0 0x2a805500⟩,
      ⟨extendPacket0 0x170026, extendPacket0 0x3f0023, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x3035664⟩,
      ⟨0, 2, extendPacket0 0x4147⟩,
      ⟨0, 3, extendPacket0 0xc25664⟩,
      ⟨0, 5, extendPacket0 0x8600000⟩,
      ⟨1, 2, extendPacket0 0x225d054f⟩,
      ⟨1, 3, extendPacket0 0x3030780⟩,
      ⟨1, 5, extendPacket0 0x28280000⟩,
      ⟨2, 3, extendPacket0 0x20480000⟩,
      ⟨2, 5, extendPacket0 0x8600000⟩,
      ⟨3, 5, extendPacket0 0x8600000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e0008, extendPacket0 0x50004, extendPacket0 0x410a4b00⟩,
      ⟨extendPacket0 0x70037, extendPacket0 0x27000b, extendPacket0 0x4b004b00⟩,
      ⟨extendPacket0 0x360008, extendPacket0 0x2d0004, extendPacket0 0xa0a0000⟩], [
      ⟨0, 1, extendPacket0 0x49e5⟩,
      ⟨0, 2, extendPacket0 0x1d44829⟩,
      ⟨0, 3, extendPacket0 0xc26a6c⟩,
      ⟨0, 5, extendPacket0 0x1160000⟩,
      ⟨1, 2, extendPacket0 0x62140303⟩,
      ⟨1, 3, extendPacket0 0x434a2146⟩,
      ⟨1, 5, extendPacket0 0x28280000⟩,
      ⟨2, 3, extendPacket0 0x434a0000⟩,
      ⟨2, 5, extendPacket0 0x408b0000⟩,
      ⟨3, 5, extendPacket0 0x8a20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190006, extendPacket0 0x220013, extendPacket0 0x2a80001e⟩,
      ⟨extendPacket0 0x28000e, extendPacket0 0x280017, extendPacket0 0x2a80001e⟩], [
      ⟨0, 1, extendPacket0 0x1d40000⟩,
      ⟨0, 2, extendPacket0 0x303⟩,
      ⟨0, 4, extendPacket0 0x780⟩,
      ⟨1, 2, extendPacket0 0x31b⟩,
      ⟨1, 3, extendPacket0 0x434a0000⟩,
      ⟨1, 4, extendPacket0 0x303⟩,
      ⟨1, 5, extendPacket0 0x28280000⟩,
      ⟨2, 3, extendPacket0 0x60010000⟩,
      ⟨2, 4, extendPacket0 0x54f⟩,
      ⟨3, 5, extendPacket0 0x8a20000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2419


namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2419 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2419 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2419


namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2419 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2419

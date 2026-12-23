import Levine.ChartWalshData.SignedPivot4_2323Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2323


namespace Levine.ChartWalshPrice.SignedPivot4_2323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2323 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2323


namespace Levine.ChartWalshPrice.SignedPivot4_2323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2323 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x6e001e], 7, ![
    ⟨extendPacket0 0xf100f9, extendPacket0 0x3e014181⟩,
    ⟨extendPacket0 0xa200aa, extendPacket0 0xc027382⟩,
    ⟨extendPacket0 0xb400b4, extendPacket0 0x12081208⟩,
    ⟨extendPacket0 0xc800c0, extendPacket0 0x14846b04⟩,
    ⟨extendPacket0 0xd800d8, extendPacket0 0x14901490⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x6a206a20⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0x6b406b40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x45006a, extendPacket0 0x5000a, extendPacket0 0x24091806⟩,
      ⟨extendPacket0 0x16006c, extendPacket0 0x60014, extendPacket0 0xa0a0618⟩,
      ⟨extendPacket0 0x390018, extendPacket0 0x90018, extendPacket0 0x2a801e00⟩,
      ⟨extendPacket0 0x2f0006, extendPacket0 0xf001e, extendPacket0 0x483001e⟩], [
      ⟨0, 1, extendPacket0 0x8630000⟩,
      ⟨0, 2, extendPacket0 0x2e7c01d4⟩,
      ⟨0, 3, extendPacket0 0x2a6b0000⟩,
      ⟨1, 2, extendPacket0 0x269026e⟩,
      ⟨1, 3, extendPacket0 0x4831a10⟩,
      ⟨1, 4, extendPacket0 0x101a⟩,
      ⟨2, 3, extendPacket0 0x483115d⟩,
      ⟨2, 4, extendPacket0 0x483⟩,
      ⟨3, 4, extendPacket0 0xc74⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6a001e, extendPacket0 0xa0006, extendPacket0 0x18066180⟩,
      ⟨extendPacket0 0x6c0039, extendPacket0 0x140009, extendPacket0 0x6182a80⟩,
      ⟨extendPacket0 0xb20027, extendPacket0 0x1a000f, extendPacket0 0xc124b00⟩,
      ⟨extendPacket0 0xa4001e, extendPacket0 0x1c0006, extendPacket0 0x120c0000⟩], [
      ⟨0, 1, extendPacket0 0x23dc⟩,
      ⟨0, 3, extendPacket0 0x12e0429a⟩,
      ⟨0, 4, extendPacket0 0x18ea0000⟩,
      ⟨1, 2, extendPacket0 0x20f5⟩,
      ⟨1, 3, extendPacket0 0x101d3b31⟩,
      ⟨1, 4, extendPacket0 0x4170000⟩,
      ⟨2, 3, extendPacket0 0x149e1a10⟩,
      ⟨2, 4, extendPacket0 0x940000⟩,
      ⟨3, 4, extendPacket0 0x4170000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x530053, extendPacket0 0x30003, extendPacket0 0x30033003⟩,
      ⟨extendPacket0 0x3f003f, extendPacket0 0x170017, extendPacket0 0x30033003⟩], [
      ⟨0, 1, extendPacket0 0x13a0⟩,
      ⟨0, 2, extendPacket0 0x20610147⟩,
      ⟨0, 3, extendPacket0 0x1e0003ba⟩,
      ⟨0, 4, extendPacket0 0x346b1089⟩,
      ⟨1, 2, extendPacket0 0x4173212⟩,
      ⟨1, 3, extendPacket0 0xce013a0⟩,
      ⟨1, 4, extendPacket0 0x48330ef⟩,
      ⟨2, 3, extendPacket0 0x16631333⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2323


namespace Levine.ChartWalshPrice.SignedPivot4_2323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2323 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2323 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2323

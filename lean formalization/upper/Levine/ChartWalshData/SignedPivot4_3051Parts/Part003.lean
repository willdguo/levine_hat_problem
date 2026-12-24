import Levine.ChartWalshData.SignedPivot4_3051Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3051 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3051 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3051 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3051 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xd100d1006500a4, 0xfc00fc00f90038], 6, ![
    ⟨extendPacket0 0xea00ea00ea0019, extendPacket0 0x1f821f821f822ac1⟩,
    ⟨extendPacket0 0x9c009c003900ea, extendPacket0 0x2c802c82aa11f82⟩,
    ⟨extendPacket0 0x190019008800a8, extendPacket0 0x2ac12ac17aa47ac4⟩,
    ⟨extendPacket0 0x28002800bc009c, extendPacket0 0x7fe07fe002a802c8⟩,
    ⟨extendPacket0 0xc000c000600040, extendPacket0 0x604060403400320⟩,
    ⟨extendPacket0 0xb800b8009000b0, extendPacket0 0x7ad07ad005300550⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19001900020019, extendPacket0 0x4000400150001, extendPacket0 0xa410a41066020c1⟩,
      ⟨extendPacket0 0x28002800dc002d, extendPacket0 0x800080018000d, extendPacket0 0x6180618001e00285⟩,
      ⟨extendPacket0 0xc200c200180002, extendPacket0 0x9000900240016, extendPacket0 0x6060606007802244⟩,
      ⟨extendPacket0 0xc000c00020019, extendPacket0 0x2a002a00150001, extendPacket0 0x2a802a800000000⟩,
      ⟨extendPacket0 0x15001500020019, extendPacket0 0x2e002e00150001, extendPacket0 0x909090900000000⟩], [
      ⟨0, 1, extendPacket0 0xa750a7503202318⟩,
      ⟨0, 2, extendPacket0 0x323c323c000020d7⟩,
      ⟨0, 3, extendPacket0 0x4a3c4a3c00000aa7⟩,
      ⟨0, 4, extendPacket0 0x5402318⟩,
      ⟨0, 5, extendPacket0 0xa0c0a0c07800000⟩,
      ⟨1, 2, extendPacket0 0x79007900b2005d⟩,
      ⟨1, 3, extendPacket0 0x122012200b20000⟩,
      ⟨1, 4, extendPacket0 0x3920000⟩,
      ⟨1, 5, extendPacket0 0xc200c200000000⟩,
      ⟨2, 3, extendPacket0 0x15b015b00000807⟩,
      ⟨2, 4, extendPacket0 0x152005d⟩,
      ⟨2, 5, extendPacket0 0x104b104b00000000⟩,
      ⟨3, 4, extendPacket0 0x1520000⟩,
      ⟨3, 5, extendPacket0 0x122012200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x20002000d001b, extendPacket0 0x190019000e0017, extendPacket0 0x2442244210890483⟩,
      ⟨extendPacket0 0x1b001b000f002f, extendPacket0 0x1d001d001b001b, extendPacket0 0x483048334800483⟩,
      ⟨extendPacket0 0xe000e0015001b, extendPacket0 0x330033002a0017, extendPacket0 0x208a208a24090000⟩,
      ⟨extendPacket0 0x170017000d001b, extendPacket0 0x370037000e0017, extendPacket0 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket0 0x8f108f1308c10d4⟩,
      ⟨0, 2, extendPacket0 0x15f415f410891089⟩,
      ⟨0, 3, extendPacket0 0x8b50807⟩,
      ⟨0, 4, extendPacket0 0x14140000⟩,
      ⟨0, 5, extendPacket0 0x4a00000⟩,
      ⟨1, 2, extendPacket0 0x287b287b103b0412⟩,
      ⟨1, 3, extendPacket0 0xc200c200b20cc7⟩,
      ⟨1, 4, extendPacket0 0x208a0000⟩,
      ⟨1, 5, extendPacket0 0xc200c220050000⟩,
      ⟨2, 3, extendPacket0 0x21132113083a0000⟩,
      ⟨2, 5, extendPacket0 0x3003300300000000⟩,
      ⟨3, 5, extendPacket0 0x8f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051

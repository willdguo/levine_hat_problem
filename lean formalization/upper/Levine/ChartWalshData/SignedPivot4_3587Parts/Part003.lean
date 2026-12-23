import Levine.ChartWalshData.SignedPivot4_3587Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3587 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3587 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x340034003400310034003600370036, 0x3a003a003a000e004a004800390038], 6, ![
    ⟨extendPacket0 0x7100710071004a00f900f9002a0071, extendPacket0 0x54015401540118c24181418119825401⟩,
    ⟨extendPacket0 0x4a004a004a00bc00c200a20011002a, extendPacket0 0x18c218c218c26d880d420c0255411982⟩,
    ⟨extendPacket0 0x4000400040001100c800c800400040, extendPacket0 0x12401240124554114a414a401240124⟩,
    ⟨extendPacket0 0x300030003000300030003000300030, extendPacket0 0x700070007000700070007000700070⟩,
    ⟨extendPacket0 0xdc00dc00dc004000dc00dc00dc00dc, extendPacket0 0x6cc86cc86cc801246cc86cc86cc86cc8⟩,
    ⟨extendPacket0 0x800080008000800080008000800080, extendPacket0 0x6a006a006a006a006a006a006a006a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa000a000a0011000a006a006a006a, extendPacket0 0x60006000600040006000600050006, extendPacket0 0x66006600664141018610a408a208a2⟩,
      ⟨extendPacket0 0xb000b000b006b000b006b001a001a, extendPacket0 0xb000b000b000d000b000b0009000a, extendPacket0 0x4830483048340a1048304b008a208a2⟩,
      ⟨extendPacket0 0x5c005c005c000a00010001006a006a, extendPacket0 0x30003000300011000d000d00050006, extendPacket0 0x4c804c804c801e00505141400000000⟩,
      ⟨extendPacket0 0x6d006d006d0011000a006a006a006a, extendPacket0 0x350035003500040006000600050006, extendPacket0 0x2d002d002d00000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4830483048343040103000000000000⟩,
      ⟨0, 2, extendPacket0 0x103710371037010d008d52b41a830000⟩,
      ⟨0, 3, extendPacket0 0x4090409040900ed000000000b870000⟩,
      ⟨0, 4, extendPacket0 0x4090409040901390000000000000000⟩,
      ⟨0, 5, extendPacket0 0x4090409040900000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x10371037103701d4040e1e34105a0a0a⟩,
      ⟨1, 3, extendPacket0 0x8a008a008a43630103003400000b86⟩,
      ⟨1, 4, extendPacket0 0xd000d000d001b30000000000000000⟩,
      ⟨1, 5, extendPacket0 0xd000d000d000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x67008d10bd016a016a⟩,
      ⟨2, 4, extendPacket0 0x6e006e006e000000004803000000d2⟩,
      ⟨2, 5, extendPacket0 0x340034003400000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x16a0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3587 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3587 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587

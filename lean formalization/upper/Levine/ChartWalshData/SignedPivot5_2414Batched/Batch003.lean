import Levine.ChartWalshData.SignedPivot5_2414Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2414 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2414 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2414 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0x340034003401e4015400e4013401e3, 0x6800b901a80134], 3, ![
    ⟨extendPacket1 0x10001000100010001000200010003, extendPacket1 0x55555555555555555555666655553333⟩,
    ⟨extendPacket1 0x200020002000200140009002c01b6, extendPacket1 0x6666666666666666787c2ad507a8426a⟩,
    ⟨extendPacket1 0x800080008000800280011004000c8, extendPacket1 0x7f807f807f807f807fd05551013066a0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x300030003000300010013002c0003, extendPacket1 0x30003000300030001000500020001, extendPacket1 0x30033003300333005500112202a80330⟩,
      ⟨extendPacket1 0x80008000800090015001a002d017d, extendPacket1 0x40004000400050003000700030007, extendPacket1 0x6600660066002a802d00112202a80330⟩,
      ⟨extendPacket1 0x900090009000a00280013002c0003, extendPacket1 0x50005000500060004000500020001, extendPacket1 0x2d002d002d011227800000000000000⟩,
      ⟨extendPacket1 0xa000a000a000b00010013002c0003, extendPacket1 0x60006000600070001000500020001, extendPacket1 0x18601860186008a20000000000000000⟩,
      ⟨extendPacket1 0xb000b000b000300010013002c0003, extendPacket1 0x70007000700030001000500020001, extendPacket1 0x4cb34cb34cb300000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x6ef06ef06ef007aa0c921463039a61b0⟩,
      ⟨0, 2, extendPacket1 0x180118011801174a703408450528413a⟩,
      ⟨1, 2, extendPacket1 0x208a208a208a2fc12915156c25552212⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2414 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2414 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2414 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

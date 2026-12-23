import Levine.ChartWalshData.SignedPivot4_5804Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x12, 0xfc], 6, ![
    ⟨extendPacket2 0x61, extendPacket2 0x5201⟩,
    ⟨extendPacket2 0x44, extendPacket2 0x7e68⟩,
    ⟨extendPacket2 0x52, extendPacket2 0x6042⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x7144⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x7610⟩,
    ⟨extendPacket2 0x88, extendPacket2 0xf80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x1f, extendPacket2 0xa0a⟩], [
      ⟨0, 1, extendPacket2 0x1a0c⟩,
      ⟨0, 2, extendPacket2 0x12ca⟩,
      ⟨0, 3, extendPacket2 0x12ca⟩,
      ⟨1, 2, extendPacket2 0x2050⟩,
      ⟨1, 3, extendPacket2 0x18db⟩,
      ⟨1, 4, extendPacket2 0x2a0f⟩,
      ⟨2, 3, extendPacket2 0x1053⟩,
      ⟨2, 4, extendPacket2 0x2287⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1, extendPacket2 0x19, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x2b, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x2d, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x44, extendPacket2 0x2, extendPacket2 0x4848⟩], [
      ⟨0, 1, extendPacket2 0xe89⟩,
      ⟨0, 2, extendPacket2 0x1284⟩,
      ⟨0, 3, extendPacket2 0x51c8⟩,
      ⟨0, 4, extendPacket2 0x1485⟩,
      ⟨0, 5, extendPacket2 0x531f⟩,
      ⟨1, 2, extendPacket2 0x6c11⟩,
      ⟨1, 3, extendPacket2 0x18db⟩,
      ⟨1, 4, extendPacket2 0x2486⟩,
      ⟨1, 5, extendPacket2 0xe89⟩,
      ⟨2, 3, extendPacket2 0x1199⟩,
      ⟨2, 4, extendPacket2 0x22c9⟩,
      ⟨2, 5, extendPacket2 0x184⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5804 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5804 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5804 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804

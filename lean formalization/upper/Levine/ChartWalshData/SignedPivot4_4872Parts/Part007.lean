import Levine.ChartWalshData.SignedPivot4_4872Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4872 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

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

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x1e], 7, ![
    ⟨extendPacket3 0xd9, extendPacket3 0x4481⟩,
    ⟨extendPacket3 0x2a, extendPacket3 0x18a2⟩,
    ⟨extendPacket3 0x94, extendPacket3 0x1028⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x604⟩,
    ⟨extendPacket3 0xf8, extendPacket3 0x1090⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x6e40⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x6900⟩], [
    ⟨16, [
      ⟨extendPacket3 0xf3, extendPacket3 0x3, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x11, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x13, extendPacket3 0x33⟩], [
      ⟨0, 1, extendPacket3 0x558d⟩,
      ⟨0, 4, extendPacket3 0x51c8⟩,
      ⟨1, 4, extendPacket3 0x9fb⟩,
      ⟨3, 4, extendPacket3 0x601⟩,
      ⟨4, 5, extendPacket3 0xb06⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xfe, extendPacket3 0xe, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x21, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x3f, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x46f⟩,
      ⟨0, 2, extendPacket3 0xb9⟩,
      ⟨0, 3, extendPacket3 0x601⟩,
      ⟨0, 4, extendPacket3 0x445⟩,
      ⟨0, 5, extendPacket3 0xd94⟩,
      ⟨1, 2, extendPacket3 0x9d1⟩,
      ⟨1, 3, extendPacket3 0x601⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x9fb⟩,
      ⟨2, 4, extendPacket3 0x2a⟩,
      ⟨2, 5, extendPacket3 0x26e⟩,
      ⟨3, 4, extendPacket3 0x601⟩,
      ⟨3, 5, extendPacket3 0xf43⟩,
      ⟨4, 5, extendPacket3 0x244⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd, extendPacket3 0xd, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x2c, extendPacket3 0x5028⟩], [
      ⟨0, 1, extendPacket3 0x1958⟩,
      ⟨0, 2, extendPacket3 0x2a⟩,
      ⟨0, 5, extendPacket3 0x4890⟩,
      ⟨1, 5, extendPacket3 0x1089⟩,
      ⟨2, 5, extendPacket3 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4872 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4872 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872

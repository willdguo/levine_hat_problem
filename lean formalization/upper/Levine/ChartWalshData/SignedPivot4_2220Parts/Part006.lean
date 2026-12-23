import Levine.ChartWalshData.SignedPivot4_2220Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 2220 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2220


namespace Levine.ChartWalshPrice.SignedPivot4_2220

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

end Levine.ChartWalshPrice.SignedPivot4_2220


namespace Levine.ChartWalshPrice.SignedPivot4_2220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x3f], 7, ![
    ⟨extendPacket3 0xf9, extendPacket3 0x4781⟩,
    ⟨extendPacket3 0x62, extendPacket3 0x6702⟩,
    ⟨extendPacket3 0x7c, extendPacket3 0x688⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x6d04⟩,
    ⟨extendPacket3 0xd8, extendPacket3 0x1290⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x120⟩,
    ⟨extendPacket3 0xe8, extendPacket3 0x12c0⟩], [
    ⟨16, [
      ⟨extendPacket3 0x45, extendPacket3 0xd, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x11, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x18, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x1e, extendPacket3 0x618⟩], [
      ⟨0, 1, extendPacket3 0x24d0⟩,
      ⟨0, 2, extendPacket3 0xd9⟩,
      ⟨0, 3, extendPacket3 0x44d1⟩,
      ⟨0, 4, extendPacket3 0x5f1⟩,
      ⟨1, 2, extendPacket3 0x225d⟩,
      ⟨1, 4, extendPacket3 0x21f8⟩,
      ⟨2, 4, extendPacket3 0xd9⟩,
      ⟨3, 4, extendPacket3 0xd9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0x6, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x39, extendPacket3 0x9, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x27, extendPacket3 0xf, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x2006⟩,
      ⟨0, 2, extendPacket3 0x1fe⟩,
      ⟨1, 2, extendPacket3 0x2284⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨2, 3, extendPacket3 0x9fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x43, extendPacket3 0x13, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x3f, extendPacket3 0x17, extendPacket3 0x3003⟩], [
      ⟨0, 2, extendPacket3 0x3a5⟩,
      ⟨0, 4, extendPacket3 0x7aa⟩,
      ⟨1, 2, extendPacket3 0x23a3⟩,
      ⟨1, 4, extendPacket3 0x3a5⟩,
      ⟨2, 4, extendPacket3 0x1486⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2220


namespace Levine.ChartWalshPrice.SignedPivot4_2220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 2220 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2220 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2220

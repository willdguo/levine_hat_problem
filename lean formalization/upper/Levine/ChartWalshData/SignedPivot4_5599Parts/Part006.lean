import Levine.ChartWalshData.SignedPivot4_5599Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5599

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

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x41], 7, ![
    ⟨extendPacket1 0x82, extendPacket1 0x2602⟩,
    ⟨extendPacket1 0x94, extendPacket1 0x3808⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x3e80⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x4064⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x4070⟩,
    ⟨extendPacket1 0xf1, extendPacket1 0x41⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x4100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2, extendPacket1 0x9, extendPacket1 0x66⟩,
      ⟨extendPacket1 0xaa, extendPacket1 0xd, extendPacket1 0x66⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x12, extendPacket1 0x78⟩,
      ⟨extendPacket1 0xac, extendPacket1 0x16, extendPacket1 0x78⟩], [
      ⟨0, 1, extendPacket1 0x2a80⟩,
      ⟨0, 2, extendPacket1 0x2802⟩,
      ⟨1, 2, extendPacket1 0x2208⟩,
      ⟨2, 3, extendPacket1 0x34⟩,
      ⟨2, 4, extendPacket1 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x16, extendPacket1 0x3, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0xa8, extendPacket1 0x4, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0xbe, extendPacket1 0x7, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x2a80⟩,
      ⟨0, 2, extendPacket1 0x282⟩,
      ⟨1, 2, extendPacket1 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6, extendPacket1 0x1b, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0xae, extendPacket1 0x1f, extendPacket1 0x1e⟩], [
      ⟨0, 1, extendPacket1 0x2a80⟩,
      ⟨0, 2, extendPacket1 0x2802⟩,
      ⟨1, 2, extendPacket1 0x2208⟩,
      ⟨2, 3, extendPacket1 0x34⟩,
      ⟨2, 4, extendPacket1 0x34⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5599 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5599 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5599 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599

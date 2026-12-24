import Levine.ChartWalshData.SignedPivot4_3176Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3176 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x45], 7, ![
    ⟨extendPacket2 0x32, extendPacket2 0x6612⟩,
    ⟨extendPacket2 0x41, extendPacket2 0x5051⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x4780⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x60⟩,
    ⟨extendPacket2 0xf4, extendPacket2 0x4508⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket2 0x41, extendPacket2 0x2, extendPacket2 0x5050⟩,
      ⟨extendPacket2 0x88, extendPacket2 0x4, extendPacket2 0x780⟩,
      ⟨extendPacket2 0xba, extendPacket2 0x5, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x9, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x51, extendPacket2 0xa, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x11, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x36, extendPacket2 0x40a1⟩], [
      ⟨0, 2, extendPacket2 0x2e0a⟩,
      ⟨0, 3, extendPacket2 0x61f⟩,
      ⟨0, 4, extendPacket2 0x2ae1⟩,
      ⟨0, 5, extendPacket2 0x4381⟩,
      ⟨1, 2, extendPacket2 0x40fd⟩,
      ⟨1, 3, extendPacket2 0x589d⟩,
      ⟨1, 4, extendPacket2 0x61⟩,
      ⟨1, 5, extendPacket2 0x61⟩,
      ⟨2, 4, extendPacket2 0x2e3⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨4, 5, extendPacket2 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x19, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x27, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x3e, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x427f⟩,
      ⟨0, 2, extendPacket2 0x4103⟩,
      ⟨0, 3, extendPacket2 0x421e⟩,
      ⟨0, 4, extendPacket2 0x2e3⟩,
      ⟨0, 5, extendPacket2 0x19f⟩,
      ⟨1, 2, extendPacket2 0x421e⟩,
      ⟨1, 3, extendPacket2 0x40fd⟩,
      ⟨1, 4, extendPacket2 0x61⟩,
      ⟨2, 3, extendPacket2 0x31d⟩,
      ⟨2, 4, extendPacket2 0x36b⟩,
      ⟨3, 5, extendPacket2 0x19f⟩,
      ⟨4, 5, extendPacket2 0x1e9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3176 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3176 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176

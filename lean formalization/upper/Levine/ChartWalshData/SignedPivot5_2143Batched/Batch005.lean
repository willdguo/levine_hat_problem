import Levine.ChartWalshData.SignedPivot5_2143Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2143 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2143

namespace Levine.ChartWalshPrice.SignedPivot5_2143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2143 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2143

namespace Levine.ChartWalshPrice.SignedPivot5_2143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2143

namespace Levine.ChartWalshPrice.SignedPivot5_2143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0x7c], 3, ![
    ⟨extendPacket4 0x1, extendPacket4 0x5555⟩,
    ⟨extendPacket4 0x83, extendPacket4 0x2133⟩,
    ⟨extendPacket4 0x1f4, extendPacket4 0xf2c⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1, extendPacket4 0x1, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x83, extendPacket4 0x2, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x3, extendPacket4 0x2424⟩], [
      ⟨0, 1, extendPacket4 0x2409⟩,
      ⟨0, 2, extendPacket4 0x2121⟩,
      ⟨1, 2, extendPacket4 0x145⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1f4, extendPacket4 0x4, extendPacket4 0xc0c⟩,
      ⟨extendPacket4 0x177, extendPacket4 0x6, extendPacket4 0xc0c⟩], [
      ⟨0, 1, extendPacket4 0x528⟩,
      ⟨0, 2, extendPacket4 0x2121⟩,
      ⟨1, 2, extendPacket4 0x9cd⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2143

namespace Levine.ChartWalshPrice.SignedPivot5_2143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2143 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2143

namespace Levine.ChartWalshPrice.SignedPivot5_2143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2143 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2143

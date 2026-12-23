import Levine.ChartWalshData.SignedPivot3_830Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 830 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 830 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 830 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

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

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x61, 0x1c], 5, ![
    ⟨extendPacket1 0x7a, extendPacket1 0x1f92⟩,
    ⟨extendPacket1 0x6c, extendPacket1 0x198⟩,
    ⟨extendPacket1 0x18, extendPacket1 0x7f94⟩,
    ⟨extendPacket1 0x59, extendPacket1 0x2f81⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x660⟩], [
    ⟨4, [
      ⟨extendPacket1 0x6c, extendPacket1 0x2, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x7, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x11, extendPacket1 0x1122⟩,
      ⟨extendPacket1 0x78, extendPacket1 0x14, extendPacket1 0x10a4⟩], [
      ⟨0, 1, extendPacket1 0x19e⟩,
      ⟨0, 2, extendPacket1 0x12ae⟩,
      ⟨0, 4, extendPacket1 0x3a7⟩,
      ⟨1, 2, extendPacket1 0x1e⟩,
      ⟨2, 4, extendPacket1 0x227⟩]⟩,
    ⟨4, [
      ⟨extendPacket1 0x16, extendPacket1 0x3, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x57, extendPacket1 0xf, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x74, extendPacket1 0x6, extendPacket1 0x120c⟩], [
      ⟨0, 1, extendPacket1 0x239⟩,
      ⟨0, 2, extendPacket1 0x143f⟩,
      ⟨0, 3, extendPacket1 0x61e⟩,
      ⟨1, 2, extendPacket1 0x239⟩,
      ⟨2, 3, extendPacket1 0x1e⟩]⟩,
    ⟨4, [
      ⟨extendPacket1 0xc, extendPacket1 0x12, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x19, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x1b, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x1e⟩,
      ⟨0, 4, extendPacket1 0x60⟩,
      ⟨1, 3, extendPacket1 0x239⟩,
      ⟨1, 4, extendPacket1 0x227⟩,
      ⟨3, 4, extendPacket1 0x60⟩]⟩,
    ⟨4, [
      ⟨extendPacket1 0x55, extendPacket1 0x1a, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x1c, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x4d, extendPacket1 0x1e, extendPacket1 0x2d⟩], [
      ⟨1, 2, extendPacket1 0x1e⟩,
      ⟨1, 3, extendPacket1 0x227⟩,
      ⟨1, 4, extendPacket1 0x247⟩,
      ⟨2, 4, extendPacket1 0x60⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830

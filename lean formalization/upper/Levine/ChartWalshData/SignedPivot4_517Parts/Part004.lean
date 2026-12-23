import Levine.ChartWalshData.SignedPivot4_517Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_517

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 517 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_517


namespace Levine.ChartWalshPrice.SignedPivot4_517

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

end Levine.ChartWalshPrice.SignedPivot4_517


namespace Levine.ChartWalshPrice.SignedPivot4_517

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x9c], 7, ![
    ⟨extendPacket1 0x91, extendPacket1 0x1101⟩,
    ⟨extendPacket1 0xb2, extendPacket1 0x2202⟩,
    ⟨extendPacket1 0x6c, extendPacket1 0x488⟩,
    ⟨extendPacket1 0x18, extendPacket1 0x7f84⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x3890⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x340⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x38a0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x23, extendPacket1 0x3, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x3b, extendPacket1 0xb, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x16, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x1e, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x2270⟩,
      ⟨0, 2, extendPacket1 0x15c0⟩,
      ⟨0, 3, extendPacket1 0x1273⟩,
      ⟨1, 2, extendPacket1 0x2270⟩,
      ⟨2, 3, extendPacket1 0xf3b⟩,
      ⟨2, 4, extendPacket1 0xc84⟩,
      ⟨3, 4, extendPacket1 0x3003⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x18, extendPacket1 0x8, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x35, extendPacket1 0x15, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x2d, extendPacket1 0x1d, extendPacket1 0x1089⟩], [
      ⟨0, 2, extendPacket1 0x1170⟩,
      ⟨0, 3, extendPacket1 0x971⟩,
      ⟨0, 4, extendPacket1 0x11cc⟩,
      ⟨2, 3, extendPacket1 0x888⟩,
      ⟨3, 4, extendPacket1 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_517


namespace Levine.ChartWalshPrice.SignedPivot4_517

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 517 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 517 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_517

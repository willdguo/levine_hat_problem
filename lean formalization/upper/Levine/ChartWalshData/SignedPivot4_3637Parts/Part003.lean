import Levine.ChartWalshData.SignedPivot4_3637Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3637 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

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

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x1c], 7, ![
    ⟨extendPacket1 0xd9, extendPacket1 0x6cc1⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x2002⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7808⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x4504⟩,
    ⟨extendPacket1 0x58, extendPacket1 0x7c90⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x4560⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x4600⟩], [
    ⟨16, [
      ⟨extendPacket1 0xe, extendPacket1 0x1e, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x42, extendPacket1 0x22, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0xc2, extendPacket1 0x2a, extendPacket1 0x66⟩], [
      ⟨0, 1, extendPacket1 0x888⟩,
      ⟨0, 3, extendPacket1 0x28f2⟩,
      ⟨0, 4, extendPacket1 0x4408⟩,
      ⟨0, 5, extendPacket1 0x4408⟩,
      ⟨1, 2, extendPacket1 0x2802⟩,
      ⟨1, 4, extendPacket1 0x208a⟩,
      ⟨1, 5, extendPacket1 0x201b⟩,
      ⟨2, 3, extendPacket1 0x4a24⟩,
      ⟨3, 4, extendPacket1 0x6a4⟩,
      ⟨3, 5, extendPacket1 0x635⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xed, extendPacket1 0x5, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x19, extendPacket1 0x1441⟩], [
      ⟨0, 2, extendPacket1 0x4a45⟩,
      ⟨0, 3, extendPacket1 0x4469⟩,
      ⟨0, 4, extendPacket1 0xe4d⟩,
      ⟨2, 3, extendPacket1 0x5410⟩,
      ⟨2, 4, extendPacket1 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0x7, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0xe3, extendPacket1 0x1b, extendPacket1 0x1441⟩], [
      ⟨0, 2, extendPacket1 0x4a45⟩,
      ⟨0, 3, extendPacket1 0x4469⟩,
      ⟨0, 4, extendPacket1 0xe4d⟩,
      ⟨2, 3, extendPacket1 0x5410⟩,
      ⟨2, 4, extendPacket1 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3637 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3637 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637

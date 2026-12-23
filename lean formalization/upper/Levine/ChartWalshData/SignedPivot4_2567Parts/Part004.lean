import Levine.ChartWalshData.SignedPivot4_2567Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2567 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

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

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x62], 7, ![
    ⟨extendPacket1 0x71, extendPacket1 0x5001⟩,
    ⟨extendPacket1 0xe4, extendPacket1 0x7638⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x7480⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x14⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6622⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0xe40⟩,
    ⟨extendPacket1 0x80, extendPacket1 0xb00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6c, extendPacket1 0x6, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x61, extendPacket1 0x9, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0xd, extendPacket1 0xf, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0x3f, extendPacket1 0x17, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x32, extendPacket1 0x18, extendPacket1 0x606⟩], [
      ⟨0, 1, extendPacket1 0x445d⟩,
      ⟨0, 2, extendPacket1 0x408b⟩,
      ⟨0, 3, extendPacket1 0x1095⟩,
      ⟨0, 4, extendPacket1 0x10a3⟩,
      ⟨1, 2, extendPacket1 0x1723⟩,
      ⟨1, 3, extendPacket1 0x1709⟩,
      ⟨1, 4, extendPacket1 0x356⟩,
      ⟨2, 4, extendPacket1 0x10a3⟩,
      ⟨3, 4, extendPacket1 0x36⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x88, extendPacket1 0x4, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x7, extendPacket1 0x5280⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x10, extendPacket1 0x6600⟩], [
      ⟨0, 1, extendPacket1 0x780⟩,
      ⟨0, 2, extendPacket1 0x54c8⟩,
      ⟨1, 2, extendPacket1 0x3783⟩,
      ⟨1, 4, extendPacket1 0x6781⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2f, extendPacket1 0x1f, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x32, extendPacket1 0x140a⟩], [
      ⟨0, 1, extendPacket1 0x54c8⟩,
      ⟨0, 4, extendPacket1 0x5002⟩,
      ⟨1, 2, extendPacket1 0x1709⟩,
      ⟨1, 3, extendPacket1 0x1469⟩,
      ⟨1, 4, extendPacket1 0x4441⟩,
      ⟨1, 5, extendPacket1 0x2a⟩,
      ⟨2, 4, extendPacket1 0x1443⟩,
      ⟨2, 5, extendPacket1 0x1709⟩,
      ⟨3, 4, extendPacket1 0x2a⟩,
      ⟨4, 5, extendPacket1 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2567 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2567 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567

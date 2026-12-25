import Levine.ChartWalshData.SignedPivot4_3973Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3973 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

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

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0xc4, 0x28], 5, ![
    ⟨extendPacket1 0x2a, extendPacket1 0x1982⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x4604⟩,
    ⟨extendPacket1 0xac, extendPacket1 0x4698⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x39e0⟩], [
    ⟨8, [
      ⟨extendPacket1 0x11, extendPacket1 0x2, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x17, extendPacket1 0x1122⟩,
      ⟨extendPacket1 0x7f, extendPacket1 0x1b, extendPacket1 0x33⟩,
      ⟨extendPacket1 0xac, extendPacket1 0x8, extendPacket1 0x618⟩,
      ⟨extendPacket1 0xbd, extendPacket1 0xa, extendPacket1 0x348⟩], [
      ⟨0, 1, extendPacket1 0x189⟩,
      ⟨0, 2, extendPacket1 0x1023⟩,
      ⟨0, 3, extendPacket1 0xb2⟩,
      ⟨0, 4, extendPacket1 0x1089⟩,
      ⟨1, 2, extendPacket1 0x142⟩,
      ⟨1, 3, extendPacket1 0x75b⟩,
      ⟨1, 4, extendPacket1 0x189⟩,
      ⟨2, 4, extendPacket1 0x61⟩,
      ⟨3, 4, extendPacket1 0xb2⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x7d, extendPacket1 0xe, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x15, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x3b, extendPacket1 0x3, extendPacket1 0x483⟩,
      ⟨extendPacket1 0xea, extendPacket1 0x5, extendPacket1 0x780⟩], [
      ⟨0, 1, extendPacket1 0xcb⟩,
      ⟨0, 2, extendPacket1 0x52e⟩,
      ⟨0, 4, extendPacket1 0x142⟩,
      ⟨1, 2, extendPacket1 0x32f⟩,
      ⟨1, 3, extendPacket1 0x385⟩,
      ⟨1, 4, extendPacket1 0x584⟩,
      ⟨2, 3, extendPacket1 0x4a7⟩,
      ⟨2, 4, extendPacket1 0x20c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973

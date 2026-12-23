import Levine.ChartWalshData.SignedPivot3_721Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x3], 6, ![
    ⟨extendPacket2 0x73, extendPacket2 0x3843⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7908⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7580⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x164⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x170⟩,
    ⟨extendPacket2 0x40, extendPacket2 0xa00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x47, extendPacket2 0x3, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x4, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x7, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x14, extendPacket2 0xa, extendPacket2 0x3048⟩], [
      ⟨0, 1, extendPacket2 0x319c⟩,
      ⟨0, 2, extendPacket2 0x3483⟩,
      ⟨0, 3, extendPacket2 0x3bc0⟩,
      ⟨1, 2, extendPacket2 0x480⟩,
      ⟨1, 3, extendPacket2 0xa09⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b, extendPacket2 0xd, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x11, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x12, extendPacket2 0x7800⟩], [
      ⟨0, 1, extendPacket2 0x6b94⟩,
      ⟨0, 2, extendPacket2 0x1b1f⟩,
      ⟨0, 3, extendPacket2 0x3⟩,
      ⟨0, 4, extendPacket2 0x3⟩,
      ⟨1, 2, extendPacket2 0x5001⟩,
      ⟨1, 3, extendPacket2 0x4a81⟩,
      ⟨1, 4, extendPacket2 0x4a81⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb, extendPacket2 0x15, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x4c, extendPacket2 0x16, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x1f, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x19f⟩,
      ⟨0, 3, extendPacket2 0xbc3⟩,
      ⟨0, 4, extendPacket2 0x34⟩,
      ⟨1, 3, extendPacket2 0xa09⟩,
      ⟨1, 4, extendPacket2 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7, extendPacket2 0x23, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x24, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x4f, extendPacket2 0x27, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x1a80⟩,
      ⟨0, 2, extendPacket2 0x1f9f⟩,
      ⟨0, 5, extendPacket2 0x1a80⟩,
      ⟨1, 2, extendPacket2 0x1595⟩,
      ⟨1, 5, extendPacket2 0x1a80⟩,
      ⟨2, 5, extendPacket2 0xa09⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 721 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 721 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 721 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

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

end Levine.ChartWalshPrice.SignedPivot3_721

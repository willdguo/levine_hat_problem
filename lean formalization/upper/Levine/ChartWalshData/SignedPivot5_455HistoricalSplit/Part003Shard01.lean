import Levine.ChartWalshData.SignedPivot5_455HistoricalSplit.Part003Shard00

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet2 = true)

def block2 : Section.Block 5 455 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x137], 8, ![
    ⟨extendPacket3 0x1b1, extendPacket3 0x3941⟩,
    ⟨extendPacket3 0xd2, extendPacket3 0x6002⟩,
    ⟨extendPacket3 0x88, extendPacket3 0x7980⟩,
    ⟨extendPacket3 0x190, extendPacket3 0x6c04⟩,
    ⟨extendPacket3 0x64, extendPacket3 0x7808⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x60⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x600⟩,
    ⟨extendPacket3 0x1a0, extendPacket3 0x6c10⟩], [
    ⟨8, [
      ⟨extendPacket3 0x1eb, extendPacket3 0x7, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x3e, extendPacket3 0x16, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x107, extendPacket3 0x13, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x211e⟩,
      ⟨0, 2, extendPacket3 0x68fd⟩,
      ⟨0, 4, extendPacket3 0x68fd⟩,
      ⟨1, 2, extendPacket3 0x211e⟩,
      ⟨2, 4, extendPacket3 0x89d⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1f, extendPacket3 0x1f, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x18f, extendPacket3 0x17, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x689c⟩,
      ⟨0, 3, extendPacket3 0x70e9⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨3, 4, extendPacket3 0x1089⟩]⟩]⟩

end Representatives
end Levine.ChartWalshPrice.SignedPivot5_455

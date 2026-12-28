import Levine.ChartWalshData.SignedPivot5_112HistoricalSplit.Part003Shard02

namespace Levine.ChartWalshPrice.SignedPivot5_112

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x163, 0x34], 3, ![
    ⟨extendPacket1 0x3, extendPacket1 0x3333⟩,
    ⟨extendPacket1 0x102, extendPacket1 0x266⟩,
    ⟨extendPacket1 0x49, extendPacket1 0x2a95⟩], [
    ⟨8, [
      ⟨extendPacket1 0x49, extendPacket1 0x4, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x14b, extendPacket1 0x6, extendPacket1 0x891⟩], [
      ⟨0, 1, extendPacket1 0x294⟩,
      ⟨0, 2, extendPacket1 0x646⟩,
      ⟨1, 2, extendPacket1 0x1a83⟩]⟩]⟩

theorem packet1_ok : packet1.valid 5 112 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 112 ledger0.rates packet1 = true)

def block1 : Section.Block 5 112 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

end Representatives
end Levine.ChartWalshPrice.SignedPivot5_112

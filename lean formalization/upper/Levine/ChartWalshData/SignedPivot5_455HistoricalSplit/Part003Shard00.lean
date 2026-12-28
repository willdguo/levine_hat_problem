import Levine.ChartWalshData.SignedPivot5_455HistoricalSplit.Part002Shard03

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet1 = true)

def block1 : Section.Block 5 455 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x13300b9], 8, ![
    ⟨extendPacket2 0x1b100d2, extendPacket2 0x39416002⟩,
    ⟨extendPacket2 0x1e401e4, extendPacket2 0x14081408⟩,
    ⟨extendPacket2 0x8801b1, extendPacket2 0x79803941⟩,
    ⟨extendPacket2 0xd20190, extendPacket2 0x60026c04⟩,
    ⟨extendPacket2 0x19001a0, extendPacket2 0x6c046c10⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x600060⟩,
    ⟨extendPacket2 0x800088, extendPacket2 0x6007980⟩,
    ⟨extendPacket2 0x1a00100, extendPacket2 0x6c106a00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x880087, extendPacket2 0x40007, extendPacket2 0x19804803⟩,
      ⟨extendPacket2 0xf00a6, extendPacket2 0xf000b, extendPacket2 0x4831806⟩,
      ⟨extendPacket2 0x210021, extendPacket2 0x11000c, extendPacket2 0x5055005⟩,
      ⟨extendPacket2 0xa60087, extendPacket2 0x1a0007, extendPacket2 0x18060000⟩], [
      ⟨0, 1, extendPacket2 0x8956001⟩,
      ⟨0, 2, extendPacket2 0x2983521f⟩,
      ⟨0, 3, extendPacket2 0x48034296⟩,
      ⟨0, 4, extendPacket2 0x69150000⟩,
      ⟨1, 2, extendPacket2 0x16953c97⟩,
      ⟨1, 3, extendPacket2 0x16950a95⟩,
      ⟨1, 4, extendPacket2 0x16950000⟩,
      ⟨2, 3, extendPacket2 0x20974c1f⟩,
      ⟨3, 4, extendPacket2 0x20970000⟩]⟩]⟩

end Representatives
end Levine.ChartWalshPrice.SignedPivot5_455

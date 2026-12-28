import Levine.ChartWalshData.SignedPivot5_455HistoricalSplit.Part002Shard01

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

theorem rate0_1_ok : Section.Common.valid 5 455 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 455 exterior0 rate0_1 = true)

def rates0 : Section.Rates := [rate0_0, rate0_1]

theorem rates0_ok : rates0.all (Section.Common.valid 5 455 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl

def ledger0 : Section.Ledger 5 455 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x32], 8, ![
    ⟨extendPacket0 0x1b1, extendPacket0 0x3941⟩,
    ⟨extendPacket0 0x44, extendPacket0 0x7818⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x7980⟩,
    ⟨extendPacket0 0xd2, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x14⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x60⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x6a00⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x6c00⟩], [
    ⟨8, [
      ⟨extendPacket0 0x44, extendPacket0 0x2, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x88, extendPacket0 0x4, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x22, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x45, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x4b, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x13d, extendPacket0 0x27, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x58eb⟩,
      ⟨0, 2, extendPacket0 0x7109⟩,
      ⟨0, 3, extendPacket0 0x2983⟩,
      ⟨0, 5, extendPacket0 0x26ea⟩,
      ⟨0, 6, extendPacket0 0x38ea⟩,
      ⟨1, 2, extendPacket0 0x181⟩,
      ⟨1, 3, extendPacket0 0xe89⟩,
      ⟨1, 5, extendPacket0 0xe95⟩,
      ⟨1, 6, extendPacket0 0x1e00⟩,
      ⟨2, 3, extendPacket0 0x268b⟩,
      ⟨2, 5, extendPacket0 0x61⟩,
      ⟨2, 6, extendPacket0 0xf08⟩,
      ⟨3, 6, extendPacket0 0x268b⟩]⟩]⟩

theorem packet0_ok : packet0.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet0 = true)

def block0 : Section.Block 5 455 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

end Representatives
end Levine.ChartWalshPrice.SignedPivot5_455

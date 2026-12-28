import Levine.ChartWalshData.SignedPivot5_455HistoricalSplit.Part003Shard01

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet3 = true)

def block3 : Section.Block 5 455 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩

theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true

def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket4 0x1b1, extendPacket4 0x3941⟩,
    ⟨extendPacket4 0xd2, extendPacket4 0x6002⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x7808⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x7980⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x10⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x100, extendPacket4 0x6a00⟩,
    ⟨extendPacket4 0x180, extendPacket4 0x6c00⟩], [
    ⟨8, [
      ⟨extendPacket4 0x4a, extendPacket4 0x1a, extendPacket4 0x186⟩,
      ⟨extendPacket4 0xcc, extendPacket4 0x2c, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x2e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x92, extendPacket4 0x42, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x179, extendPacket4 0x49, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x52, extendPacket4 0x66⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x5a, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x87, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x99, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x154, extendPacket4 0xb4, extendPacket4 0x120c⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x10f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x121, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x162, extendPacket4 0x132, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x153, extendPacket4 0x33, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x1e5, extendPacket4 0x35, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x109, extendPacket4 0x39, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x6ee9⟩,
      ⟨0, 2, extendPacket4 0x3663⟩,
      ⟨0, 3, extendPacket4 0x4982⟩,
      ⟨0, 4, extendPacket4 0x1fe0⟩,
      ⟨0, 5, extendPacket4 0x29e2⟩,
      ⟨0, 6, extendPacket4 0x276b⟩,
      ⟨0, 7, extendPacket4 0x1e00⟩,
      ⟨0, 8, extendPacket4 0xf08⟩,
      ⟨1, 3, extendPacket4 0x268b⟩,
      ⟨1, 5, extendPacket4 0x468a⟩,
      ⟨1, 6, extendPacket4 0x61⟩,
      ⟨1, 7, extendPacket4 0x4803⟩,
      ⟨2, 3, extendPacket4 0xe89⟩,
      ⟨2, 4, extendPacket4 0xe89⟩,
      ⟨2, 7, extendPacket4 0xe89⟩,
      ⟨2, 8, extendPacket4 0x1e00⟩,
      ⟨3, 6, extendPacket4 0x181⟩,
      ⟨3, 7, extendPacket4 0xe89⟩,
      ⟨3, 8, extendPacket4 0xe89⟩,
      ⟨4, 8, extendPacket4 0xe89⟩,
      ⟨5, 7, extendPacket4 0xe89⟩,
      ⟨5, 8, extendPacket4 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xc2, extendPacket4 0x12, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0xa6, extendPacket4 0x16, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x24, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x86, extendPacket4 0x36, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x174, extendPacket4 0x94, extendPacket4 0x120c⟩,
      ⟨extendPacket4 0x43, extendPacket4 0xa3, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x1e2, extendPacket4 0xb2, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x101, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x111, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x172, extendPacket4 0x122, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x1d4, extendPacket4 0x134, extendPacket4 0x1414⟩,
      ⟨extendPacket4 0x181, extendPacket4 0x31, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x6f09⟩,
      ⟨0, 4, extendPacket4 0x37e2⟩,
      ⟨0, 5, extendPacket4 0x1fe0⟩,
      ⟨0, 7, extendPacket4 0x181⟩,
      ⟨0, 8, extendPacket4 0x7168⟩,
      ⟨1, 2, extendPacket4 0x6e88⟩,
      ⟨1, 4, extendPacket4 0x468a⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨1, 7, extendPacket4 0xe89⟩,
      ⟨1, 8, extendPacket4 0x268b⟩,
      ⟨2, 5, extendPacket4 0xe89⟩,
      ⟨2, 7, extendPacket4 0xe89⟩,
      ⟨2, 8, extendPacket4 0x1e00⟩,
      ⟨5, 7, extendPacket4 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x64, extendPacket4 0x4, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x1d5, extendPacket4 0x5, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x88, extendPacket4 0x8, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x3e, extendPacket4 0xe, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x107, extendPacket4 0x7, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x46eb⟩,
      ⟨0, 2, extendPacket4 0x1108⟩,
      ⟨0, 3, extendPacket4 0x1108⟩,
      ⟨1, 3, extendPacket4 0x268b⟩,
      ⟨2, 3, extendPacket4 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1eb, extendPacket4 0xb, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x1e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x18f, extendPacket4 0xf, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x468a⟩,
      ⟨0, 2, extendPacket4 0x276b⟩,
      ⟨0, 3, extendPacket4 0x468a⟩,
      ⟨0, 4, extendPacket4 0xf08⟩,
      ⟨1, 4, extendPacket4 0x268b⟩,
      ⟨2, 3, extendPacket4 0x181⟩,
      ⟨2, 4, extendPacket4 0xe89⟩,
      ⟨3, 4, extendPacket4 0x181⟩]⟩]⟩

end Representatives
end Levine.ChartWalshPrice.SignedPivot5_455

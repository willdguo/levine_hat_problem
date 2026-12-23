import Levine.ChartWalshData.SignedPivot4_2015Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2015

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2015 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2015


namespace Levine.ChartWalshPrice.SignedPivot4_2015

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

end Levine.ChartWalshPrice.SignedPivot4_2015


namespace Levine.ChartWalshPrice.SignedPivot4_2015

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xe], 7, ![
    ⟨extendPacket1 0x51, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0x6a, extendPacket1 0x1882⟩,
    ⟨extendPacket1 0xfc, extendPacket1 0x6c88⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x24⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x30⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x140⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x6a00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4a, extendPacket1 0xa, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0xb, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x13, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x41, extendPacket1 0x19, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x1b, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x21, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x22, extendPacket1 0x10c2⟩,
      ⟨extendPacket1 0x31, extendPacket1 0x29, extendPacket1 0x505⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x2a, extendPacket1 0x186⟩], [
      ⟨0, 1, extendPacket1 0x4803⟩,
      ⟨0, 3, extendPacket1 0x140a⟩,
      ⟨0, 4, extendPacket1 0x4209⟩,
      ⟨0, 5, extendPacket1 0x140⟩,
      ⟨1, 3, extendPacket1 0x1089⟩,
      ⟨1, 4, extendPacket1 0x1a83⟩,
      ⟨1, 5, extendPacket1 0x140⟩,
      ⟨3, 4, extendPacket1 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x3b, extendPacket1 0x3, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x31, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x32, extendPacket1 0x1122⟩,
      ⟨extendPacket1 0x4b, extendPacket1 0x33, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x39, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x3a, extendPacket1 0x3a, extendPacket1 0x186⟩], [
      ⟨0, 1, extendPacket1 0x1480⟩,
      ⟨0, 3, extendPacket1 0x43d⟩,
      ⟨0, 4, extendPacket1 0x409⟩,
      ⟨0, 5, extendPacket1 0x409⟩,
      ⟨1, 3, extendPacket1 0xbe⟩,
      ⟨1, 4, extendPacket1 0xbe⟩,
      ⟨1, 5, extendPacket1 0x8a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2015


namespace Levine.ChartWalshPrice.SignedPivot4_2015

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2015 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2015 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2015

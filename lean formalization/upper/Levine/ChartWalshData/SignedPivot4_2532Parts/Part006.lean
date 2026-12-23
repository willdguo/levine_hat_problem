import Levine.ChartWalshData.SignedPivot4_2532Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xd3, 0x25], 6, ![
    ⟨extendPacket2 0x61, extendPacket2 0x5011⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x6180⟩,
    ⟨extendPacket2 0xd2, extendPacket2 0x7872⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x514⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x7d28⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1e00⟩], [
    ⟨8, [
      ⟨extendPacket2 0xc8, extendPacket2 0x2, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0xf, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x11, extendPacket2 0x909⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x17, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x45, extendPacket2 0x19, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x97, extendPacket2 0x1d, extendPacket2 0x5005⟩], [
      ⟨0, 1, extendPacket2 0x5297⟩,
      ⟨0, 2, extendPacket2 0x603c⟩,
      ⟨0, 3, extendPacket2 0x1390⟩,
      ⟨0, 4, extendPacket2 0x40b6⟩,
      ⟨1, 2, extendPacket2 0x2abd⟩,
      ⟨1, 3, extendPacket2 0x408b⟩,
      ⟨1, 4, extendPacket2 0x2106⟩,
      ⟨2, 3, extendPacket2 0xa37⟩,
      ⟨2, 4, extendPacket2 0xa37⟩,
      ⟨3, 4, extendPacket2 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xd2, extendPacket2 0x4, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x6, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x4a, extendPacket2 0xe, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xec, extendPacket2 0x1a, extendPacket2 0x10a4⟩], [
      ⟨0, 1, extendPacket2 0x121c⟩,
      ⟨0, 2, extendPacket2 0x5280⟩,
      ⟨0, 3, extendPacket2 0x5280⟩,
      ⟨0, 4, extendPacket2 0x5280⟩,
      ⟨1, 2, extendPacket2 0x4ad4⟩,
      ⟨1, 3, extendPacket2 0x408b⟩,
      ⟨1, 4, extendPacket2 0x40a1⟩,
      ⟨2, 3, extendPacket2 0x1ce⟩,
      ⟨2, 4, extendPacket2 0x1b1⟩,
      ⟨3, 4, extendPacket2 0x17⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x31, extendPacket2 0x9, extendPacket2 0x505⟩,
      ⟨extendPacket2 0xe3, extendPacket2 0xd, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x6016⟩,
      ⟨0, 2, extendPacket2 0x6001⟩,
      ⟨1, 2, extendPacket2 0x4110⟩,
      ⟨2, 3, extendPacket2 0x60c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2532 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 2532 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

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

end Levine.ChartWalshPrice.SignedPivot4_2532

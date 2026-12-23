import Levine.ChartWalshData.SignedPivot3_1373Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x46], 6, ![
    ⟨extendPacket5 0x11, extendPacket5 0x5501⟩,
    ⟨extendPacket5 0x52, extendPacket5 0x2202⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x54⟩,
    ⟨extendPacket5 0x30, extendPacket5 0x160⟩,
    ⟨extendPacket5 0x44, extendPacket5 0x3c48⟩], [
    ⟨16, [
      ⟨extendPacket5 0x11, extendPacket5 0x1, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x23, extendPacket5 0x4b00⟩], [
      ⟨0, 1, extendPacket5 0x4120⟩,
      ⟨0, 2, extendPacket5 0x1e0a⟩,
      ⟨0, 5, extendPacket5 0x4120⟩,
      ⟨1, 2, extendPacket5 0x2b21⟩,
      ⟨1, 4, extendPacket5 0x1cd⟩,
      ⟨1, 5, extendPacket5 0x2264⟩,
      ⟨2, 5, extendPacket5 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19, extendPacket5 0x5, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x27, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x2a, extendPacket5 0xa0a⟩], [
      ⟨0, 1, extendPacket5 0x282⟩,
      ⟨0, 3, extendPacket5 0x528⟩,
      ⟨0, 5, extendPacket5 0x888⟩,
      ⟨1, 2, extendPacket5 0xbab⟩,
      ⟨1, 3, extendPacket5 0x282⟩,
      ⟨1, 4, extendPacket5 0x1cd⟩,
      ⟨1, 5, extendPacket5 0x2264⟩,
      ⟨2, 3, extendPacket5 0x929⟩,
      ⟨2, 5, extendPacket5 0x888⟩,
      ⟨3, 5, extendPacket5 0x489⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1, extendPacket5 0x9, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x9, extendPacket5 0xd, extendPacket5 0x55⟩], [
      ⟨0, 2, extendPacket5 0x929⟩,
      ⟨0, 4, extendPacket5 0x544⟩,
      ⟨0, 5, extendPacket5 0x8e4⟩,
      ⟨2, 3, extendPacket5 0x14⟩,
      ⟨2, 4, extendPacket5 0x544⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xe, extendPacket5 0x2e, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x43, extendPacket5 0x3, extendPacket5 0x3300⟩,
      ⟨extendPacket5 0x5a, extendPacket5 0x6, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x18, extendPacket5 0xc, extendPacket5 0x780⟩], [
      ⟨0, 1, extendPacket5 0x2720⟩,
      ⟨0, 2, extendPacket5 0x1128⟩,
      ⟨0, 3, extendPacket5 0x4408⟩,
      ⟨0, 5, extendPacket5 0x4120⟩,
      ⟨1, 2, extendPacket5 0x23a9⟩,
      ⟨1, 3, extendPacket5 0x2208⟩,
      ⟨1, 4, extendPacket5 0x1cd⟩,
      ⟨1, 5, extendPacket5 0x2264⟩,
      ⟨2, 5, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x53, extendPacket5 0xb, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x5b, extendPacket5 0xf, extendPacket5 0x55⟩], [
      ⟨0, 2, extendPacket5 0x929⟩,
      ⟨0, 4, extendPacket5 0x544⟩,
      ⟨0, 5, extendPacket5 0x8e4⟩,
      ⟨2, 3, extendPacket5 0x14⟩,
      ⟨2, 4, extendPacket5 0x544⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 1373 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373

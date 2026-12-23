import Levine.ChartWalshData.SignedPivot3_227Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x52, 0x4c], 5, ![
    ⟨extendPacket2 0x59, extendPacket2 0x3ba1⟩,
    ⟨extendPacket2 0x2c, extendPacket2 0x2a8⟩,
    ⟨extendPacket2 0x12, extendPacket2 0x6662⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x550⟩,
    ⟨extendPacket2 0x78, extendPacket2 0x6ba4⟩], [
    ⟨8, [
      ⟨extendPacket2 0x2c, extendPacket2 0x2, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x11, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x6a, extendPacket2 0x14, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x1d, extendPacket2 0x3333⟩,
      ⟨extendPacket2 0x74, extendPacket2 0x1a, extendPacket2 0x6018⟩], [
      ⟨0, 1, extendPacket2 0x2390⟩,
      ⟨0, 2, extendPacket2 0x3333⟩,
      ⟨0, 3, extendPacket2 0x131b⟩,
      ⟨0, 4, extendPacket2 0x4284⟩,
      ⟨1, 2, extendPacket2 0x4054⟩,
      ⟨1, 3, extendPacket2 0x7d⟩,
      ⟨1, 4, extendPacket2 0x13a⟩,
      ⟨2, 3, extendPacket2 0x4113⟩,
      ⟨2, 4, extendPacket2 0x8d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x12, extendPacket2 0x4, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x67, extendPacket2 0x7, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x20, extendPacket2 0x8, extendPacket2 0x550⟩,
      ⟨extendPacket2 0x79, extendPacket2 0x9, extendPacket2 0x2211⟩], [
      ⟨0, 1, extendPacket2 0x335⟩,
      ⟨0, 2, extendPacket2 0x23bf⟩,
      ⟨0, 3, extendPacket2 0x231d⟩,
      ⟨1, 2, extendPacket2 0xa2⟩,
      ⟨2, 3, extendPacket2 0x440⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xc, extendPacket2 0xa, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x6b, extendPacket2 0xd, extendPacket2 0x4092⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x78, extendPacket2 0x10, extendPacket2 0x6180⟩], [
      ⟨0, 1, extendPacket2 0x2112⟩,
      ⟨0, 2, extendPacket2 0x61b6⟩,
      ⟨0, 3, extendPacket2 0x21b0⟩,
      ⟨0, 4, extendPacket2 0x21b0⟩,
      ⟨1, 2, extendPacket2 0xdf⟩,
      ⟨1, 3, extendPacket2 0x52⟩,
      ⟨2, 3, extendPacket2 0x413c⟩,
      ⟨2, 4, extendPacket2 0x4029⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xd, extendPacket2 0x13, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x17, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x33, extendPacket2 0x15, extendPacket2 0x66⟩], [
      ⟨0, 1, extendPacket2 0x2112⟩,
      ⟨0, 2, extendPacket2 0x8d⟩,
      ⟨1, 2, extendPacket2 0x207a⟩,
      ⟨1, 4, extendPacket2 0x115⟩,
      ⟨2, 4, extendPacket2 0x8d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 227 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 227 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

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

end Levine.ChartWalshPrice.SignedPivot3_227

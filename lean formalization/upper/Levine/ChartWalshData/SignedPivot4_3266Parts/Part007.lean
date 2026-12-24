import Levine.ChartWalshData.SignedPivot4_3266Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3266 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3266 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3266 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x77, 0x1b], 6, ![
    ⟨extendPacket2 0x91, extendPacket2 0x1441⟩,
    ⟨extendPacket2 0x72, extendPacket2 0x6012⟩,
    ⟨extendPacket2 0xd8, extendPacket2 0x3894⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7818⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x660⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x4100⟩], [
    ⟨8, [
      ⟨extendPacket2 0xfc, extendPacket2 0xc, extendPacket2 0x408c⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0xf, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x60, extendPacket2 0x10, extendPacket2 0x660⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x12, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x83, extendPacket2 0x13, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x44, extendPacket2 0x18, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0xb8, extendPacket2 0x14, extendPacket2 0xa14⟩], [
      ⟨0, 1, extendPacket2 0x244e⟩,
      ⟨0, 2, extendPacket2 0x1089⟩,
      ⟨0, 3, extendPacket2 0x1013⟩,
      ⟨0, 4, extendPacket2 0x61⟩,
      ⟨1, 2, extendPacket2 0x6180⟩,
      ⟨1, 3, extendPacket2 0x4114⟩,
      ⟨1, 4, extendPacket2 0x6104⟩,
      ⟨2, 3, extendPacket2 0x181f⟩,
      ⟨2, 4, extendPacket2 0x25f⟩,
      ⟨3, 4, extendPacket2 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x91, extendPacket2 0x1, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x5, extendPacket2 0x8c4⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x8, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0x8e, extendPacket2 0xe, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x3b, extendPacket2 0x7, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x43f⟩,
      ⟨0, 2, extendPacket2 0x1c5f⟩,
      ⟨1, 2, extendPacket2 0x84⟩,
      ⟨1, 3, extendPacket2 0x1e⟩,
      ⟨2, 3, extendPacket2 0x181f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266

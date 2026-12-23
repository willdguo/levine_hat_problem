import Levine.ChartWalshData.SignedPivot4_422Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 422 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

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

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x6300b3, 0x9d0018], 6, ![
    ⟨extendPacket1 0x3100f9, extendPacket1 0x55611ba1⟩,
    ⟨extendPacket1 0xe400e4, extendPacket1 0x49084908⟩,
    ⟨extendPacket1 0x90005a, extendPacket1 0x300418a2⟩,
    ⟨extendPacket1 0xd20098, extendPacket1 0x57224f84⟩,
    ⟨extendPacket1 0x600040, extendPacket1 0x1700140⟩,
    ⟨extendPacket1 0x8800a0, extendPacket1 0x4f803030⟩], [
    ⟨16, [
      ⟨extendPacket1 0x31001d, extendPacket1 0x10003, extendPacket1 0x41411089⟩,
      ⟨extendPacket1 0x45005a, extendPacket1 0x70004, extendPacket1 0xc2108a2⟩,
      ⟨extendPacket1 0x360085, extendPacket1 0xa000b, extendPacket1 0xa0a002d⟩,
      ⟨extendPacket1 0x70026, extendPacket1 0xb000e, extendPacket1 0x3031806⟩,
      ⟨extendPacket1 0x51001d, extendPacket1 0x110003, extendPacket1 0x44110000⟩,
      ⟨extendPacket1 0x84001d, extendPacket1 0x120003, extendPacket1 0x780000⟩], [
      ⟨0, 1, extendPacket1 0x4d20942⟩,
      ⟨0, 2, extendPacket1 0x52b1020⟩,
      ⟨0, 3, extendPacket1 0x19b19e5⟩,
      ⟨0, 4, extendPacket1 0x45f10000⟩,
      ⟨0, 5, extendPacket1 0xa0a0000⟩,
      ⟨1, 2, extendPacket1 0x9130033⟩,
      ⟨1, 3, extendPacket1 0x88801ca⟩,
      ⟨1, 4, extendPacket1 0x19b0000⟩,
      ⟨2, 3, extendPacket1 0x87⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 422 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 422 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422

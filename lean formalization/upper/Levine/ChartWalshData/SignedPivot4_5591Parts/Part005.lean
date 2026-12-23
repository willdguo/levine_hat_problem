import Levine.ChartWalshData.SignedPivot4_5591Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5591 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5591 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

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

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x81], 7, ![
    ⟨extendPacket2 0x62, extendPacket2 0x6902⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7908⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7180⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x164⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x170⟩,
    ⟨extendPacket2 0x40, extendPacket2 0xe00⟩,
    ⟨extendPacket2 0x91, extendPacket2 0x4141⟩], [
    ⟨16, [
      ⟨extendPacket2 0x78, extendPacket2 0x14, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x15, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x72, extendPacket2 0x19, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x46, extendPacket2 0x1b, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x1f, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x74, extendPacket2 0x22, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x23, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x24, extendPacket2 0x1980⟩], [
      ⟨0, 1, extendPacket2 0x5003⟩,
      ⟨0, 2, extendPacket2 0x7a83⟩,
      ⟨0, 3, extendPacket2 0x2b4a⟩,
      ⟨0, 4, extendPacket2 0x4b2a⟩,
      ⟨0, 5, extendPacket2 0x4d1e⟩,
      ⟨1, 2, extendPacket2 0xb95⟩,
      ⟨1, 3, extendPacket2 0x1b29⟩,
      ⟨1, 4, extendPacket2 0x10bc⟩,
      ⟨1, 5, extendPacket2 0x1088⟩,
      ⟨2, 3, extendPacket2 0x10bc⟩,
      ⟨2, 4, extendPacket2 0x1ab⟩,
      ⟨2, 5, extendPacket2 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x48, extendPacket2 0x4, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x7, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x14, extendPacket2 0xa, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x76, extendPacket2 0xb, extendPacket2 0x1122⟩], [
      ⟨0, 1, extendPacket2 0x7089⟩,
      ⟨0, 2, extendPacket2 0x408b⟩,
      ⟨0, 3, extendPacket2 0x4b2a⟩,
      ⟨1, 2, extendPacket2 0x19f⟩,
      ⟨1, 3, extendPacket2 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa, extendPacket2 0xd, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x12, extendPacket2 0x1860⟩], [
      ⟨0, 1, extendPacket2 0xb95⟩,
      ⟨0, 2, extendPacket2 0x1b1d⟩,
      ⟨0, 3, extendPacket2 0xbc0⟩,
      ⟨0, 4, extendPacket2 0xba1⟩,
      ⟨1, 2, extendPacket2 0x1117⟩,
      ⟨1, 3, extendPacket2 0x1142⟩,
      ⟨1, 4, extendPacket2 0x1123⟩,
      ⟨2, 3, extendPacket2 0x61⟩,
      ⟨3, 4, extendPacket2 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591

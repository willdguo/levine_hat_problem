import Levine.ChartWalshData.SignedPivot4_2874Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 2874 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2874 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 2874 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x51, 0xac], 6, ![
    ⟨extendPacket4 0x8a, extendPacket4 0x5dc2⟩,
    ⟨extendPacket4 0x5c, extendPacket4 0x6c8⟩,
    ⟨extendPacket4 0x11, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0x28, extendPacket4 0x7fe0⟩,
    ⟨extendPacket4 0x78, extendPacket4 0x7ed0⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x4444⟩], [
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x4, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x28, extendPacket4 0x8, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0xf2, extendPacket4 0x11, extendPacket4 0x2112⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x12, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x3b, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x1b1a⟩,
      ⟨0, 2, extendPacket4 0x5518⟩,
      ⟨0, 3, extendPacket4 0x6c0a⟩,
      ⟨0, 4, extendPacket4 0x1110⟩,
      ⟨0, 5, extendPacket4 0x832⟩,
      ⟨1, 3, extendPacket4 0x15c⟩,
      ⟨1, 4, extendPacket4 0xa75⟩,
      ⟨1, 5, extendPacket4 0x238⟩,
      ⟨3, 4, extendPacket4 0x204f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x5c, extendPacket4 0x2, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x1e, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0xa0, extendPacket4 0x20, extendPacket4 0x4444⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x21, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0xd6, extendPacket4 0x3, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x5e4e⟩,
      ⟨0, 2, extendPacket4 0x5004⟩,
      ⟨0, 3, extendPacket4 0x50c1⟩,
      ⟨0, 4, extendPacket4 0x50c1⟩,
      ⟨0, 5, extendPacket4 0x5c76⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x247⟩,
      ⟨1, 4, extendPacket4 0x247⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xa2, extendPacket4 0x9, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x1a, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x2d, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x8a, extendPacket4 0x1, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xc7, extendPacket4 0x7, extendPacket4 0xa41⟩], [
      ⟨0, 1, extendPacket4 0xab0⟩,
      ⟨0, 2, extendPacket4 0x187e⟩,
      ⟨0, 3, extendPacket4 0x13ed⟩,
      ⟨0, 4, extendPacket4 0xc5⟩,
      ⟨0, 5, extendPacket4 0x11aa⟩,
      ⟨1, 2, extendPacket4 0x247⟩,
      ⟨1, 3, extendPacket4 0x364⟩,
      ⟨2, 3, extendPacket4 0x204f⟩,
      ⟨2, 5, extendPacket4 0x123⟩,
      ⟨3, 4, extendPacket4 0x123⟩,
      ⟨3, 5, extendPacket4 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xfc, extendPacket4 0x22, extendPacket4 0x408c⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x33, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x39, extendPacket4 0xc, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xb3, extendPacket4 0xd, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x65, extendPacket4 0xe, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x8f7⟩,
      ⟨0, 2, extendPacket4 0xba⟩,
      ⟨0, 3, extendPacket4 0xba⟩,
      ⟨0, 4, extendPacket4 0x420f⟩,
      ⟨0, 5, extendPacket4 0x7f⟩,
      ⟨1, 2, extendPacket4 0xba⟩,
      ⟨1, 3, extendPacket4 0x7f⟩,
      ⟨1, 5, extendPacket4 0xba⟩,
      ⟨2, 3, extendPacket4 0x208a⟩,
      ⟨3, 4, extendPacket4 0x204f⟩,
      ⟨3, 5, extendPacket4 0x208a⟩,
      ⟨4, 5, extendPacket4 0xc5⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2, extendPacket4 0x29, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x37, extendPacket4 0x3048⟩,
      ⟨extendPacket4 0x74, extendPacket4 0xa, extendPacket4 0x5028⟩], [
      ⟨0, 1, extendPacket4 0xb29⟩,
      ⟨0, 2, extendPacket4 0x104c⟩,
      ⟨0, 3, extendPacket4 0x1274⟩,
      ⟨0, 4, extendPacket4 0x104c⟩,
      ⟨0, 5, extendPacket4 0x50c1⟩,
      ⟨1, 2, extendPacket4 0xba⟩,
      ⟨1, 3, extendPacket4 0x216c⟩,
      ⟨1, 4, extendPacket4 0x84d⟩,
      ⟨1, 5, extendPacket4 0x4048⟩,
      ⟨2, 3, extendPacket4 0x208a⟩,
      ⟨3, 4, extendPacket4 0x204f⟩,
      ⟨3, 5, extendPacket4 0xba⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4d, extendPacket4 0x6, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x78, extendPacket4 0x10, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x35, extendPacket4 0x16, extendPacket4 0x2409⟩], [
      ⟨0, 1, extendPacket4 0x4c45⟩,
      ⟨0, 2, extendPacket4 0x4408⟩,
      ⟨0, 4, extendPacket4 0x4048⟩,
      ⟨1, 2, extendPacket4 0x364⟩,
      ⟨1, 3, extendPacket4 0x2113⟩,
      ⟨1, 4, extendPacket4 0xa0a⟩,
      ⟨2, 3, extendPacket4 0x208a⟩,
      ⟨2, 4, extendPacket4 0xc5⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874

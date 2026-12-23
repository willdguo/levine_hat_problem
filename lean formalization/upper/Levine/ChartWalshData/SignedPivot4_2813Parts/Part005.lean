import Levine.ChartWalshData.SignedPivot4_2813Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2813 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2813 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2813 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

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

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x6c], 7, ![
    ⟨extendPacket1 0xb9, extendPacket1 0x2c81⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x6102⟩,
    ⟨extendPacket1 0xfc, extendPacket1 0x88⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x7884⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x620⟩,
    ⟨extendPacket1 0xd8, extendPacket1 0x7890⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x79c0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x71, extendPacket1 0x9, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0xa, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x7c, extendPacket1 0x14, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x17, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x1d, extendPacket1 0x2d⟩], [
      ⟨0, 1, extendPacket1 0x44aa⟩,
      ⟨0, 2, extendPacket1 0x855⟩,
      ⟨0, 3, extendPacket1 0x1c20⟩,
      ⟨0, 4, extendPacket1 0x2aff⟩,
      ⟨1, 2, extendPacket1 0x4114⟩,
      ⟨1, 3, extendPacket1 0x5140⟩,
      ⟨1, 4, extendPacket1 0x2656⟩,
      ⟨2, 3, extendPacket1 0xdd⟩,
      ⟨2, 4, extendPacket1 0xdd⟩,
      ⟨3, 4, extendPacket1 0x4fc⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x45, extendPacket1 0x5, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0xf1, extendPacket1 0x19, extendPacket1 0x4224⟩,
      ⟨extendPacket1 0x61, extendPacket1 0x21, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x24, extendPacket1 0x24, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x33, extendPacket1 0x3030⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x39, extendPacket1 0xa14⟩], [
      ⟨0, 1, extendPacket1 0x6420⟩,
      ⟨0, 2, extendPacket1 0x24ab⟩,
      ⟨0, 3, extendPacket1 0x6ca8⟩,
      ⟨0, 4, extendPacket1 0x888⟩,
      ⟨0, 5, extendPacket1 0x1475⟩,
      ⟨1, 3, extendPacket1 0x7088⟩,
      ⟨1, 4, extendPacket1 0x6420⟩,
      ⟨1, 5, extendPacket1 0x60dc⟩,
      ⟨2, 3, extendPacket1 0x1801⟩,
      ⟨2, 5, extendPacket1 0xdd⟩,
      ⟨3, 4, extendPacket1 0x14a8⟩,
      ⟨3, 5, extendPacket1 0xdd⟩,
      ⟨4, 5, extendPacket1 0x220⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0x47, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x5a, extendPacket1 0x2424⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x5c, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x8c, extendPacket1 0x64, extendPacket1 0x198⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x69, extendPacket1 0x55⟩], [
      ⟨0, 1, extendPacket1 0xdd⟩,
      ⟨0, 2, extendPacket1 0x855⟩,
      ⟨0, 3, extendPacket1 0x2057⟩,
      ⟨0, 5, extendPacket1 0xdd⟩,
      ⟨1, 2, extendPacket1 0x2115⟩,
      ⟨1, 3, extendPacket1 0xdd⟩,
      ⟨1, 4, extendPacket1 0x2534⟩,
      ⟨1, 6, extendPacket1 0xdd⟩,
      ⟨2, 3, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0x4fc⟩,
      ⟨2, 5, extendPacket1 0xdd⟩,
      ⟨2, 6, extendPacket1 0x142⟩,
      ⟨3, 4, extendPacket1 0xdd⟩,
      ⟨3, 5, extendPacket1 0xdd⟩,
      ⟨3, 6, extendPacket1 0x142⟩,
      ⟨5, 6, extendPacket1 0x142⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x13, extendPacket1 0x1b, extendPacket1 0x303⟩,
      ⟨extendPacket1 0xf2, extendPacket1 0x2a, extendPacket1 0x4114⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x2e, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x35, extendPacket1 0x4209⟩], [
      ⟨0, 1, extendPacket1 0x65bf⟩,
      ⟨0, 2, extendPacket1 0xca9⟩,
      ⟨0, 3, extendPacket1 0x24ab⟩,
      ⟨0, 4, extendPacket1 0x208a⟩,
      ⟨0, 5, extendPacket1 0x421⟩,
      ⟨1, 2, extendPacket1 0x408b⟩,
      ⟨1, 3, extendPacket1 0x6001⟩,
      ⟨1, 4, extendPacket1 0x6742⟩,
      ⟨1, 5, extendPacket1 0x142⟩,
      ⟨2, 3, extendPacket1 0xdd⟩,
      ⟨2, 4, extendPacket1 0x6dc⟩,
      ⟨2, 5, extendPacket1 0x855⟩,
      ⟨3, 4, extendPacket1 0x601⟩,
      ⟨4, 5, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xff, extendPacket1 0x37, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x41, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x82, extendPacket1 0x4a, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x4d, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0x6143⟩,
      ⟨0, 2, extendPacket1 0x2476⟩,
      ⟨0, 3, extendPacket1 0x1475⟩,
      ⟨0, 4, extendPacket1 0xdd⟩,
      ⟨0, 5, extendPacket1 0x1089⟩,
      ⟨0, 6, extendPacket1 0x19f⟩,
      ⟨1, 2, extendPacket1 0x142⟩,
      ⟨1, 3, extendPacket1 0x7117⟩,
      ⟨1, 4, extendPacket1 0x2057⟩,
      ⟨1, 5, extendPacket1 0x208a⟩,
      ⟨1, 6, extendPacket1 0x208a⟩,
      ⟨2, 3, extendPacket1 0x1054⟩,
      ⟨3, 4, extendPacket1 0x1089⟩,
      ⟨3, 5, extendPacket1 0x1089⟩,
      ⟨3, 6, extendPacket1 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xfe, extendPacket1 0x5e, extendPacket1 0x66⟩,
      ⟨extendPacket1 0xfd, extendPacket1 0x6d, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x6f, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x74, extendPacket1 0x78⟩], [
      ⟨0, 1, extendPacket1 0x24ab⟩,
      ⟨0, 2, extendPacket1 0x888⟩,
      ⟨0, 3, extendPacket1 0x2476⟩,
      ⟨0, 4, extendPacket1 0x208a⟩,
      ⟨0, 5, extendPacket1 0x4fc⟩,
      ⟨1, 2, extendPacket1 0xdd⟩,
      ⟨1, 3, extendPacket1 0x2115⟩,
      ⟨1, 4, extendPacket1 0x2476⟩,
      ⟨1, 5, extendPacket1 0x142⟩,
      ⟨2, 3, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0xdd⟩,
      ⟨3, 4, extendPacket1 0x4fc⟩,
      ⟨3, 5, extendPacket1 0xdd⟩,
      ⟨3, 6, extendPacket1 0x142⟩,
      ⟨4, 5, extendPacket1 0x4fc⟩,
      ⟨5, 6, extendPacket1 0x142⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf3, extendPacket1 0x43, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x50, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x63, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x6854⟩,
      ⟨0, 4, extendPacket1 0x888⟩,
      ⟨0, 5, extendPacket1 0x1801⟩,
      ⟨1, 3, extendPacket1 0x1089⟩,
      ⟨1, 4, extendPacket1 0x6001⟩,
      ⟨1, 5, extendPacket1 0x408b⟩,
      ⟨3, 4, extendPacket1 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813

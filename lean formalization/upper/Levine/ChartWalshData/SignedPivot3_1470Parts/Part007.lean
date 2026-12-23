import Levine.ChartWalshData.SignedPivot3_1470Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x51], 6, ![
    ⟨extendPacket3 0x22, extendPacket3 0x6362⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x6028⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x11, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x504⟩,
    ⟨extendPacket3 0x50, extendPacket3 0x1850⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x11, extendPacket3 0x6600⟩], [
      ⟨0, 2, extendPacket3 0x6304⟩,
      ⟨0, 4, extendPacket3 0x6781⟩,
      ⟨2, 4, extendPacket3 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa, extendPacket3 0x15, extendPacket3 0x1860⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x22, extendPacket3 0x1860⟩], [
      ⟨0, 1, extendPacket3 0x2175⟩,
      ⟨0, 2, extendPacket3 0x3049⟩,
      ⟨0, 4, extendPacket3 0x78⟩,
      ⟨0, 5, extendPacket3 0x8e8⟩,
      ⟨1, 2, extendPacket3 0x3926⟩,
      ⟨2, 4, extendPacket3 0x1801⟩,
      ⟨2, 5, extendPacket3 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6, extendPacket3 0x33, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x37, extendPacket3 0x1e⟩], [
      ⟨0, 2, extendPacket3 0x57a⟩,
      ⟨0, 4, extendPacket3 0x780⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x305⟩,
      ⟨2, 5, extendPacket3 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x11, extendPacket3 0x8, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x5, extendPacket3 0x10c2⟩,
      ⟨extendPacket3 0x5c, extendPacket3 0x6, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x67, extendPacket3 0xb, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x4d, extendPacket3 0xe, extendPacket3 0x4209⟩], [
      ⟨0, 1, extendPacket3 0x415e⟩,
      ⟨0, 2, extendPacket3 0x54e7⟩,
      ⟨0, 3, extendPacket3 0x4d7⟩,
      ⟨1, 2, extendPacket3 0x4af⟩,
      ⟨2, 3, extendPacket3 0x1711⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x31, extendPacket3 0x18, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x45, extendPacket3 0xa, extendPacket3 0x2121⟩,
      ⟨extendPacket3 0x74, extendPacket3 0x12, extendPacket3 0x210c⟩,
      ⟨extendPacket3 0x28, extendPacket3 0x14, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x7c, extendPacket3 0x16, extendPacket3 0x2a8⟩], [
      ⟨0, 1, extendPacket3 0x305⟩,
      ⟨0, 2, extendPacket3 0x410c⟩,
      ⟨0, 3, extendPacket3 0x61ac⟩,
      ⟨0, 4, extendPacket3 0x20a0⟩,
      ⟨1, 2, extendPacket3 0x1ad⟩,
      ⟨1, 3, extendPacket3 0x187⟩,
      ⟨1, 4, extendPacket3 0x187⟩,
      ⟨2, 3, extendPacket3 0x1116⟩,
      ⟨3, 4, extendPacket3 0x187⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7a, extendPacket3 0x25, extendPacket3 0x4b0⟩,
      ⟨extendPacket3 0x56, extendPacket3 0x13, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x5e, extendPacket3 0x17, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x19, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x72, extendPacket3 0x21, extendPacket3 0x2112⟩], [
      ⟨0, 1, extendPacket3 0x305⟩,
      ⟨0, 2, extendPacket3 0x57a⟩,
      ⟨0, 3, extendPacket3 0x2222⟩,
      ⟨0, 4, extendPacket3 0x25a2⟩,
      ⟨0, 5, extendPacket3 0x2127⟩,
      ⟨1, 2, extendPacket3 0x485⟩,
      ⟨2, 4, extendPacket3 0x485⟩,
      ⟨2, 5, extendPacket3 0x4d7⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x76, extendPacket3 0x3, extendPacket3 0x348⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x26, extendPacket3 0x1e0⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x1, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x7e, extendPacket3 0x7, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x2222⟩,
      ⟨0, 2, extendPacket3 0x29cf⟩,
      ⟨0, 5, extendPacket3 0x8e8⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨2, 5, extendPacket3 0x187⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6f, extendPacket3 0xf, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x47, extendPacket3 0x1b, extendPacket3 0x4b⟩], [
      ⟨0, 2, extendPacket3 0x57a⟩,
      ⟨0, 3, extendPacket3 0x780⟩,
      ⟨0, 4, extendPacket3 0x2fa⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x305⟩,
      ⟨2, 4, extendPacket3 0x1213⟩,
      ⟨3, 4, extendPacket3 0x1091⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1470 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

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

end Levine.ChartWalshPrice.SignedPivot3_1470

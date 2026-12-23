import Levine.ChartWalshData.SignedPivot3_1373Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 7 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 7 0 [0x3e], 6, ![
    ⟨extendPacket8 0x19, extendPacket8 0x2a81⟩,
    ⟨extendPacket8 0x52, extendPacket8 0x2202⟩,
    ⟨extendPacket8 0x4c, extendPacket8 0x43c8⟩,
    ⟨extendPacket8 0x68, extendPacket8 0x3a84⟩,
    ⟨extendPacket8 0x30, extendPacket8 0x160⟩,
    ⟨extendPacket8 0x70, extendPacket8 0x4550⟩], [
    ⟨16, [
      ⟨extendPacket8 0x7, extendPacket8 0x7, extendPacket8 0x348⟩,
      ⟨extendPacket8 0x7c, extendPacket8 0x14, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x1a, extendPacket8 0x66⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x1d, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x70, extendPacket8 0x20, extendPacket8 0x550⟩,
      ⟨extendPacket8 0x1, extendPacket8 0x29, extendPacket8 0x5050⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x33, extendPacket8 0x483⟩], [
      ⟨0, 1, extendPacket8 0x20f⟩,
      ⟨0, 2, extendPacket8 0x23bd⟩,
      ⟨0, 3, extendPacket8 0x20f⟩,
      ⟨0, 4, extendPacket8 0x282⟩,
      ⟨0, 5, extendPacket8 0x61f⟩,
      ⟨1, 2, extendPacket8 0x23bd⟩,
      ⟨1, 3, extendPacket8 0x20f⟩,
      ⟨1, 4, extendPacket8 0x78⟩,
      ⟨1, 5, extendPacket8 0x667⟩,
      ⟨2, 3, extendPacket8 0x1004⟩,
      ⟨2, 4, extendPacket8 0x78⟩,
      ⟨2, 5, extendPacket8 0x4120⟩,
      ⟨3, 4, extendPacket8 0x10f1⟩,
      ⟨3, 5, extendPacket8 0x10f1⟩,
      ⟨4, 5, extendPacket8 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x4c, extendPacket8 0x4, extendPacket8 0x348⟩,
      ⟨extendPacket8 0x37, extendPacket8 0x17, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x41, extendPacket8 0x19, extendPacket8 0x1144⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x1b, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x14, extendPacket8 0x1c, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x5f, extendPacket8 0x1f, extendPacket8 0x2d⟩], [
      ⟨0, 1, extendPacket8 0x2a80⟩,
      ⟨0, 2, extendPacket8 0x2b35⟩,
      ⟨0, 3, extendPacket8 0xa0a⟩,
      ⟨0, 4, extendPacket8 0x2fa⟩,
      ⟨1, 2, extendPacket8 0x277⟩,
      ⟨1, 3, extendPacket8 0x1286⟩,
      ⟨1, 4, extendPacket8 0x78⟩,
      ⟨2, 3, extendPacket8 0x945⟩,
      ⟨2, 4, extendPacket8 0x1cd⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xc, extendPacket8 0x34, extendPacket8 0x348⟩,
      ⟨extendPacket8 0x55, extendPacket8 0x5, extendPacket8 0x4848⟩,
      ⟨extendPacket8 0x76, extendPacket8 0xe, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x6f, extendPacket8 0xf, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x29, extendPacket8 0x11, extendPacket8 0x2a80⟩], [
      ⟨0, 1, extendPacket8 0x208a⟩,
      ⟨0, 2, extendPacket8 0x6ae0⟩,
      ⟨0, 3, extendPacket8 0x208a⟩,
      ⟨0, 4, extendPacket8 0x2802⟩,
      ⟨0, 5, extendPacket8 0x282⟩,
      ⟨1, 2, extendPacket8 0x4120⟩,
      ⟨2, 3, extendPacket8 0x4120⟩,
      ⟨2, 4, extendPacket8 0x1cd⟩,
      ⟨2, 5, extendPacket8 0x1cd⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x3a, extendPacket8 0xa, extendPacket8 0x1806⟩,
      ⟨extendPacket8 0x68, extendPacket8 0x8, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x23, extendPacket8 0xb, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x3d, extendPacket8 0xd, extendPacket8 0x285⟩], [
      ⟨0, 1, extendPacket8 0x288f⟩,
      ⟨0, 2, extendPacket8 0xa87⟩,
      ⟨0, 3, extendPacket8 0x1004⟩,
      ⟨1, 3, extendPacket8 0x8d⟩,
      ⟨2, 3, extendPacket8 0x805⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x24, extendPacket8 0xc, extendPacket8 0x3048⟩,
      ⟨extendPacket8 0x7b, extendPacket8 0x13, extendPacket8 0x1e0⟩,
      ⟨extendPacket8 0x65, extendPacket8 0x15, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x58, extendPacket8 0x18, extendPacket8 0x1980⟩], [
      ⟨0, 2, extendPacket8 0x9c8⟩,
      ⟨0, 3, extendPacket8 0x2802⟩,
      ⟨0, 4, extendPacket8 0x208a⟩,
      ⟨1, 2, extendPacket8 0x1b5⟩,
      ⟨1, 4, extendPacket8 0x78⟩,
      ⟨2, 3, extendPacket8 0x11c9⟩,
      ⟨2, 4, extendPacket8 0x78⟩,
      ⟨3, 4, extendPacket8 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x3c, extendPacket8 0x24, extendPacket8 0x618⟩,
      ⟨extendPacket8 0x2e, extendPacket8 0x16, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x69, extendPacket8 0x21, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x3b, extendPacket8 0x23, extendPacket8 0xc12⟩], [
      ⟨0, 1, extendPacket8 0x2802⟩,
      ⟨0, 2, extendPacket8 0x282⟩,
      ⟨0, 4, extendPacket8 0x2208⟩,
      ⟨0, 5, extendPacket8 0x2618⟩,
      ⟨1, 2, extendPacket8 0x208a⟩,
      ⟨1, 4, extendPacket8 0x20f⟩,
      ⟨1, 5, extendPacket8 0x61f⟩,
      ⟨2, 4, extendPacket8 0x8d⟩,
      ⟨2, 5, extendPacket8 0x49d⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x19, extendPacket8 0x1, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x2e, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x6, extendPacket8 0x208a⟩], [
      ⟨0, 1, extendPacket8 0x2a80⟩,
      ⟨0, 3, extendPacket8 0x888⟩,
      ⟨0, 5, extendPacket8 0x888⟩,
      ⟨1, 2, extendPacket8 0x2285⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨1, 5, extendPacket8 0x20f⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x8d⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x6e, extendPacket8 0x26, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x77, extendPacket8 0x27, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x18, extendPacket8 0x28, extendPacket8 0x2a80⟩], [
      ⟨0, 1, extendPacket8 0x2802⟩,
      ⟨0, 2, extendPacket8 0x888⟩,
      ⟨0, 3, extendPacket8 0x2a80⟩,
      ⟨1, 2, extendPacket8 0x2285⟩]⟩]⟩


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
theorem packet8_ok : packet8.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet8 = true)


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
def block8 : Section.Block 3 1373 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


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
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373

import Levine.ChartWalshData.SignedPivot3_565Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket6 0x11, extendPacket6 0x5541⟩,
    ⟨extendPacket6 0x62, extendPacket6 0x4302⟩,
    ⟨extendPacket6 0x74, extendPacket6 0x5d08⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x144⟩,
    ⟨extendPacket6 0x30, extendPacket6 0x150⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x2420⟩], [
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0xe, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0xf, extendPacket6 0xf, extendPacket6 0x34cb⟩,
      ⟨extendPacket6 0x31, extendPacket6 0x11, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x21, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x31, extendPacket6 0x55⟩], [
      ⟨0, 1, extendPacket6 0x16f7⟩,
      ⟨0, 2, extendPacket6 0x1cfd⟩,
      ⟨0, 3, extendPacket6 0x3edf⟩,
      ⟨0, 4, extendPacket6 0x5002⟩,
      ⟨0, 5, extendPacket6 0x4422⟩,
      ⟨4, 5, extendPacket6 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x4a, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x5a, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x5b, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x5d, extendPacket6 0x2d⟩], [
      ⟨0, 1, extendPacket6 0x62b⟩,
      ⟨0, 2, extendPacket6 0x4cff⟩,
      ⟨0, 3, extendPacket6 0x348⟩,
      ⟨0, 4, extendPacket6 0x536⟩,
      ⟨0, 6, extendPacket6 0x4422⟩,
      ⟨1, 2, extendPacket6 0x19f⟩,
      ⟨1, 4, extendPacket6 0x19f⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨1, 6, extendPacket6 0x536⟩,
      ⟨2, 4, extendPacket6 0x917⟩,
      ⟨2, 5, extendPacket6 0x1ca⟩,
      ⟨2, 6, extendPacket6 0x4a9⟩,
      ⟨3, 4, extendPacket6 0x1ca⟩,
      ⟨4, 6, extendPacket6 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x42, extendPacket6 0x12, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x38, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x39, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x53, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x57e3⟩,
      ⟨0, 3, extendPacket6 0x5c23⟩,
      ⟨0, 5, extendPacket6 0x1143⟩,
      ⟨0, 6, extendPacket6 0x351f⟩,
      ⟨1, 3, extendPacket6 0x2714⟩,
      ⟨1, 5, extendPacket6 0x4209⟩,
      ⟨1, 6, extendPacket6 0x19f⟩,
      ⟨3, 5, extendPacket6 0x216a⟩,
      ⟨3, 6, extendPacket6 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x3c, extendPacket6 0x4c, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x62, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x63, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x6d, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0x120b⟩,
      ⟨0, 2, extendPacket6 0x1cfd⟩,
      ⟨0, 3, extendPacket6 0x3edf⟩,
      ⟨0, 5, extendPacket6 0x4422⟩,
      ⟨1, 2, extendPacket6 0x7b4⟩,
      ⟨1, 3, extendPacket6 0x31d⟩,
      ⟨1, 5, extendPacket6 0x4209⟩,
      ⟨1, 6, extendPacket6 0x4a9⟩,
      ⟨2, 5, extendPacket6 0x1ca⟩,
      ⟨2, 6, extendPacket6 0x536⟩,
      ⟨3, 5, extendPacket6 0x1ca⟩,
      ⟨3, 6, extendPacket6 0x536⟩,
      ⟨5, 6, extendPacket6 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x11, extendPacket6 0x1, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x9, extendPacket6 0xa41⟩], [
      ⟨0, 1, extendPacket6 0x4114⟩,
      ⟨0, 2, extendPacket6 0x4114⟩,
      ⟨0, 3, extendPacket6 0x55⟩,
      ⟨1, 2, extendPacket6 0xb95⟩,
      ⟨1, 3, extendPacket6 0x31d⟩,
      ⟨2, 3, extendPacket6 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x45, extendPacket6 0x15, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x36, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x17, extendPacket6 0x37, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x2d7⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 5, extendPacket6 0x408b⟩,
      ⟨1, 2, extendPacket6 0x888⟩,
      ⟨1, 5, extendPacket6 0x4141⟩,
      ⟨2, 5, extendPacket6 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1f, extendPacket6 0x3f, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x52, extendPacket6 0x6060⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x54, extendPacket6 0x5028⟩], [
      ⟨0, 1, extendPacket6 0x51c8⟩,
      ⟨0, 2, extendPacket6 0x4caa⟩,
      ⟨0, 3, extendPacket6 0x3c08⟩,
      ⟨0, 5, extendPacket6 0x51c8⟩,
      ⟨0, 6, extendPacket6 0x10dc⟩,
      ⟨1, 2, extendPacket6 0x4a9⟩,
      ⟨1, 5, extendPacket6 0x4141⟩,
      ⟨1, 6, extendPacket6 0x4a9⟩,
      ⟨2, 3, extendPacket6 0x213f⟩,
      ⟨2, 5, extendPacket6 0x1ca⟩,
      ⟨2, 6, extendPacket6 0x4a9⟩,
      ⟨3, 5, extendPacket6 0x216a⟩,
      ⟨3, 6, extendPacket6 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x16, extendPacket6 0x6, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x8, extendPacket6 0x1e00⟩], [
      ⟨0, 1, extendPacket6 0x1420⟩,
      ⟨0, 2, extendPacket6 0x1420⟩,
      ⟨0, 3, extendPacket6 0x1420⟩,
      ⟨1, 2, extendPacket6 0xb95⟩,
      ⟨1, 3, extendPacket6 0x31d⟩,
      ⟨2, 3, extendPacket6 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x5, extendPacket6 0x55, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x5c, extendPacket6 0x528⟩], [
      ⟨0, 1, extendPacket6 0x7b4⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 3, extendPacket6 0xa0a⟩,
      ⟨0, 6, extendPacket6 0x536⟩,
      ⟨1, 2, extendPacket6 0x7b4⟩,
      ⟨2, 3, extendPacket6 0x31d⟩,
      ⟨3, 6, extendPacket6 0x536⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4, extendPacket6 0x64, extendPacket6 0x78⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x6c, extendPacket6 0x78⟩], [
      ⟨0, 1, extendPacket6 0x7b4⟩,
      ⟨0, 3, extendPacket6 0x2714⟩,
      ⟨0, 6, extendPacket6 0x2596⟩,
      ⟨1, 2, extendPacket6 0x7b4⟩,
      ⟨2, 3, extendPacket6 0x31d⟩,
      ⟨3, 5, extendPacket6 0x55⟩,
      ⟨3, 6, extendPacket6 0x536⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x15, extendPacket6 0x65, extendPacket6 0xc21⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x6a, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x73, extendPacket6 0x3, extendPacket6 0x1441⟩], [
      ⟨0, 1, extendPacket6 0x7e1⟩,
      ⟨0, 2, extendPacket6 0x917⟩,
      ⟨0, 3, extendPacket6 0x1768⟩,
      ⟨0, 5, extendPacket6 0x5561⟩,
      ⟨0, 6, extendPacket6 0x1475⟩,
      ⟨1, 2, extendPacket6 0xc21⟩,
      ⟨1, 5, extendPacket6 0x4141⟩,
      ⟨1, 6, extendPacket6 0x4a9⟩,
      ⟨2, 3, extendPacket6 0x917⟩,
      ⟨2, 6, extendPacket6 0x536⟩,
      ⟨3, 6, extendPacket6 0x536⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x6a, extendPacket6 0xa, extendPacket6 0x3480⟩,
      ⟨extendPacket6 0x36, extendPacket6 0x16, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x18, extendPacket6 0x2a80⟩], [
      ⟨0, 2, extendPacket6 0x1420⟩,
      ⟨0, 3, extendPacket6 0x1420⟩,
      ⟨0, 4, extendPacket6 0x1420⟩,
      ⟨1, 2, extendPacket6 0xb95⟩,
      ⟨1, 3, extendPacket6 0x23bd⟩,
      ⟨2, 3, extendPacket6 0x917⟩,
      ⟨3, 4, extendPacket6 0x20a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 565 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 565 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 565 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565

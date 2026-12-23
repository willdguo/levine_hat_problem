import Levine.ChartWalshData.SignedPivot3_523Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 7 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 7 0 [0x2c], 6, ![
    ⟨extendPacket9 0x11, extendPacket9 0x5541⟩,
    ⟨extendPacket9 0x6a, extendPacket9 0x1ec2⟩,
    ⟨extendPacket9 0x74, extendPacket9 0x7f48⟩,
    ⟨extendPacket9 0x28, extendPacket9 0x7ec4⟩,
    ⟨extendPacket9 0x38, extendPacket9 0x7ed0⟩,
    ⟨extendPacket9 0x40, extendPacket9 0x660⟩], [
    ⟨8, [
      ⟨extendPacket9 0x1e, extendPacket9 0x6, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0xf, extendPacket9 0x7, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x42, extendPacket9 0xa, extendPacket9 0x6006⟩,
      ⟨extendPacket9 0x40, extendPacket9 0x20, extendPacket9 0x660⟩,
      ⟨extendPacket9 0x2, extendPacket9 0x2a, extendPacket9 0x66⟩,
      ⟨extendPacket9 0x7b, extendPacket9 0x3, extendPacket9 0x303⟩], [
      ⟨0, 1, extendPacket9 0x5a0⟩,
      ⟨0, 2, extendPacket9 0x4715⟩,
      ⟨0, 3, extendPacket9 0x4062⟩,
      ⟨0, 5, extendPacket9 0x440⟩,
      ⟨1, 2, extendPacket9 0x176⟩,
      ⟨1, 5, extendPacket9 0x23e⟩,
      ⟨2, 3, extendPacket9 0x2063⟩,
      ⟨3, 5, extendPacket9 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x3b, extendPacket9 0x23, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x76, extendPacket9 0x2e, extendPacket9 0x1806⟩,
      ⟨extendPacket9 0x78, extendPacket9 0x30, extendPacket9 0x4830⟩,
      ⟨extendPacket9 0x3a, extendPacket9 0x3a, extendPacket9 0x1806⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0x3b, extendPacket9 0x33⟩], [
      ⟨0, 1, extendPacket9 0x4ad4⟩,
      ⟨0, 2, extendPacket9 0x1060⟩,
      ⟨0, 3, extendPacket9 0xe9⟩,
      ⟨0, 4, extendPacket9 0x507d⟩,
      ⟨0, 5, extendPacket9 0x23e⟩,
      ⟨1, 2, extendPacket9 0x8f7⟩,
      ⟨1, 3, extendPacket9 0x2063⟩,
      ⟨1, 4, extendPacket9 0x201c⟩,
      ⟨1, 5, extendPacket9 0xe9⟩,
      ⟨2, 3, extendPacket9 0x96⟩,
      ⟨3, 4, extendPacket9 0x7f⟩,
      ⟨3, 5, extendPacket9 0xe9⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xe, extendPacket9 0x1e, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x2a, extendPacket9 0x22, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x13, extendPacket9 0x2b, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x74, extendPacket9 0x4, extendPacket9 0x4b00⟩], [
      ⟨0, 1, extendPacket9 0x432a⟩,
      ⟨0, 2, extendPacket9 0x2222⟩,
      ⟨0, 3, extendPacket9 0x4182⟩,
      ⟨0, 4, extendPacket9 0x4182⟩,
      ⟨0, 5, extendPacket9 0x1328⟩,
      ⟨1, 2, extendPacket9 0x2ad5⟩,
      ⟨1, 3, extendPacket9 0x22cb⟩,
      ⟨1, 4, extendPacket9 0xe9⟩,
      ⟨1, 5, extendPacket9 0x1a40⟩,
      ⟨2, 4, extendPacket9 0x2063⟩,
      ⟨2, 5, extendPacket9 0x2115⟩,
      ⟨3, 5, extendPacket9 0xe9⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x1, extendPacket9 0x19, extendPacket9 0x1441⟩,
      ⟨extendPacket9 0x3, extendPacket9 0x33, extendPacket9 0x33⟩,
      ⟨extendPacket9 0xc, extendPacket9 0x34, extendPacket9 0x78⟩,
      ⟨extendPacket9 0x26, extendPacket9 0x16, extendPacket9 0x140a⟩], [
      ⟨0, 1, extendPacket9 0x145f⟩,
      ⟨0, 2, extendPacket9 0x1420⟩,
      ⟨0, 3, extendPacket9 0x14c9⟩,
      ⟨0, 4, extendPacket9 0x96⟩,
      ⟨0, 5, extendPacket9 0x7f⟩,
      ⟨1, 2, extendPacket9 0x208a⟩,
      ⟨1, 4, extendPacket9 0x201c⟩,
      ⟨1, 5, extendPacket9 0x7f⟩,
      ⟨2, 4, extendPacket9 0x96⟩,
      ⟨2, 5, extendPacket9 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x12, extendPacket9 0x32, extendPacket9 0x4422⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0x35, extendPacket9 0x1221⟩,
      ⟨extendPacket9 0x27, extendPacket9 0xf, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x7a, extendPacket9 0x1a, extendPacket9 0x1e00⟩], [
      ⟨0, 1, extendPacket9 0x1977⟩,
      ⟨0, 2, extendPacket9 0x5002⟩,
      ⟨0, 3, extendPacket9 0x54ab⟩,
      ⟨0, 4, extendPacket9 0x408b⟩,
      ⟨0, 5, extendPacket9 0x5775⟩,
      ⟨1, 2, extendPacket9 0xb56⟩,
      ⟨1, 3, extendPacket9 0x2222⟩,
      ⟨1, 4, extendPacket9 0x2802⟩,
      ⟨1, 5, extendPacket9 0x23e⟩,
      ⟨2, 5, extendPacket9 0x176⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x11, extendPacket9 0x1, extendPacket9 0x5500⟩,
      ⟨extendPacket9 0x1c, extendPacket9 0x2c, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x28, extendPacket9 0x8, extendPacket9 0x5280⟩], [
      ⟨0, 1, extendPacket9 0x1e0⟩,
      ⟨0, 2, extendPacket9 0x536⟩,
      ⟨0, 3, extendPacket9 0x55a2⟩,
      ⟨0, 5, extendPacket9 0x1556⟩,
      ⟨1, 2, extendPacket9 0x3a1⟩,
      ⟨1, 5, extendPacket9 0x12c8⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x1f, extendPacket9 0x1f, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x39, extendPacket9 0x9, extendPacket9 0x2805⟩,
      ⟨extendPacket9 0x36, extendPacket9 0xe, extendPacket9 0x1806⟩], [
      ⟨0, 1, extendPacket9 0xa5f⟩,
      ⟨0, 2, extendPacket9 0x241⟩,
      ⟨0, 3, extendPacket9 0x96⟩,
      ⟨0, 4, extendPacket9 0x1089⟩,
      ⟨1, 2, extendPacket9 0x2894⟩,
      ⟨1, 3, extendPacket9 0x201c⟩,
      ⟨1, 4, extendPacket9 0x2063⟩,
      ⟨2, 3, extendPacket9 0x96⟩,
      ⟨2, 4, extendPacket9 0x2063⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x37, extendPacket9 0x17, extendPacket9 0x4209⟩,
      ⟨extendPacket9 0x51, extendPacket9 0x21, extendPacket9 0x1221⟩,
      ⟨extendPacket9 0x34, extendPacket9 0x24, extendPacket9 0x5028⟩], [
      ⟨0, 1, extendPacket9 0x42b5⟩,
      ⟨0, 2, extendPacket9 0x101f⟩,
      ⟨0, 4, extendPacket9 0x408b⟩,
      ⟨0, 5, extendPacket9 0x4223⟩,
      ⟨1, 2, extendPacket9 0x2a8⟩,
      ⟨1, 4, extendPacket9 0x241⟩,
      ⟨1, 5, extendPacket9 0x241⟩,
      ⟨2, 4, extendPacket9 0xe9⟩,
      ⟨2, 5, extendPacket9 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x29, extendPacket9 0x11, extendPacket9 0x2211⟩,
      ⟨extendPacket9 0x75, extendPacket9 0x1d, extendPacket9 0xa14⟩,
      ⟨extendPacket9 0x79, extendPacket9 0x29, extendPacket9 0x2805⟩], [
      ⟨0, 3, extendPacket9 0xe9⟩,
      ⟨0, 4, extendPacket9 0xe9⟩,
      ⟨0, 5, extendPacket9 0x109⟩,
      ⟨1, 2, extendPacket9 0xa20⟩,
      ⟨1, 3, extendPacket9 0x241⟩,
      ⟨1, 4, extendPacket9 0x861⟩,
      ⟨1, 5, extendPacket9 0x888⟩,
      ⟨2, 3, extendPacket9 0x20f5⟩,
      ⟨2, 4, extendPacket9 0x20f5⟩,
      ⟨2, 5, extendPacket9 0x2115⟩,
      ⟨3, 4, extendPacket9 0x7f⟩,
      ⟨3, 5, extendPacket9 0x96⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xd, extendPacket9 0x2d, extendPacket9 0x5280⟩,
      ⟨extendPacket9 0x38, extendPacket9 0x10, extendPacket9 0x5280⟩], [
      ⟨0, 1, extendPacket9 0x1e0⟩,
      ⟨0, 2, extendPacket9 0x5002⟩,
      ⟨0, 3, extendPacket9 0x5002⟩,
      ⟨0, 4, extendPacket9 0x5002⟩,
      ⟨0, 5, extendPacket9 0x425c⟩,
      ⟨1, 2, extendPacket9 0x3a1⟩,
      ⟨1, 3, extendPacket9 0x2a8⟩,
      ⟨1, 4, extendPacket9 0x2a8⟩,
      ⟨1, 5, extendPacket9 0x12c8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 3 523 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid9 : Section.Scores.paid block9 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523

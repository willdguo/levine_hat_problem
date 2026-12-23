import Levine.ChartWalshData.SignedPivot3_523Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket11 := widen 7 0 0

def packet11 : Section.Packet :=
  ⟨0, masks 7 0 [0x1f], 6, ![
    ⟨extendPacket11 0x11, extendPacket11 0x5541⟩,
    ⟨extendPacket11 0x6a, extendPacket11 0x1ec2⟩,
    ⟨extendPacket11 0x74, extendPacket11 0x7f48⟩,
    ⟨extendPacket11 0x20, extendPacket11 0x144⟩,
    ⟨extendPacket11 0x38, extendPacket11 0x7ed0⟩,
    ⟨extendPacket11 0x40, extendPacket11 0x660⟩], [
    ⟨16, [
      ⟨extendPacket11 0x31, extendPacket11 0x9, extendPacket11 0x5005⟩,
      ⟨extendPacket11 0x17, extendPacket11 0x1f, extendPacket11 0x4848⟩,
      ⟨extendPacket11 0xa, extendPacket11 0x2a, extendPacket11 0x66⟩,
      ⟨extendPacket11 0x14, extendPacket11 0x2c, extendPacket11 0x2828⟩,
      ⟨extendPacket11 0x3, extendPacket11 0x33, extendPacket11 0x3003⟩], [
      ⟨0, 1, extendPacket11 0x5acf⟩,
      ⟨0, 2, extendPacket11 0x607e⟩,
      ⟨0, 3, extendPacket11 0x145f⟩,
      ⟨0, 4, extendPacket11 0x50ef⟩,
      ⟨0, 5, extendPacket11 0x1353⟩,
      ⟨1, 2, extendPacket11 0xed⟩,
      ⟨1, 3, extendPacket11 0x67e⟩,
      ⟨1, 4, extendPacket11 0x2802⟩,
      ⟨1, 5, extendPacket11 0x865⟩,
      ⟨2, 3, extendPacket11 0x2222⟩,
      ⟨2, 4, extendPacket11 0x208a⟩,
      ⟨2, 5, extendPacket11 0x7f⟩,
      ⟨3, 5, extendPacket11 0x10d⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x11, extendPacket11 0x1, extendPacket11 0x5500⟩,
      ⟨extendPacket11 0x1e, extendPacket11 0x6, extendPacket11 0x6180⟩,
      ⟨extendPacket11 0x18, extendPacket11 0x18, extendPacket11 0x3480⟩], [
      ⟨0, 1, extendPacket11 0x4114⟩,
      ⟨0, 2, extendPacket11 0x4114⟩,
      ⟨0, 3, extendPacket11 0x1420⟩,
      ⟨0, 4, extendPacket11 0x1420⟩,
      ⟨1, 2, extendPacket11 0x20f5⟩,
      ⟨1, 3, extendPacket11 0x2a8⟩,
      ⟨1, 4, extendPacket11 0xed⟩,
      ⟨2, 3, extendPacket11 0x2222⟩,
      ⟨2, 4, extendPacket11 0x2067⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xf, extendPacket11 0x7, extendPacket11 0x3003⟩,
      ⟨extendPacket11 0x9, extendPacket11 0x19, extendPacket11 0x2805⟩,
      ⟨extendPacket11 0x6, extendPacket11 0x1e, extendPacket11 0x1806⟩], [
      ⟨0, 1, extendPacket11 0xbbf⟩,
      ⟨0, 2, extendPacket11 0x245⟩,
      ⟨0, 3, extendPacket11 0x145f⟩,
      ⟨0, 4, extendPacket11 0x1089⟩,
      ⟨1, 2, extendPacket11 0x865⟩,
      ⟨1, 3, extendPacket11 0x536⟩,
      ⟨1, 4, extendPacket11 0x2067⟩,
      ⟨2, 3, extendPacket11 0x2067⟩,
      ⟨2, 4, extendPacket11 0x2067⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x3e, extendPacket11 0xe, extendPacket11 0x408c⟩,
      ⟨extendPacket11 0x29, extendPacket11 0x11, extendPacket11 0x2a80⟩,
      ⟨extendPacket11 0x26, extendPacket11 0x16, extendPacket11 0x618⟩,
      ⟨extendPacket11 0x37, extendPacket11 0x17, extendPacket11 0x4803⟩,
      ⟨extendPacket11 0x72, extendPacket11 0x1a, extendPacket11 0x2112⟩,
      ⟨extendPacket11 0x7d, extendPacket11 0x1d, extendPacket11 0x505⟩], [
      ⟨0, 1, extendPacket11 0x5db⟩,
      ⟨0, 2, extendPacket11 0x2350⟩,
      ⟨0, 3, extendPacket11 0x445d⟩,
      ⟨0, 4, extendPacket11 0x4066⟩,
      ⟨1, 2, extendPacket11 0x2ba7⟩,
      ⟨1, 3, extendPacket11 0x19f⟩,
      ⟨1, 4, extendPacket11 0xed⟩,
      ⟨2, 3, extendPacket11 0x2018⟩,
      ⟨2, 4, extendPacket11 0x7f⟩,
      ⟨3, 4, extendPacket11 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x2a, extendPacket11 0x22, extendPacket11 0x8a2⟩,
      ⟨extendPacket11 0x1b, extendPacket11 0x2b, extendPacket11 0x483⟩,
      ⟨extendPacket11 0x5, extendPacket11 0x2d, extendPacket11 0x2d00⟩,
      ⟨extendPacket11 0x12, extendPacket11 0x32, extendPacket11 0x2222⟩,
      ⟨extendPacket11 0x7b, extendPacket11 0x3, extendPacket11 0x303⟩], [
      ⟨0, 1, extendPacket11 0xccc⟩,
      ⟨0, 2, extendPacket11 0x2714⟩,
      ⟨0, 3, extendPacket11 0x549⟩,
      ⟨0, 5, extendPacket11 0x10d⟩,
      ⟨1, 2, extendPacket11 0x865⟩,
      ⟨1, 3, extendPacket11 0xffb⟩,
      ⟨1, 4, extendPacket11 0x2222⟩,
      ⟨1, 5, extendPacket11 0x2d7⟩,
      ⟨2, 3, extendPacket11 0x2222⟩,
      ⟨2, 4, extendPacket11 0x2067⟩,
      ⟨4, 5, extendPacket11 0xed⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x4c, extendPacket11 0x14, extendPacket11 0x198⟩,
      ⟨extendPacket11 0xc, extendPacket11 0x34, extendPacket11 0x2d0⟩,
      ⟨extendPacket11 0x1d, extendPacket11 0x35, extendPacket11 0x4209⟩,
      ⟨extendPacket11 0x74, extendPacket11 0x4, extendPacket11 0x4b00⟩,
      ⟨extendPacket11 0x5b, extendPacket11 0xb, extendPacket11 0xa41⟩], [
      ⟨0, 1, extendPacket11 0xb2d⟩,
      ⟨0, 2, extendPacket11 0x7f⟩,
      ⟨0, 3, extendPacket11 0x43b⟩,
      ⟨0, 4, extendPacket11 0x416b⟩,
      ⟨0, 5, extendPacket11 0x4351⟩,
      ⟨1, 2, extendPacket11 0xa20⟩,
      ⟨1, 3, extendPacket11 0xf69⟩,
      ⟨2, 5, extendPacket11 0x10d⟩,
      ⟨4, 5, extendPacket11 0x92⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x3b, extendPacket11 0x23, extendPacket11 0x4803⟩,
      ⟨extendPacket11 0x34, extendPacket11 0x24, extendPacket11 0x7800⟩,
      ⟨extendPacket11 0x71, extendPacket11 0x29, extendPacket11 0x5005⟩,
      ⟨extendPacket11 0x7e, extendPacket11 0x2e, extendPacket11 0x6006⟩], [
      ⟨0, 1, extendPacket11 0x917⟩,
      ⟨0, 2, extendPacket11 0x1064⟩,
      ⟨0, 3, extendPacket11 0x145f⟩,
      ⟨1, 2, extendPacket11 0x2802⟩,
      ⟨1, 3, extendPacket11 0x536⟩,
      ⟨2, 3, extendPacket11 0x2067⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x54, extendPacket11 0xc, extendPacket11 0x1e00⟩,
      ⟨extendPacket11 0x2f, extendPacket11 0xf, extendPacket11 0x3480⟩,
      ⟨extendPacket11 0x38, extendPacket11 0x10, extendPacket11 0x2a80⟩], [
      ⟨0, 1, extendPacket11 0x1688⟩,
      ⟨0, 2, extendPacket11 0x2222⟩,
      ⟨1, 2, extendPacket11 0x2ad5⟩,
      ⟨1, 3, extendPacket11 0x888⟩,
      ⟨1, 4, extendPacket11 0xacd⟩,
      ⟨2, 3, extendPacket11 0x2222⟩,
      ⟨2, 4, extendPacket11 0x2067⟩]⟩]⟩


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
theorem packet11_ok : packet11.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet11 = true)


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
def block11 : Section.Block 3 523 := ⟨ledger0, packet11, ⟨packet11_ok⟩⟩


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
theorem paid11 : Section.Scores.paid block11 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523

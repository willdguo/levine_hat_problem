import Levine.ChartWalshData.SignedPivot4_293Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 293 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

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

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0x71, extendPacket4 0x5001⟩,
    ⟨extendPacket4 0x92, extendPacket4 0x7422⟩,
    ⟨extendPacket4 0xa4, extendPacket4 0x6a28⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x6880⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x10⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1240⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket4 0x36, extendPacket4 0x6, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x6c, extendPacket4 0xc, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0xd, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x12, extendPacket4 0x4422⟩], [
      ⟨0, 1, extendPacket4 0x51c8⟩,
      ⟨0, 2, extendPacket4 0x5280⟩,
      ⟨0, 3, extendPacket4 0x51c8⟩,
      ⟨0, 4, extendPacket4 0x51c8⟩,
      ⟨1, 2, extendPacket4 0x146b⟩,
      ⟨1, 4, extendPacket4 0x146b⟩,
      ⟨2, 3, extendPacket4 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd, extendPacket4 0x1d, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x44, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x52, extendPacket4 0x660⟩], [
      ⟨0, 2, extendPacket4 0xbea⟩,
      ⟨0, 3, extendPacket4 0x5940⟩,
      ⟨0, 4, extendPacket4 0x51c8⟩,
      ⟨0, 6, extendPacket4 0x5280⟩,
      ⟨1, 2, extendPacket4 0xda0⟩,
      ⟨1, 4, extendPacket4 0x528⟩,
      ⟨1, 5, extendPacket4 0x1441⟩,
      ⟨1, 6, extendPacket4 0x1441⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0xbc0⟩,
      ⟨2, 6, extendPacket4 0xbea⟩,
      ⟨4, 6, extendPacket4 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7c, extendPacket4 0x1c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x39, extendPacket4 0x49, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x32, extendPacket4 0x62, extendPacket4 0x2222⟩], [
      ⟨0, 1, extendPacket4 0x20a0⟩,
      ⟨0, 2, extendPacket4 0x362⟩,
      ⟨0, 3, extendPacket4 0x888⟩,
      ⟨1, 2, extendPacket4 0x2a⟩,
      ⟨1, 3, extendPacket4 0x2828⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨1, 5, extendPacket4 0x20a0⟩,
      ⟨1, 6, extendPacket4 0x2a⟩,
      ⟨2, 3, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨3, 4, extendPacket4 0x888⟩,
      ⟨3, 6, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x26, extendPacket4 0x16, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x84, extendPacket4 0x24, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x42, extendPacket4 0x2222⟩], [
      ⟨1, 2, extendPacket4 0x396b⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨1, 5, extendPacket4 0x20a0⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨2, 4, extendPacket4 0xbea⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0x1221⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2b, extendPacket4 0xb, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x8f, extendPacket4 0xf, extendPacket4 0x483⟩], [
      ⟨0, 2, extendPacket4 0x1143⟩,
      ⟨1, 2, extendPacket4 0x3c43⟩,
      ⟨1, 3, extendPacket4 0x2828⟩,
      ⟨2, 3, extendPacket4 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3b, extendPacket4 0x1b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x4f, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x51c8⟩,
      ⟨0, 2, extendPacket4 0x43c3⟩,
      ⟨0, 4, extendPacket4 0x1143⟩,
      ⟨0, 6, extendPacket4 0x120b⟩,
      ⟨1, 2, extendPacket4 0x6ec3⟩,
      ⟨1, 3, extendPacket4 0x2828⟩,
      ⟨1, 4, extendPacket4 0x146b⟩,
      ⟨1, 6, extendPacket4 0x1723⟩,
      ⟨2, 3, extendPacket4 0x20a0⟩,
      ⟨2, 4, extendPacket4 0x8a2⟩,
      ⟨2, 6, extendPacket4 0x8a2⟩,
      ⟨3, 4, extendPacket4 0x888⟩,
      ⟨3, 6, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x2b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x5f, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x51c8⟩,
      ⟨0, 2, extendPacket4 0x43c3⟩,
      ⟨0, 4, extendPacket4 0x1143⟩,
      ⟨0, 5, extendPacket4 0x1143⟩,
      ⟨0, 6, extendPacket4 0x120b⟩,
      ⟨1, 2, extendPacket4 0x6ec3⟩,
      ⟨1, 3, extendPacket4 0x2828⟩,
      ⟨1, 4, extendPacket4 0x146b⟩,
      ⟨1, 5, extendPacket4 0x146b⟩,
      ⟨1, 6, extendPacket4 0x1723⟩,
      ⟨2, 3, extendPacket4 0x20a0⟩,
      ⟨2, 4, extendPacket4 0x8a2⟩,
      ⟨2, 5, extendPacket4 0x8a2⟩,
      ⟨2, 6, extendPacket4 0x8a2⟩,
      ⟨3, 4, extendPacket4 0x888⟩,
      ⟨3, 5, extendPacket4 0x888⟩,
      ⟨3, 6, extendPacket4 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 293 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 293 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293

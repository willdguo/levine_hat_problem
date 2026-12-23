import Levine.ChartWalshData.SignedPivot3_966Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x32], 6, ![
    ⟨extendPacket4 0x31, extendPacket4 0x5605⟩,
    ⟨extendPacket4 0x74, extendPacket4 0x2e28⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x2a80⟩,
    ⟨extendPacket4 0x62, extendPacket4 0x3022⟩,
    ⟨extendPacket4 0x70, extendPacket4 0x5650⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x5500⟩], [
    ⟨16, [
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x16, extendPacket4 0xa, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0xd, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x12, extendPacket4 0x2828⟩], [
      ⟨0, 2, extendPacket4 0x888⟩,
      ⟨0, 3, extendPacket4 0x2a⟩,
      ⟨1, 2, extendPacket4 0x2213⟩,
      ⟨1, 3, extendPacket4 0x2a⟩,
      ⟨1, 4, extendPacket4 0x2828⟩,
      ⟨2, 3, extendPacket4 0x2b3⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x41, extendPacket4 0x11, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x15, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x18, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x5a, extendPacket4 0x1c, extendPacket4 0x4092⟩], [
      ⟨0, 2, extendPacket4 0x438d⟩,
      ⟨0, 4, extendPacket4 0x50⟩,
      ⟨1, 2, extendPacket4 0x533⟩,
      ⟨2, 3, extendPacket4 0x2b3⟩,
      ⟨2, 4, extendPacket4 0x519⟩,
      ⟨3, 4, extendPacket4 0x50⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5e, extendPacket4 0xe, extendPacket4 0x3480⟩,
      ⟨extendPacket4 0x57, extendPacket4 0x1b, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x23, extendPacket4 0x2805⟩], [
      ⟨0, 1, extendPacket4 0x2802⟩,
      ⟨0, 2, extendPacket4 0x199b⟩,
      ⟨0, 3, extendPacket4 0x5⟩,
      ⟨0, 4, extendPacket4 0x140f⟩,
      ⟨0, 5, extendPacket4 0x5⟩,
      ⟨1, 2, extendPacket4 0x2720⟩,
      ⟨1, 3, extendPacket4 0x3911⟩,
      ⟨1, 4, extendPacket4 0x1b02⟩,
      ⟨1, 5, extendPacket4 0x2802⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x29, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x5b, extendPacket4 0x2d, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x31, extendPacket4 0x505⟩], [
      ⟨0, 2, extendPacket4 0x29c⟩,
      ⟨0, 3, extendPacket4 0x5⟩,
      ⟨0, 4, extendPacket4 0x5⟩,
      ⟨0, 5, extendPacket4 0x780⟩,
      ⟨1, 2, extendPacket4 0x533⟩,
      ⟨2, 3, extendPacket4 0x2b3⟩,
      ⟨4, 5, extendPacket4 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x40, extendPacket4 0x20, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x56, extendPacket4 0x2a, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x36, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x52, extendPacket4 0x38, extendPacket4 0x1122⟩], [
      ⟨0, 1, extendPacket4 0x4422⟩,
      ⟨0, 3, extendPacket4 0x5028⟩,
      ⟨0, 4, extendPacket4 0x140a⟩,
      ⟨1, 2, extendPacket4 0x2a⟩,
      ⟨1, 3, extendPacket4 0x2a⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x519⟩,
      ⟨3, 4, extendPacket4 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd, extendPacket4 0x7, extendPacket4 0x4224⟩,
      ⟨extendPacket4 0x53, extendPacket4 0x9, extendPacket4 0x4224⟩], [
      ⟨0, 1, extendPacket4 0x5a16⟩,
      ⟨0, 2, extendPacket4 0x4e1c⟩,
      ⟨0, 3, extendPacket4 0x4114⟩,
      ⟨1, 2, extendPacket4 0x533⟩,
      ⟨1, 3, extendPacket4 0x13a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 966 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 966 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 966 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966

import Levine.ChartWalshData.SignedPivot4_4699Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 4699 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4699 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 4699 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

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

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0x31, extendPacket5 0x5401⟩,
    ⟨extendPacket5 0xe2, extendPacket5 0x3702⟩,
    ⟨extendPacket5 0xf4, extendPacket5 0x2908⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x4404⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x140⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x1420⟩,
    ⟨extendPacket5 0x90, extendPacket5 0x4410⟩], [
    ⟨16, [
      ⟨extendPacket5 0x48, extendPacket5 0x48, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0xbc, extendPacket5 0x4c, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x52, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x53, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x55, extendPacket5 0x2d⟩], [
      ⟨0, 1, extendPacket5 0x4217⟩,
      ⟨0, 2, extendPacket5 0x57d⟩,
      ⟨0, 3, extendPacket5 0x4422⟩,
      ⟨0, 4, extendPacket5 0x5036⟩,
      ⟨0, 6, extendPacket5 0x4422⟩,
      ⟨1, 2, extendPacket5 0xbc0⟩,
      ⟨1, 3, extendPacket5 0x6a15⟩,
      ⟨1, 4, extendPacket5 0x629d⟩,
      ⟨2, 3, extendPacket5 0x1ca⟩,
      ⟨2, 4, extendPacket5 0x57d⟩,
      ⟨3, 6, extendPacket5 0x4422⟩,
      ⟨4, 6, extendPacket5 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x27, extendPacket5 0x7, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0xf, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x15, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x7c, extendPacket5 0x1c, extendPacket5 0x120c⟩], [
      ⟨0, 1, extendPacket5 0x1221⟩,
      ⟨0, 2, extendPacket5 0x1ca⟩,
      ⟨0, 3, extendPacket5 0x57d⟩,
      ⟨0, 4, extendPacket5 0x4b7⟩,
      ⟨1, 2, extendPacket5 0x348⟩,
      ⟨1, 3, extendPacket5 0x2b4a⟩,
      ⟨1, 4, extendPacket5 0x3361⟩,
      ⟨2, 3, extendPacket5 0x348⟩,
      ⟨2, 4, extendPacket5 0x888⟩,
      ⟨3, 4, extendPacket5 0x57d⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0xe, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x29, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x42, extendPacket5 0x32, extendPacket5 0x4242⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0x3a, extendPacket5 0x942⟩], [
      ⟨0, 1, extendPacket5 0x2208⟩,
      ⟨0, 2, extendPacket5 0x4d60⟩,
      ⟨0, 3, extendPacket5 0x45e8⟩,
      ⟨0, 4, extendPacket5 0x4422⟩,
      ⟨0, 5, extendPacket5 0x4422⟩,
      ⟨1, 2, extendPacket5 0x2775⟩,
      ⟨1, 3, extendPacket5 0x4fe2⟩,
      ⟨1, 4, extendPacket5 0x46a0⟩,
      ⟨1, 5, extendPacket5 0x243d⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 4, extendPacket5 0x942⟩,
      ⟨3, 5, extendPacket5 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4d, extendPacket5 0x1d, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x21, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x27, extendPacket5 0x348⟩], [
      ⟨0, 1, extendPacket5 0x45e8⟩,
      ⟨0, 2, extendPacket5 0x4095⟩,
      ⟨0, 3, extendPacket5 0x415f⟩,
      ⟨0, 4, extendPacket5 0x5481⟩,
      ⟨0, 5, extendPacket5 0x4095⟩,
      ⟨1, 2, extendPacket5 0x348⟩,
      ⟨1, 3, extendPacket5 0x348⟩,
      ⟨1, 4, extendPacket5 0x57c9⟩,
      ⟨1, 5, extendPacket5 0x348⟩,
      ⟨2, 3, extendPacket5 0x348⟩,
      ⟨2, 4, extendPacket5 0x1ca⟩,
      ⟨2, 5, extendPacket5 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x9b, extendPacket5 0x4b, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x5a, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x5d, extendPacket5 0x10a4⟩], [
      ⟨0, 1, extendPacket5 0x15de⟩,
      ⟨0, 2, extendPacket5 0x1d56⟩,
      ⟨0, 4, extendPacket5 0x1414⟩,
      ⟨1, 2, extendPacket5 0x635⟩,
      ⟨1, 3, extendPacket5 0x4095⟩,
      ⟨1, 4, extendPacket5 0x5036⟩,
      ⟨1, 6, extendPacket5 0x57d⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 4, extendPacket5 0xdf5⟩,
      ⟨2, 6, extendPacket5 0x4b7⟩,
      ⟨3, 4, extendPacket5 0x1ca⟩,
      ⟨3, 6, extendPacket5 0x415f⟩,
      ⟨4, 6, extendPacket5 0x4422⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x8, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x1414⟩,
      ⟨0, 2, extendPacket5 0x1414⟩,
      ⟨0, 3, extendPacket5 0x1414⟩,
      ⟨1, 2, extendPacket5 0xbc0⟩,
      ⟨1, 3, extendPacket5 0x348⟩,
      ⟨2, 3, extendPacket5 0x942⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x28, extendPacket5 0x28, extendPacket5 0x3480⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x2f, extendPacket5 0x3480⟩], [
      ⟨0, 1, extendPacket5 0x3554⟩,
      ⟨0, 2, extendPacket5 0x1414⟩,
      ⟨0, 3, extendPacket5 0x1ca⟩,
      ⟨1, 2, extendPacket5 0x2a80⟩,
      ⟨1, 3, extendPacket5 0x888⟩,
      ⟨2, 3, extendPacket5 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1b, extendPacket5 0x5b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x47, extendPacket5 0x67, extendPacket5 0x4803⟩], [
      ⟨0, 1, extendPacket5 0x45e8⟩,
      ⟨0, 2, extendPacket5 0x4095⟩,
      ⟨0, 3, extendPacket5 0x415f⟩,
      ⟨0, 4, extendPacket5 0x5481⟩,
      ⟨0, 5, extendPacket5 0x4095⟩,
      ⟨1, 2, extendPacket5 0x942⟩,
      ⟨1, 3, extendPacket5 0x942⟩,
      ⟨1, 4, extendPacket5 0x554b⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0x942⟩,
      ⟨2, 4, extendPacket5 0x942⟩,
      ⟨2, 5, extendPacket5 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2, extendPacket5 0x72, extendPacket5 0x6060⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x74, extendPacket5 0x6060⟩], [
      ⟨0, 2, extendPacket5 0x4422⟩,
      ⟨1, 2, extendPacket5 0x2140⟩,
      ⟨1, 4, extendPacket5 0x5481⟩,
      ⟨1, 5, extendPacket5 0x2140⟩,
      ⟨1, 6, extendPacket5 0x57d⟩,
      ⟨2, 5, extendPacket5 0x2140⟩,
      ⟨2, 6, extendPacket5 0x4b7⟩,
      ⟨3, 6, extendPacket5 0x415f⟩,
      ⟨4, 6, extendPacket5 0x5481⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699

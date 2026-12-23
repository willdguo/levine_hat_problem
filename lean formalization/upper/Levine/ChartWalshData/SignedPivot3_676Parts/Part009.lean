import Levine.ChartWalshData.SignedPivot3_676Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x3e], 6, ![
    ⟨extendPacket5 0x19, extendPacket5 0x2ac1⟩,
    ⟨extendPacket5 0x62, extendPacket5 0x4302⟩,
    ⟨extendPacket5 0x7c, extendPacket5 0x2288⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x2404⟩,
    ⟨extendPacket5 0x28, extendPacket5 0x7ee0⟩,
    ⟨extendPacket5 0x58, extendPacket5 0x5b90⟩], [
    ⟨16, [
      ⟨extendPacket5 0x59, extendPacket5 0x9, extendPacket5 0xa41⟩,
      ⟨extendPacket5 0x53, extendPacket5 0x13, extendPacket5 0x1221⟩,
      ⟨extendPacket5 0xa, extendPacket5 0x1a, extendPacket5 0x66⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x1b, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x1c, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x1d, extendPacket5 0x2d⟩], [
      ⟨0, 1, extendPacket5 0x25a⟩,
      ⟨0, 2, extendPacket5 0x287d⟩,
      ⟨0, 3, extendPacket5 0x61f⟩,
      ⟨0, 4, extendPacket5 0xe4f⟩,
      ⟨1, 3, extendPacket5 0x202d⟩,
      ⟨2, 3, extendPacket5 0x424⟩,
      ⟨2, 4, extendPacket5 0x445⟩,
      ⟨3, 4, extendPacket5 0x1030⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19, extendPacket5 0x1, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x6, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x7, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x60c7⟩,
      ⟨0, 2, extendPacket5 0xb9⟩,
      ⟨0, 3, extendPacket5 0x24b0⟩,
      ⟨0, 4, extendPacket5 0x4416⟩,
      ⟨2, 3, extendPacket5 0x24b0⟩,
      ⟨2, 4, extendPacket5 0x445⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x5f, extendPacket5 0x27, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x29, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x2e, extendPacket5 0x1e⟩], [
      ⟨0, 1, extendPacket5 0x6357⟩,
      ⟨0, 2, extendPacket5 0x23b⟩,
      ⟨0, 3, extendPacket5 0x6c7⟩,
      ⟨0, 4, extendPacket5 0x4416⟩,
      ⟨0, 5, extendPacket5 0x112⟩,
      ⟨1, 2, extendPacket5 0x390⟩,
      ⟨1, 3, extendPacket5 0x2216⟩,
      ⟨1, 5, extendPacket5 0xb9⟩,
      ⟨2, 3, extendPacket5 0x49d⟩,
      ⟨2, 4, extendPacket5 0x445⟩,
      ⟨2, 5, extendPacket5 0x112⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1f, extendPacket5 0x2f, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x33, extendPacket5 0x33⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x34, extendPacket5 0x78⟩], [
      ⟨0, 1, extendPacket5 0x348⟩,
      ⟨0, 2, extendPacket5 0xb9⟩,
      ⟨0, 3, extendPacket5 0x2e3⟩,
      ⟨0, 4, extendPacket5 0x2e3⟩,
      ⟨0, 5, extendPacket5 0x112⟩,
      ⟨1, 2, extendPacket5 0x1ab⟩,
      ⟨1, 3, extendPacket5 0x23b⟩,
      ⟨1, 4, extendPacket5 0x23b⟩,
      ⟨1, 5, extendPacket5 0xb9⟩,
      ⟨2, 3, extendPacket5 0xb9⟩,
      ⟨2, 4, extendPacket5 0xb9⟩,
      ⟨2, 5, extendPacket5 0x112⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x54, extendPacket5 0x14, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x58, extendPacket5 0x20, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x32, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x35, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x52, extendPacket5 0x3a, extendPacket5 0x66⟩,
      ⟨extendPacket5 0x25, extendPacket5 0xd, extendPacket5 0x2805⟩], [
      ⟨0, 1, extendPacket5 0x390⟩,
      ⟨0, 2, extendPacket5 0x2a9e⟩,
      ⟨0, 3, extendPacket5 0xe4f⟩,
      ⟨0, 4, extendPacket5 0x61f⟩,
      ⟨0, 5, extendPacket5 0x2e3⟩,
      ⟨1, 2, extendPacket5 0x42b0⟩,
      ⟨1, 3, extendPacket5 0x2216⟩,
      ⟨1, 4, extendPacket5 0x4141⟩,
      ⟨1, 5, extendPacket5 0x4209⟩,
      ⟨2, 3, extendPacket5 0x424⟩,
      ⟨2, 4, extendPacket5 0x445⟩,
      ⟨2, 5, extendPacket5 0x1ab⟩,
      ⟨3, 4, extendPacket5 0x202d⟩,
      ⟨3, 5, extendPacket5 0x202d⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x5e, extendPacket5 0xe, extendPacket5 0x186⟩,
      ⟨extendPacket5 0x18, extendPacket5 0x28, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x22, extendPacket5 0xa, extendPacket5 0x606⟩], [
      ⟨0, 1, extendPacket5 0x61b4⟩,
      ⟨0, 2, extendPacket5 0x2094⟩,
      ⟨0, 3, extendPacket5 0x24b0⟩,
      ⟨0, 4, extendPacket5 0x4416⟩,
      ⟨0, 5, extendPacket5 0x2186⟩,
      ⟨1, 2, extendPacket5 0x112⟩,
      ⟨1, 3, extendPacket5 0x2409⟩,
      ⟨1, 5, extendPacket5 0x329⟩,
      ⟨2, 3, extendPacket5 0x2094⟩,
      ⟨3, 5, extendPacket5 0x2409⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 676 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 676 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 676 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676

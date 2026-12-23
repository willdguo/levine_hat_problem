import Levine.ChartWalshData.SignedPivot3_1470Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_1470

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
    ⟨extendPacket8 0x71, extendPacket8 0x4801⟩,
    ⟨extendPacket8 0x22, extendPacket8 0x6362⟩,
    ⟨extendPacket8 0x54, extendPacket8 0x6028⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x1804⟩,
    ⟨extendPacket8 0x30, extendPacket8 0x550⟩,
    ⟨extendPacket8 0x68, extendPacket8 0x6280⟩], [
    ⟨16, [
      ⟨extendPacket8 0x7, extendPacket8 0x7, extendPacket8 0x4848⟩,
      ⟨extendPacket8 0x31, extendPacket8 0x9, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x1, extendPacket8 0x19, extendPacket8 0x55⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x1e, extendPacket8 0x1e⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x2a, extendPacket8 0x1806⟩], [
      ⟨0, 1, extendPacket8 0x4a74⟩,
      ⟨0, 2, extendPacket8 0x2a⟩,
      ⟨0, 3, extendPacket8 0x588a⟩,
      ⟨0, 4, extendPacket8 0x40d9⟩,
      ⟨0, 5, extendPacket8 0x4a0c⟩,
      ⟨1, 2, extendPacket8 0x6283⟩,
      ⟨1, 3, extendPacket8 0x1879⟩,
      ⟨1, 4, extendPacket8 0x40f3⟩,
      ⟨1, 5, extendPacket8 0x602b⟩,
      ⟨2, 3, extendPacket8 0x82f⟩,
      ⟨2, 4, extendPacket8 0x78⟩,
      ⟨2, 5, extendPacket8 0x2222⟩,
      ⟨3, 5, extendPacket8 0x1004⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x76, extendPacket8 0x6, extendPacket8 0x348⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x21, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x2d, extendPacket8 0x40a1⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x33, extendPacket8 0x4830⟩,
      ⟨extendPacket8 0xc, extendPacket8 0x34, extendPacket8 0x78⟩,
      ⟨extendPacket8 0x22, extendPacket8 0x2, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x53, extendPacket8 0x3, extendPacket8 0x303⟩], [
      ⟨0, 1, extendPacket8 0x2b67⟩,
      ⟨0, 2, extendPacket8 0x40a1⟩,
      ⟨0, 3, extendPacket8 0x408b⟩,
      ⟨0, 4, extendPacket8 0x48dc⟩,
      ⟨0, 5, extendPacket8 0x4209⟩,
      ⟨1, 2, extendPacket8 0x2348⟩,
      ⟨1, 3, extendPacket8 0x2a8⟩,
      ⟨1, 4, extendPacket8 0x78⟩,
      ⟨1, 5, extendPacket8 0x4271⟩,
      ⟨2, 4, extendPacket8 0x78⟩,
      ⟨2, 5, extendPacket8 0x208a⟩,
      ⟨3, 5, extendPacket8 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x4a, extendPacket8 0x22, extendPacket8 0x1e0⟩,
      ⟨extendPacket8 0x3c, extendPacket8 0x24, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0x4d, extendPacket8 0x25, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x26, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x6f, extendPacket8 0x27, extendPacket8 0x4b⟩], [
      ⟨0, 1, extendPacket8 0x425b⟩,
      ⟨1, 2, extendPacket8 0x21e0⟩,
      ⟨1, 5, extendPacket8 0x20a0⟩,
      ⟨2, 5, extendPacket8 0x20a0⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x25, extendPacket8 0x5, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x13, extendPacket8 0xb, extendPacket8 0x1221⟩,
      ⟨extendPacket8 0x14, extendPacket8 0xc, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x47, extendPacket8 0xf, extendPacket8 0x4209⟩], [
      ⟨0, 1, extendPacket8 0x6804⟩,
      ⟨0, 2, extendPacket8 0x805⟩,
      ⟨0, 3, extendPacket8 0x588a⟩,
      ⟨1, 2, extendPacket8 0x2a8⟩,
      ⟨1, 3, extendPacket8 0x7800⟩,
      ⟨2, 3, extendPacket8 0x182b⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x46, extendPacket8 0x16, extendPacket8 0x618⟩,
      ⟨extendPacket8 0x65, extendPacket8 0xd, extendPacket8 0x2d⟩,
      ⟨extendPacket8 0x70, extendPacket8 0x18, extendPacket8 0x1414⟩,
      ⟨extendPacket8 0x23, extendPacket8 0x1b, extendPacket8 0x1221⟩], [
      ⟨0, 1, extendPacket8 0xaad⟩,
      ⟨0, 2, extendPacket8 0x82f⟩,
      ⟨0, 3, extendPacket8 0x1004⟩,
      ⟨0, 4, extendPacket8 0x805⟩,
      ⟨1, 2, extendPacket8 0x2a8⟩,
      ⟨1, 3, extendPacket8 0x1aa9⟩,
      ⟨1, 4, extendPacket8 0x410⟩,
      ⟨2, 3, extendPacket8 0x82f⟩,
      ⟨2, 4, extendPacket8 0x43a⟩,
      ⟨3, 4, extendPacket8 0xc15⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x15, extendPacket8 0x15, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x24, extendPacket8 0x1c, extendPacket8 0x1818⟩,
      ⟨extendPacket8 0x55, extendPacket8 0x1d, extendPacket8 0x505⟩,
      ⟨extendPacket8 0x77, extendPacket8 0x1f, extendPacket8 0x1414⟩], [
      ⟨0, 1, extendPacket8 0x78⟩,
      ⟨0, 2, extendPacket8 0x2a⟩,
      ⟨0, 3, extendPacket8 0x1801⟩,
      ⟨0, 4, extendPacket8 0x52⟩,
      ⟨1, 3, extendPacket8 0x113c⟩,
      ⟨1, 4, extendPacket8 0x410⟩,
      ⟨2, 3, extendPacket8 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x30, extendPacket8 0x10, extendPacket8 0x550⟩,
      ⟨extendPacket8 0x7a, extendPacket8 0x32, extendPacket8 0x4b0⟩,
      ⟨extendPacket8 0x62, extendPacket8 0xa, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x5e, extendPacket8 0x2e, extendPacket8 0x186⟩], [
      ⟨0, 1, extendPacket8 0x2a8⟩,
      ⟨0, 2, extendPacket8 0x48a4⟩,
      ⟨0, 5, extendPacket8 0x4a0c⟩,
      ⟨1, 2, extendPacket8 0x6113⟩,
      ⟨1, 3, extendPacket8 0x3e8⟩,
      ⟨1, 4, extendPacket8 0x7f8⟩,
      ⟨1, 5, extendPacket8 0x6113⟩,
      ⟨2, 3, extendPacket8 0x805⟩,
      ⟨2, 5, extendPacket8 0x20a0⟩,
      ⟨3, 5, extendPacket8 0xa87⟩,
      ⟨4, 5, extendPacket8 0x692⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x41, extendPacket8 0x11, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x12, extendPacket8 0x4422⟩,
      ⟨extendPacket8 0x63, extendPacket8 0x13, extendPacket8 0x33⟩], [
      ⟨0, 1, extendPacket8 0x40f3⟩,
      ⟨0, 4, extendPacket8 0x442⟩,
      ⟨1, 4, extendPacket8 0x410⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x59, extendPacket8 0x29, extendPacket8 0x285⟩,
      ⟨extendPacket8 0x7c, extendPacket8 0x2c, extendPacket8 0x120c⟩,
      ⟨extendPacket8 0x2f, extendPacket8 0x2f, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0xaad⟩,
      ⟨0, 2, extendPacket8 0x82f⟩,
      ⟨0, 3, extendPacket8 0x1004⟩,
      ⟨1, 2, extendPacket8 0x2208⟩,
      ⟨1, 3, extendPacket8 0x1801⟩,
      ⟨1, 5, extendPacket8 0x20a0⟩,
      ⟨2, 3, extendPacket8 0x805⟩,
      ⟨2, 5, extendPacket8 0x20a0⟩]⟩]⟩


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
theorem packet8_ok : packet8.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet8 = true)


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
def block8 : Section.Block 3 1470 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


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
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470

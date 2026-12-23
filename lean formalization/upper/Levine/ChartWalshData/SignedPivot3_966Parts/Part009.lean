import Levine.ChartWalshData.SignedPivot3_966Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket5 0x51, extendPacket5 0x41⟩,
    ⟨extendPacket5 0x62, extendPacket5 0x3022⟩,
    ⟨extendPacket5 0x74, extendPacket5 0x2e28⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x2a80⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x5644⟩,
    ⟨extendPacket5 0x70, extendPacket5 0x5650⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x5500⟩], [
    ⟨16, [
      ⟨extendPacket5 0x41, extendPacket5 0x31, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x58, extendPacket5 0x38, extendPacket5 0x2094⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x41, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x56, extendPacket5 0x46, extendPacket5 0x410a⟩,
      ⟨extendPacket5 0x54, extendPacket5 0x54, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0xa, extendPacket5 0x5a, extendPacket5 0x8a2⟩], [
      ⟨0, 2, extendPacket5 0x780⟩,
      ⟨0, 4, extendPacket5 0x43dd⟩,
      ⟨0, 5, extendPacket5 0x55⟩,
      ⟨0, 6, extendPacket5 0x549⟩,
      ⟨1, 2, extendPacket5 0x3ebe⟩,
      ⟨1, 3, extendPacket5 0x208a⟩,
      ⟨1, 4, extendPacket5 0x43a2⟩,
      ⟨1, 5, extendPacket5 0x20a0⟩,
      ⟨1, 6, extendPacket5 0x25bc⟩,
      ⟨2, 3, extendPacket5 0xf22⟩,
      ⟨2, 4, extendPacket5 0x416b⟩,
      ⟨2, 5, extendPacket5 0x2e3⟩,
      ⟨2, 6, extendPacket5 0x13a0⟩,
      ⟨3, 4, extendPacket5 0x51c⟩,
      ⟨3, 5, extendPacket5 0x29c⟩,
      ⟨3, 6, extendPacket5 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x48, extendPacket5 0x8, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x9, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x1b, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x1d, extendPacket5 0x2a8⟩], [
      ⟨0, 1, extendPacket5 0x20f5⟩,
      ⟨0, 2, extendPacket5 0x8f7⟩,
      ⟨0, 3, extendPacket5 0x29c⟩,
      ⟨1, 2, extendPacket5 0x393e⟩,
      ⟨1, 3, extendPacket5 0x20a0⟩,
      ⟨1, 4, extendPacket5 0x2a⟩,
      ⟨2, 3, extendPacket5 0x20a0⟩,
      ⟨2, 4, extendPacket5 0x1b28⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1d, extendPacket5 0x2d, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0x57, extendPacket5 0x37, extendPacket5 0x140a⟩,
      ⟨extendPacket5 0x40, extendPacket5 0x40, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x53, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x1169⟩,
      ⟨0, 2, extendPacket5 0x2e3⟩,
      ⟨0, 3, extendPacket5 0x55⟩,
      ⟨0, 4, extendPacket5 0x4141⟩,
      ⟨0, 5, extendPacket5 0x2c9⟩,
      ⟨0, 6, extendPacket5 0x549⟩,
      ⟨1, 2, extendPacket5 0x270a⟩,
      ⟨1, 3, extendPacket5 0x223c⟩,
      ⟨1, 4, extendPacket5 0x13a0⟩,
      ⟨1, 5, extendPacket5 0x1143⟩,
      ⟨1, 6, extendPacket5 0x1116⟩,
      ⟨2, 3, extendPacket5 0x223c⟩,
      ⟨2, 4, extendPacket5 0x46eb⟩,
      ⟨2, 5, extendPacket5 0x780⟩,
      ⟨2, 6, extendPacket5 0x1696⟩,
      ⟨3, 4, extendPacket5 0x4141⟩,
      ⟨4, 5, extendPacket5 0x4141⟩,
      ⟨4, 6, extendPacket5 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x47, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x48, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x55, extendPacket5 0x528⟩,
      ⟨extendPacket5 0x5b, extendPacket5 0x5b, extendPacket5 0x8a2⟩], [
      ⟨0, 3, extendPacket5 0x29c⟩,
      ⟨0, 6, extendPacket5 0x51c⟩,
      ⟨1, 2, extendPacket5 0x332a⟩,
      ⟨1, 3, extendPacket5 0x208a⟩,
      ⟨1, 4, extendPacket5 0x2a⟩,
      ⟨2, 3, extendPacket5 0x2d34⟩,
      ⟨2, 4, extendPacket5 0x1b28⟩,
      ⟨2, 6, extendPacket5 0x780⟩,
      ⟨3, 4, extendPacket5 0x780⟩,
      ⟨3, 6, extendPacket5 0x51c⟩,
      ⟨4, 6, extendPacket5 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x59, extendPacket5 0x49, extendPacket5 0x3300⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x4e, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x1c, extendPacket5 0x5c, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x52, extendPacket5 0x62, extendPacket5 0x1122⟩], [
      ⟨0, 1, extendPacket5 0x319c⟩,
      ⟨0, 2, extendPacket5 0x780⟩,
      ⟨0, 6, extendPacket5 0x51c⟩,
      ⟨1, 2, extendPacket5 0x7aa⟩,
      ⟨1, 3, extendPacket5 0x31b6⟩,
      ⟨1, 4, extendPacket5 0x2c9⟩,
      ⟨1, 5, extendPacket5 0x1143⟩,
      ⟨1, 6, extendPacket5 0x51c⟩,
      ⟨2, 3, extendPacket5 0x2216⟩,
      ⟨2, 4, extendPacket5 0x1169⟩,
      ⟨2, 5, extendPacket5 0x563⟩,
      ⟨2, 6, extendPacket5 0x1696⟩,
      ⟨3, 4, extendPacket5 0x780⟩,
      ⟨3, 6, extendPacket5 0x51c⟩,
      ⟨4, 6, extendPacket5 0x2c9⟩,
      ⟨5, 6, extendPacket5 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3, extendPacket5 0x63, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x65, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x1a, extendPacket5 0x6a, extendPacket5 0x1860⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x6c, extendPacket5 0x78⟩], [
      ⟨0, 1, extendPacket5 0x1169⟩,
      ⟨0, 2, extendPacket5 0xa6b⟩,
      ⟨0, 5, extendPacket5 0x29c⟩,
      ⟨1, 2, extendPacket5 0x2d34⟩,
      ⟨1, 3, extendPacket5 0x3300⟩,
      ⟨1, 4, extendPacket5 0x2c9⟩,
      ⟨1, 5, extendPacket5 0x55⟩,
      ⟨1, 6, extendPacket5 0x51c⟩,
      ⟨2, 3, extendPacket5 0x2d1e⟩,
      ⟨2, 4, extendPacket5 0x1143⟩,
      ⟨2, 5, extendPacket5 0x55⟩,
      ⟨2, 6, extendPacket5 0x1116⟩,
      ⟨3, 4, extendPacket5 0x549⟩,
      ⟨3, 5, extendPacket5 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x12, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x14, extendPacket5 0x2828⟩], [
      ⟨1, 2, extendPacket5 0x393e⟩,
      ⟨1, 4, extendPacket5 0x2a⟩,
      ⟨2, 4, extendPacket5 0x1b28⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x5e, extendPacket5 0xe, extendPacket5 0x3480⟩,
      ⟨extendPacket5 0x53, extendPacket5 0x13, extendPacket5 0x2424⟩,
      ⟨extendPacket5 0x5c, extendPacket5 0x1c, extendPacket5 0x10a4⟩], [
      ⟨0, 1, extendPacket5 0x20a0⟩,
      ⟨0, 2, extendPacket5 0x780⟩,
      ⟨0, 4, extendPacket5 0x29c⟩,
      ⟨1, 2, extendPacket5 0x13a0⟩,
      ⟨1, 3, extendPacket5 0x29c⟩,
      ⟨1, 4, extendPacket5 0x319c⟩,
      ⟨2, 3, extendPacket5 0x2720⟩,
      ⟨2, 4, extendPacket5 0x1696⟩,
      ⟨3, 4, extendPacket5 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x12, extendPacket5 0x22, extendPacket5 0x2442⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x24, extendPacket5 0x2850⟩,
      ⟨extendPacket5 0x5a, extendPacket5 0x2a, extendPacket5 0xc12⟩], [
      ⟨1, 2, extendPacket5 0xa14⟩,
      ⟨1, 3, extendPacket5 0x2216⟩,
      ⟨1, 5, extendPacket5 0x55⟩,
      ⟨2, 3, extendPacket5 0x2802⟩,
      ⟨2, 5, extendPacket5 0x55⟩,
      ⟨3, 4, extendPacket5 0x549⟩,
      ⟨3, 5, extendPacket5 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x6, extendPacket5 0x36, extendPacket5 0x606⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x39, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x3f, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x7f⟩,
      ⟨0, 2, extendPacket5 0x563⟩,
      ⟨0, 4, extendPacket5 0x29c⟩,
      ⟨1, 3, extendPacket5 0x2b6⟩,
      ⟨1, 4, extendPacket5 0x55⟩,
      ⟨2, 3, extendPacket5 0x2b6⟩,
      ⟨2, 4, extendPacket5 0x55⟩,
      ⟨3, 4, extendPacket5 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x55, extendPacket5 0x25, extendPacket5 0x4830⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x2b, extendPacket5 0x4830⟩], [
      ⟨1, 2, extendPacket5 0x2ab4⟩,
      ⟨1, 3, extendPacket5 0x223c⟩,
      ⟨1, 4, extendPacket5 0x4141⟩,
      ⟨1, 5, extendPacket5 0x55⟩,
      ⟨2, 3, extendPacket5 0x2802⟩,
      ⟨2, 4, extendPacket5 0x4141⟩,
      ⟨2, 5, extendPacket5 0x55⟩,
      ⟨3, 4, extendPacket5 0x4141⟩,
      ⟨3, 5, extendPacket5 0x55⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 3 966 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 966 ledger0.rates packet5 = true)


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
def block5 : Section.Block 3 966 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966

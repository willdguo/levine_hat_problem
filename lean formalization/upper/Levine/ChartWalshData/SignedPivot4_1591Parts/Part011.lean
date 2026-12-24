import Levine.ChartWalshData.SignedPivot4_1591Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 1591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1591 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 1591 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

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

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x26], 7, ![
    ⟨extendPacket6 0x51, extendPacket6 0x5f41⟩,
    ⟨extendPacket6 0xf2, extendPacket6 0x5f02⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0xa4, extendPacket6 0x4b08⟩,
    ⟨extendPacket6 0x40, extendPacket6 0xa10⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x3320⟩], [
    ⟨16, [
      ⟨extendPacket6 0x59, extendPacket6 0x5, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x13, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0x22, extendPacket6 0x6a, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x6e, extendPacket6 0x8a2⟩], [
      ⟨0, 1, extendPacket6 0x41⟩,
      ⟨0, 2, extendPacket6 0x29d1⟩,
      ⟨0, 3, extendPacket6 0xa20⟩,
      ⟨0, 4, extendPacket6 0xa61⟩,
      ⟨0, 5, extendPacket6 0xa20⟩,
      ⟨0, 6, extendPacket6 0xf08⟩,
      ⟨1, 2, extendPacket6 0x1ab⟩,
      ⟨1, 6, extendPacket6 0x2588⟩,
      ⟨2, 3, extendPacket6 0x20a0⟩,
      ⟨2, 5, extendPacket6 0x20a0⟩,
      ⟨2, 6, extendPacket6 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1, extendPacket6 0x29, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x2d, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x25, extendPacket6 0x79, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x7d, extendPacket6 0x2d⟩], [
      ⟨0, 2, extendPacket6 0x225a⟩,
      ⟨0, 4, extendPacket6 0x1420⟩,
      ⟨0, 6, extendPacket6 0x2698⟩,
      ⟨2, 4, extendPacket6 0x528⟩,
      ⟨2, 5, extendPacket6 0x310⟩,
      ⟨2, 6, extendPacket6 0x528⟩,
      ⟨4, 6, extendPacket6 0x1993⟩,
      ⟨5, 6, extendPacket6 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x8, extendPacket6 0x4, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x43, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0x2b, extendPacket6 0x47, extendPacket6 0x40a1⟩], [
      ⟨0, 1, extendPacket6 0x4120⟩,
      ⟨0, 2, extendPacket6 0x1ab⟩,
      ⟨0, 6, extendPacket6 0x6180⟩,
      ⟨1, 2, extendPacket6 0x20a0⟩,
      ⟨2, 6, extendPacket6 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x18, extendPacket6 0xc, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x24, extendPacket6 0x50, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x2c, extendPacket6 0x54, extendPacket6 0x2a8⟩], [
      ⟨0, 2, extendPacket6 0x930⟩,
      ⟨0, 3, extendPacket6 0xa20⟩,
      ⟨0, 4, extendPacket6 0x1e00⟩,
      ⟨0, 6, extendPacket6 0x310⟩,
      ⟨2, 3, extendPacket6 0x20a0⟩,
      ⟨2, 4, extendPacket6 0x2588⟩,
      ⟨2, 6, extendPacket6 0x20a0⟩,
      ⟨4, 6, extendPacket6 0x1993⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x80, extendPacket6 0x40, extendPacket6 0x3300⟩,
      ⟨extendPacket6 0xe5, extendPacket6 0x19, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0xa2, extendPacket6 0x2a, extendPacket6 0x4114⟩,
      ⟨extendPacket6 0xaa, extendPacket6 0x2e, extendPacket6 0x2094⟩,
      ⟨extendPacket6 0x4f, extendPacket6 0x37, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0xa5, extendPacket6 0x39, extendPacket6 0x120c⟩,
      ⟨extendPacket6 0xc9, extendPacket6 0x4d, extendPacket6 0x10a4⟩,
      ⟨extendPacket6 0x6a, extendPacket6 0x4e, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x3b, extendPacket6 0x4f, extendPacket6 0x40a1⟩], [
      ⟨0, 1, extendPacket6 0x569⟩,
      ⟨0, 2, extendPacket6 0x76f1⟩,
      ⟨0, 3, extendPacket6 0x16da⟩,
      ⟨0, 4, extendPacket6 0x793⟩,
      ⟨0, 5, extendPacket6 0x54ea⟩,
      ⟨0, 6, extendPacket6 0x6613⟩,
      ⟨1, 2, extendPacket6 0x20a0⟩,
      ⟨1, 4, extendPacket6 0x1ab⟩,
      ⟨1, 5, extendPacket6 0x1ab⟩,
      ⟨1, 6, extendPacket6 0x1ab⟩,
      ⟨2, 3, extendPacket6 0x20a0⟩,
      ⟨2, 4, extendPacket6 0x528⟩,
      ⟨2, 5, extendPacket6 0x23b0⟩,
      ⟨2, 6, extendPacket6 0x2588⟩,
      ⟨3, 4, extendPacket6 0x1ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x49, extendPacket6 0xd, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0xac, extendPacket6 0x14, extendPacket6 0x3480⟩,
      ⟨extendPacket6 0x46, extendPacket6 0x1a, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x1f, extendPacket6 0x1f, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x21, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0xf4, extendPacket6 0x38, extendPacket6 0x4114⟩,
      ⟨extendPacket6 0x41, extendPacket6 0x9, extendPacket6 0x505⟩,
      ⟨extendPacket6 0x4e, extendPacket6 0x1e, extendPacket6 0x186⟩,
      ⟨extendPacket6 0xfb, extendPacket6 0x2f, extendPacket6 0x505⟩], [
      ⟨0, 1, extendPacket6 0x1461⟩,
      ⟨0, 2, extendPacket6 0x1420⟩,
      ⟨0, 3, extendPacket6 0x5293⟩,
      ⟨0, 4, extendPacket6 0x43da⟩,
      ⟨0, 5, extendPacket6 0x310⟩,
      ⟨0, 6, extendPacket6 0x2588⟩,
      ⟨1, 2, extendPacket6 0x210b⟩,
      ⟨1, 6, extendPacket6 0x2588⟩,
      ⟨2, 3, extendPacket6 0x20a0⟩,
      ⟨2, 4, extendPacket6 0x2588⟩,
      ⟨3, 5, extendPacket6 0x2bb⟩,
      ⟨4, 5, extendPacket6 0x310⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x19, extendPacket6 0x25, extendPacket6 0x891⟩,
      ⟨extendPacket6 0x50, extendPacket6 0x28, extendPacket6 0xa14⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x36, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x3a, extendPacket6 0x618⟩,
      ⟨extendPacket6 0xf3, extendPacket6 0x2b, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x47, extendPacket6 0x33, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0xc1, extendPacket6 0x49, extendPacket6 0x2424⟩,
      ⟨extendPacket6 0x62, extendPacket6 0x4a, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x33, extendPacket6 0x4b, extendPacket6 0x2121⟩], [
      ⟨0, 1, extendPacket6 0x793⟩,
      ⟨0, 2, extendPacket6 0x4aab⟩,
      ⟨0, 3, extendPacket6 0x4aea⟩,
      ⟨0, 4, extendPacket6 0x5069⟩,
      ⟨0, 5, extendPacket6 0x45a3⟩,
      ⟨0, 6, extendPacket6 0x4c93⟩,
      ⟨1, 2, extendPacket6 0x20a0⟩,
      ⟨1, 3, extendPacket6 0x1ab⟩,
      ⟨1, 4, extendPacket6 0x483⟩,
      ⟨1, 5, extendPacket6 0x1ab⟩,
      ⟨1, 6, extendPacket6 0x1ab⟩,
      ⟨2, 3, extendPacket6 0x210b⟩,
      ⟨2, 4, extendPacket6 0x20a0⟩,
      ⟨2, 5, extendPacket6 0x221b⟩,
      ⟨2, 6, extendPacket6 0x210b⟩,
      ⟨3, 4, extendPacket6 0x1ab⟩,
      ⟨3, 5, extendPacket6 0x2bb⟩,
      ⟨4, 5, extendPacket6 0x310⟩,
      ⟨4, 6, extendPacket6 0x1993⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xf5, extendPacket6 0x11, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0x56, extendPacket6 0x12, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0xf, extendPacket6 0x17, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0x17, extendPacket6 0x1b, extendPacket6 0x909⟩,
      ⟨extendPacket6 0xfd, extendPacket6 0x15, extendPacket6 0x909⟩], [
      ⟨0, 1, extendPacket6 0x1cfa⟩,
      ⟨0, 2, extendPacket6 0x287a⟩,
      ⟨0, 3, extendPacket6 0x89b⟩,
      ⟨0, 4, extendPacket6 0x528⟩,
      ⟨0, 6, extendPacket6 0x2588⟩,
      ⟨1, 2, extendPacket6 0x210b⟩,
      ⟨1, 4, extendPacket6 0x528⟩,
      ⟨1, 6, extendPacket6 0x2588⟩,
      ⟨3, 4, extendPacket6 0x1ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xa4, extendPacket6 0x10, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x16, extendPacket6 0x32, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x72, extendPacket6 0x42, extendPacket6 0x4422⟩,
      ⟨extendPacket6 0x7a, extendPacket6 0x46, extendPacket6 0x1122⟩], [
      ⟨0, 1, extendPacket6 0x4b00⟩,
      ⟨0, 2, extendPacket6 0x1108⟩,
      ⟨0, 4, extendPacket6 0x5500⟩,
      ⟨0, 5, extendPacket6 0x1e00⟩,
      ⟨0, 6, extendPacket6 0x5500⟩,
      ⟨1, 2, extendPacket6 0x210b⟩,
      ⟨1, 6, extendPacket6 0x2588⟩,
      ⟨2, 6, extendPacket6 0x528⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591

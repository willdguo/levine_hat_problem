import Levine.ChartWalshData.SignedPivot3_915Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 7 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 7 0 [0x39], 6, ![
    ⟨extendPacket8 0x32, extendPacket8 0x6532⟩,
    ⟨extendPacket8 0x44, extendPacket8 0x3c38⟩,
    ⟨extendPacket8 0x51, extendPacket8 0x1101⟩,
    ⟨extendPacket8 0x70, extendPacket8 0x4714⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x4440⟩,
    ⟨extendPacket8 0x68, extendPacket8 0x3880⟩], [
    ⟨16, [
      ⟨extendPacket8 0x42, extendPacket8 0x9, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x13, extendPacket8 0xd, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x11, extendPacket8 0x14, extendPacket8 0x1441⟩,
      ⟨extendPacket8 0x17, extendPacket8 0x1f, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x2c, extendPacket8 0x22, extendPacket8 0x4b0⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x25, extendPacket8 0x33⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x2e, extendPacket8 0x2a8⟩], [
      ⟨0, 1, extendPacket8 0x1e⟩,
      ⟨0, 2, extendPacket8 0x3453⟩,
      ⟨0, 3, extendPacket8 0x64a⟩,
      ⟨0, 4, extendPacket8 0x44e⟩,
      ⟨0, 5, extendPacket8 0x563⟩,
      ⟨1, 2, extendPacket8 0x991⟩,
      ⟨1, 3, extendPacket8 0x1b02⟩,
      ⟨1, 4, extendPacket8 0x14d9⟩,
      ⟨1, 5, extendPacket8 0x1e⟩,
      ⟨2, 3, extendPacket8 0x21a⟩,
      ⟨2, 5, extendPacket8 0x98f⟩,
      ⟨3, 4, extendPacket8 0x450⟩,
      ⟨3, 5, extendPacket8 0xa92⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x6, extendPacket8 0xb, extendPacket8 0x1e⟩,
      ⟨extendPacket8 0x4, extendPacket8 0x12, extendPacket8 0x78⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x19, extendPacket8 0x66⟩], [
      ⟨0, 1, extendPacket8 0x416b⟩,
      ⟨0, 3, extendPacket8 0x450⟩,
      ⟨0, 4, extendPacket8 0x44e⟩,
      ⟨1, 3, extendPacket8 0x12d⟩,
      ⟨1, 4, extendPacket8 0x4058⟩,
      ⟨3, 4, extendPacket8 0x44e⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x15, extendPacket8 0x6, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x27, extendPacket8 0x7, extendPacket8 0x4803⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x23, extendPacket8 0x410a⟩], [
      ⟨0, 1, extendPacket8 0x888⟩,
      ⟨0, 2, extendPacket8 0x415f⟩,
      ⟨0, 5, extendPacket8 0x415f⟩,
      ⟨1, 2, extendPacket8 0x1e⟩,
      ⟨1, 5, extendPacket8 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x18, extendPacket8 0x28, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0xf, extendPacket8 0x37, extendPacket8 0x4c8⟩,
      ⟨extendPacket8 0x9, extendPacket8 0x3c, extendPacket8 0x2d0⟩,
      ⟨extendPacket8 0x44, extendPacket8 0x2, extendPacket8 0x1818⟩], [
      ⟨0, 1, extendPacket8 0x218d⟩,
      ⟨0, 2, extendPacket8 0x450⟩,
      ⟨0, 4, extendPacket8 0x450⟩,
      ⟨0, 5, extendPacket8 0x2094⟩,
      ⟨1, 2, extendPacket8 0x1e⟩,
      ⟨1, 3, extendPacket8 0x1190⟩,
      ⟨1, 4, extendPacket8 0x44e⟩,
      ⟨1, 5, extendPacket8 0x388b⟩,
      ⟨2, 3, extendPacket8 0x21a⟩,
      ⟨3, 4, extendPacket8 0x64a⟩,
      ⟨3, 5, extendPacket8 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x1a, extendPacket8 0x31, extendPacket8 0x1122⟩,
      ⟨extendPacket8 0x63, extendPacket8 0x5, extendPacket8 0x33⟩,
      ⟨extendPacket8 0x70, extendPacket8 0x8, extendPacket8 0x4114⟩,
      ⟨extendPacket8 0x21, extendPacket8 0xc, extendPacket8 0x5005⟩], [
      ⟨0, 1, extendPacket8 0x3895⟩,
      ⟨0, 2, extendPacket8 0x416b⟩,
      ⟨0, 4, extendPacket8 0x133⟩,
      ⟨0, 5, extendPacket8 0x292f⟩,
      ⟨1, 2, extendPacket8 0x1190⟩,
      ⟨1, 3, extendPacket8 0x1190⟩,
      ⟨1, 4, extendPacket8 0x1097⟩,
      ⟨1, 5, extendPacket8 0x3003⟩,
      ⟨2, 3, extendPacket8 0x107⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x65, extendPacket8 0xe, extendPacket8 0x2d⟩,
      ⟨extendPacket8 0x57, extendPacket8 0xf, extendPacket8 0x1e⟩,
      ⟨extendPacket8 0x23, extendPacket8 0x15, extendPacket8 0x33⟩], [
      ⟨0, 1, extendPacket8 0x2a⟩,
      ⟨0, 2, extendPacket8 0x119⟩,
      ⟨0, 3, extendPacket8 0x107⟩,
      ⟨0, 4, extendPacket8 0x133⟩,
      ⟨1, 2, extendPacket8 0x107⟩,
      ⟨1, 3, extendPacket8 0x133⟩,
      ⟨2, 3, extendPacket8 0x119⟩,
      ⟨2, 4, extendPacket8 0x107⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x72, extendPacket8 0x11, extendPacket8 0x2112⟩,
      ⟨extendPacket8 0x74, extendPacket8 0x1a, extendPacket8 0x210c⟩,
      ⟨extendPacket8 0x46, extendPacket8 0x1b, extendPacket8 0x1e⟩], [
      ⟨0, 1, extendPacket8 0x208a⟩,
      ⟨0, 3, extendPacket8 0x21a7⟩,
      ⟨1, 3, extendPacket8 0x133⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 3 915 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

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

end Levine.ChartWalshPrice.SignedPivot3_915

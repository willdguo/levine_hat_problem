import Levine.ChartWalshData.SignedPivot4_4678Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 4678 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4678 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 4678 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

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

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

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
    ⟨extendPacket5 0xc2, extendPacket5 0x5602⟩,
    ⟨extendPacket5 0xd4, extendPacket5 0x4808⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x1404⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x140⟩,
    ⟨extendPacket5 0x50, extendPacket5 0x1410⟩,
    ⟨extendPacket5 0xa0, extendPacket5 0x2520⟩], [
    ⟨16, [
      ⟨extendPacket5 0x27, extendPacket5 0x7, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x27, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x60, extendPacket5 0x30, extendPacket5 0x1144⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x59, extendPacket5 0xa14⟩,
      ⟨extendPacket5 0x70, extendPacket5 0x60, extendPacket5 0x550⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x71, extendPacket5 0x5500⟩], [
      ⟨0, 1, extendPacket5 0x443c⟩,
      ⟨0, 3, extendPacket5 0x443c⟩,
      ⟨0, 4, extendPacket5 0x443c⟩,
      ⟨0, 5, extendPacket5 0x408b⟩,
      ⟨0, 6, extendPacket5 0x501c⟩,
      ⟨1, 3, extendPacket5 0xf5d⟩,
      ⟨1, 4, extendPacket5 0x4209⟩,
      ⟨1, 5, extendPacket5 0x282⟩,
      ⟨1, 6, extendPacket5 0x4209⟩,
      ⟨2, 3, extendPacket5 0x4b61⟩,
      ⟨2, 4, extendPacket5 0x4803⟩,
      ⟨2, 6, extendPacket5 0x4803⟩,
      ⟨3, 4, extendPacket5 0x557⟩,
      ⟨3, 6, extendPacket5 0x557⟩,
      ⟨4, 5, extendPacket5 0x557⟩,
      ⟨4, 6, extendPacket5 0x4b7⟩,
      ⟨5, 6, extendPacket5 0x557⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd3, extendPacket5 0x23, extendPacket5 0x303⟩,
      ⟨extendPacket5 0xf4, extendPacket5 0x24, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x28, extendPacket5 0x28, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x2f, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x18, extendPacket5 0x58, extendPacket5 0x780⟩], [
      ⟨0, 2, extendPacket5 0x408b⟩,
      ⟨0, 3, extendPacket5 0x4209⟩,
      ⟨0, 5, extendPacket5 0x1e0⟩,
      ⟨1, 2, extendPacket5 0xa0a⟩,
      ⟨1, 3, extendPacket5 0xa0a⟩,
      ⟨1, 5, extendPacket5 0x7d5⟩,
      ⟨2, 3, extendPacket5 0xa0a⟩,
      ⟨3, 4, extendPacket5 0x282⟩,
      ⟨3, 5, extendPacket5 0x1e0⟩,
      ⟨3, 6, extendPacket5 0x282⟩,
      ⟨4, 7, extendPacket5 0x15c0⟩,
      ⟨6, 7, extendPacket5 0x15c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0xe, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x21, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x29, extendPacket5 0x20c1⟩], [
      ⟨0, 3, extendPacket5 0x61cb⟩,
      ⟨0, 5, extendPacket5 0x443c⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0x29c8⟩,
      ⟨1, 5, extendPacket5 0x635⟩,
      ⟨2, 3, extendPacket5 0x23c2⟩,
      ⟨3, 5, extendPacket5 0x23c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2f, extendPacket5 0xf, extendPacket5 0x140a⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x51, extendPacket5 0x1414⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x56, extendPacket5 0x1e⟩], [
      ⟨0, 1, extendPacket5 0x529e⟩,
      ⟨0, 2, extendPacket5 0x1ca8⟩,
      ⟨0, 3, extendPacket5 0x5a16⟩,
      ⟨0, 4, extendPacket5 0x501c⟩,
      ⟨0, 6, extendPacket5 0x501c⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0xc3f⟩,
      ⟨1, 4, extendPacket5 0x4b7⟩,
      ⟨1, 6, extendPacket5 0x4b7⟩,
      ⟨2, 3, extendPacket5 0x4209⟩,
      ⟨2, 4, extendPacket5 0x443c⟩,
      ⟨2, 6, extendPacket5 0x443c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x56, extendPacket5 0x16, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x79, extendPacket5 0xa41⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x7f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x408b⟩,
      ⟨0, 3, extendPacket5 0xa0a⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0x362⟩,
      ⟨1, 5, extendPacket5 0x362⟩,
      ⟨1, 6, extendPacket5 0x282⟩,
      ⟨2, 3, extendPacket5 0x968⟩,
      ⟨2, 5, extendPacket5 0x968⟩,
      ⟨2, 6, extendPacket5 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x22, extendPacket5 0x92, extendPacket5 0x606⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x93, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x95, extendPacket5 0x505⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x4803⟩,
      ⟨0, 3, extendPacket5 0xa0a⟩,
      ⟨0, 4, extendPacket5 0x443c⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0x968⟩,
      ⟨1, 4, extendPacket5 0x443c⟩,
      ⟨2, 3, extendPacket5 0x362⟩,
      ⟨2, 4, extendPacket5 0x4b7⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x8, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x501c⟩,
      ⟨0, 2, extendPacket5 0x1420⟩,
      ⟨0, 3, extendPacket5 0x501c⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0x635⟩,
      ⟨2, 3, extendPacket5 0x4803⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xe, extendPacket5 0x5e, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x76, extendPacket5 0x1e⟩], [
      ⟨0, 1, extendPacket5 0x443c⟩,
      ⟨0, 3, extendPacket5 0x443c⟩,
      ⟨0, 5, extendPacket5 0x443c⟩,
      ⟨1, 2, extendPacket5 0x4a81⟩,
      ⟨1, 3, extendPacket5 0xc3f⟩,
      ⟨1, 5, extendPacket5 0x4b7⟩,
      ⟨2, 3, extendPacket5 0x4209⟩,
      ⟨2, 5, extendPacket5 0x408b⟩,
      ⟨3, 4, extendPacket5 0x557⟩,
      ⟨3, 6, extendPacket5 0x557⟩,
      ⟨4, 5, extendPacket5 0x4b7⟩,
      ⟨4, 7, extendPacket5 0x15c0⟩,
      ⟨5, 6, extendPacket5 0x4b7⟩,
      ⟨6, 7, extendPacket5 0x15c0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678

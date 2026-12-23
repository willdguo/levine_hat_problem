import Levine.ChartWalshData.SignedPivot3_676Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket6 0x11, extendPacket6 0x5541⟩,
    ⟨extendPacket6 0x62, extendPacket6 0x4302⟩,
    ⟨extendPacket6 0x74, extendPacket6 0x5d08⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x2404⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x160⟩,
    ⟨extendPacket6 0x50, extendPacket6 0x2410⟩], [
    ⟨16, [
      ⟨extendPacket6 0x51, extendPacket6 0x11, extendPacket6 0x1144⟩,
      ⟨extendPacket6 0x5e, extendPacket6 0x1e, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x42, extendPacket6 0x22, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0x53, extendPacket6 0x23, extendPacket6 0x1221⟩,
      ⟨extendPacket6 0x5b, extendPacket6 0x2b, extendPacket6 0x40a1⟩], [
      ⟨0, 1, extendPacket6 0x10e8⟩,
      ⟨0, 2, extendPacket6 0x536⟩,
      ⟨0, 3, extendPacket6 0x67ab⟩,
      ⟨0, 4, extendPacket6 0x307c⟩,
      ⟨0, 5, extendPacket6 0x51c8⟩,
      ⟨1, 2, extendPacket6 0x282⟩,
      ⟨1, 3, extendPacket6 0x536⟩,
      ⟨1, 4, extendPacket6 0x536⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0x282⟩,
      ⟨2, 4, extendPacket6 0x536⟩,
      ⟨3, 4, extendPacket6 0x49d⟩,
      ⟨3, 5, extendPacket6 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x54, extendPacket6 0x24, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x45, extendPacket6 0x25, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x5c, extendPacket6 0x2c, extendPacket6 0x348⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x32, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x33, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x1143⟩,
      ⟨0, 2, extendPacket6 0x19cb⟩,
      ⟨0, 3, extendPacket6 0x215e⟩,
      ⟨0, 4, extendPacket6 0x1143⟩,
      ⟨1, 3, extendPacket6 0x329⟩,
      ⟨1, 4, extendPacket6 0x329⟩,
      ⟨1, 5, extendPacket6 0x61⟩,
      ⟨2, 3, extendPacket6 0x329⟩,
      ⟨2, 5, extendPacket6 0x61⟩,
      ⟨4, 5, extendPacket6 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0xe, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0xf, extendPacket6 0xf, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x56, extendPacket6 0x16, extendPacket6 0x120c⟩,
      ⟨extendPacket6 0x59, extendPacket6 0x19, extendPacket6 0x285⟩], [
      ⟨0, 1, extendPacket6 0x61f⟩,
      ⟨0, 2, extendPacket6 0xc15⟩,
      ⟨0, 3, extendPacket6 0x1c9c⟩,
      ⟨0, 4, extendPacket6 0x301d⟩,
      ⟨1, 2, extendPacket6 0x7b4⟩,
      ⟨1, 3, extendPacket6 0x7b4⟩,
      ⟨1, 4, extendPacket6 0x49d⟩,
      ⟨2, 3, extendPacket6 0x1ab⟩,
      ⟨2, 4, extendPacket6 0x49d⟩,
      ⟨3, 4, extendPacket6 0x49d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x11, extendPacket6 0x1, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x9, extendPacket6 0xa41⟩], [
      ⟨0, 1, extendPacket6 0x4120⟩,
      ⟨0, 2, extendPacket6 0x4120⟩,
      ⟨0, 3, extendPacket6 0x61⟩,
      ⟨1, 2, extendPacket6 0xba1⟩,
      ⟨1, 3, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x5f, extendPacket6 0x4f, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x51, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x56, extendPacket6 0x1e⟩], [
      ⟨0, 1, extendPacket6 0x2e3⟩,
      ⟨0, 2, extendPacket6 0x8e9⟩,
      ⟨0, 3, extendPacket6 0xa6b⟩,
      ⟨0, 4, extendPacket6 0x557⟩,
      ⟨0, 6, extendPacket6 0x536⟩,
      ⟨1, 2, extendPacket6 0x7b4⟩,
      ⟨1, 3, extendPacket6 0x536⟩,
      ⟨1, 4, extendPacket6 0x536⟩,
      ⟨1, 6, extendPacket6 0x49d⟩,
      ⟨2, 3, extendPacket6 0x329⟩,
      ⟨2, 4, extendPacket6 0x49d⟩,
      ⟨2, 6, extendPacket6 0x536⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x16, extendPacket6 0x6, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x8, extendPacket6 0x1e00⟩], [
      ⟨0, 1, extendPacket6 0x1414⟩,
      ⟨0, 2, extendPacket6 0x1414⟩,
      ⟨0, 3, extendPacket6 0x1414⟩,
      ⟨1, 2, extendPacket6 0xba1⟩,
      ⟨1, 3, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x14, extendPacket6 0x34, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x35, extendPacket6 0x2828⟩], [
      ⟨0, 1, extendPacket6 0x348⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 3, extendPacket6 0x2216⟩,
      ⟨0, 5, extendPacket6 0x4120⟩,
      ⟨1, 5, extendPacket6 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xa, extendPacket6 0x3a, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x3b, extendPacket6 0x8a2⟩], [
      ⟨0, 1, extendPacket6 0x1ca⟩,
      ⟨0, 3, extendPacket6 0x888⟩,
      ⟨0, 5, extendPacket6 0x4120⟩,
      ⟨1, 5, extendPacket6 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1c, extendPacket6 0x3c, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x3d, extendPacket6 0x2a8⟩], [
      ⟨0, 1, extendPacket6 0x348⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 3, extendPacket6 0x888⟩,
      ⟨0, 5, extendPacket6 0x4120⟩,
      ⟨1, 5, extendPacket6 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x57, extendPacket6 0x47, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x58, extendPacket6 0x48, extendPacket6 0x4b00⟩], [
      ⟨0, 1, extendPacket6 0x4120⟩,
      ⟨0, 2, extendPacket6 0x4120⟩,
      ⟨0, 3, extendPacket6 0x4b2a⟩,
      ⟨1, 2, extendPacket6 0xba1⟩,
      ⟨1, 3, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x17, extendPacket6 0x57, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x58, extendPacket6 0x4b00⟩], [
      ⟨0, 1, extendPacket6 0x4120⟩,
      ⟨0, 2, extendPacket6 0x4120⟩,
      ⟨0, 3, extendPacket6 0x4b2a⟩,
      ⟨1, 2, extendPacket6 0xba1⟩,
      ⟨1, 3, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x923⟩]⟩]⟩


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
theorem packet6_ok : packet6.valid 3 676 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 676 ledger0.rates packet6 = true)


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
def block6 : Section.Block 3 676 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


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
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676

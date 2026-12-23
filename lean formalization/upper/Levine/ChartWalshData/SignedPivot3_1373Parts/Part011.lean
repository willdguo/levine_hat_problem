import Levine.ChartWalshData.SignedPivot3_1373Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x1a], 6, ![
    ⟨extendPacket7 0x19, extendPacket7 0x2a81⟩,
    ⟨extendPacket7 0x44, extendPacket7 0x3c48⟩,
    ⟨extendPacket7 0x52, extendPacket7 0x2202⟩,
    ⟨extendPacket7 0x60, extendPacket7 0x4504⟩,
    ⟨extendPacket7 0x38, extendPacket7 0x7ee0⟩,
    ⟨extendPacket7 0x78, extendPacket7 0x3ad0⟩], [
    ⟨16, [
      ⟨extendPacket7 0x19, extendPacket7 0x1, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0xf, extendPacket7 0x7, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0x7c, extendPacket7 0x12, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x1b, extendPacket7 0xc21⟩], [
      ⟨0, 1, extendPacket7 0x888⟩,
      ⟨0, 2, extendPacket7 0x839⟩,
      ⟨0, 3, extendPacket7 0x839⟩,
      ⟨0, 4, extendPacket7 0xabb⟩,
      ⟨1, 2, extendPacket7 0x2e1d⟩,
      ⟨1, 3, extendPacket7 0x4470⟩,
      ⟨1, 4, extendPacket7 0x4408⟩,
      ⟨3, 4, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xa, extendPacket7 0x1c, extendPacket7 0x66⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x2e, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x4, extendPacket7 0x32, extendPacket7 0x78⟩], [
      ⟨0, 1, extendPacket7 0x282⟩,
      ⟨0, 4, extendPacket7 0xa0a⟩,
      ⟨0, 5, extendPacket7 0xa0a⟩,
      ⟨1, 2, extendPacket7 0x24b⟩,
      ⟨1, 3, extendPacket7 0x42c⟩,
      ⟨1, 4, extendPacket7 0xc6d⟩,
      ⟨1, 5, extendPacket7 0xca4⟩,
      ⟨2, 4, extendPacket7 0x233⟩,
      ⟨2, 5, extendPacket7 0x233⟩,
      ⟨3, 4, extendPacket7 0x42c⟩,
      ⟨3, 5, extendPacket7 0x454⟩,
      ⟨4, 5, extendPacket7 0x78⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x44, extendPacket7 0x2, extendPacket7 0x3048⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x6, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x24, extendPacket7 0xa, extendPacket7 0x4848⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0xd, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x6f, extendPacket7 0xf, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x888⟩,
      ⟨0, 2, extendPacket7 0x2802⟩,
      ⟨0, 3, extendPacket7 0x6600⟩,
      ⟨1, 2, extendPacket7 0x1414⟩,
      ⟨1, 3, extendPacket7 0x4470⟩,
      ⟨2, 3, extendPacket7 0x463b⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x3c, extendPacket7 0x22, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x29, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x5d, extendPacket7 0x3, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x79, extendPacket7 0x9, extendPacket7 0x780⟩], [
      ⟨0, 1, extendPacket7 0x61f⟩,
      ⟨0, 3, extendPacket7 0xabb⟩,
      ⟨0, 5, extendPacket7 0x233⟩,
      ⟨1, 3, extendPacket7 0x5c71⟩,
      ⟨1, 4, extendPacket7 0x4095⟩,
      ⟨1, 5, extendPacket7 0x1038⟩,
      ⟨3, 5, extendPacket7 0x550⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xb, extendPacket7 0x35, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x3d, extendPacket7 0xb, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x32, extendPacket7 0xc, extendPacket7 0x606⟩], [
      ⟨0, 1, extendPacket7 0x233⟩,
      ⟨0, 2, extendPacket7 0xabb⟩,
      ⟨0, 3, extendPacket7 0xe97⟩,
      ⟨0, 4, extendPacket7 0xac3⟩,
      ⟨0, 5, extendPacket7 0xac3⟩,
      ⟨1, 2, extendPacket7 0xc15⟩,
      ⟨1, 3, extendPacket7 0xc15⟩,
      ⟨1, 4, extendPacket7 0xc15⟩,
      ⟨1, 5, extendPacket7 0xca4⟩,
      ⟨2, 3, extendPacket7 0x61f⟩,
      ⟨2, 4, extendPacket7 0x24b⟩,
      ⟨2, 5, extendPacket7 0x24b⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x76, extendPacket7 0xe, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x65, extendPacket7 0x13, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x73, extendPacket7 0x15, extendPacket7 0x2222⟩], [
      ⟨0, 1, extendPacket7 0xa0a⟩,
      ⟨0, 2, extendPacket7 0xa0a⟩,
      ⟨1, 2, extendPacket7 0x203b⟩,
      ⟨1, 3, extendPacket7 0x839⟩,
      ⟨1, 4, extendPacket7 0x839⟩,
      ⟨2, 3, extendPacket7 0x233⟩,
      ⟨2, 4, extendPacket7 0x233⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x38, extendPacket7 0x10, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x16, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x37, extendPacket7 0x17, extendPacket7 0xa0a⟩], [
      ⟨0, 1, extendPacket7 0x888⟩,
      ⟨0, 2, extendPacket7 0x282⟩,
      ⟨1, 2, extendPacket7 0x2a31⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x6a, extendPacket7 0x14, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x58, extendPacket7 0x18, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x1d, extendPacket7 0x1122⟩], [
      ⟨0, 1, extendPacket7 0x3664⟩,
      ⟨0, 2, extendPacket7 0x208a⟩,
      ⟨0, 3, extendPacket7 0x7aa⟩,
      ⟨0, 4, extendPacket7 0x78⟩,
      ⟨1, 2, extendPacket7 0x3e25⟩,
      ⟨1, 3, extendPacket7 0x841⟩,
      ⟨2, 3, extendPacket7 0x71b⟩,
      ⟨3, 4, extendPacket7 0x78⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 1373 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373

import Levine.ChartWalshData.SignedPivot4_3532Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3532 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3532 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xf1], 7, ![
    ⟨extendPacket4 0xa2, extendPacket4 0x6006⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7808⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x71, extendPacket4 0x5401⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x610⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x140⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x720⟩], [
    ⟨16, [
      ⟨extendPacket4 0x34, extendPacket4 0x2, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x3c, extendPacket4 0x6, extendPacket4 0x780⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x17, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x68, extendPacket4 0x24, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x5c, extendPacket4 0x26, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x28, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x49, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x388b⟩,
      ⟨0, 2, extendPacket4 0x2cb3⟩,
      ⟨0, 3, extendPacket4 0x243b⟩,
      ⟨0, 4, extendPacket4 0x208a⟩,
      ⟨0, 5, extendPacket4 0x6001⟩,
      ⟨0, 6, extendPacket4 0x208a⟩,
      ⟨1, 2, extendPacket4 0x2ab2⟩,
      ⟨1, 3, extendPacket4 0x5002⟩,
      ⟨1, 4, extendPacket4 0x888⟩,
      ⟨1, 5, extendPacket4 0x968⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x350⟩,
      ⟨3, 5, extendPacket4 0x551⟩,
      ⟨3, 6, extendPacket4 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xac, extendPacket4 0x16, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x2c, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x6e, extendPacket4 0x37, extendPacket4 0x2094⟩,
      ⟨extendPacket4 0x62, extendPacket4 0x41, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x4d, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x5a, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x2804⟩,
      ⟨0, 2, extendPacket4 0xc3f⟩,
      ⟨0, 3, extendPacket4 0x243b⟩,
      ⟨0, 4, extendPacket4 0x223c⟩,
      ⟨0, 5, extendPacket4 0x208c⟩,
      ⟨0, 6, extendPacket4 0x208c⟩,
      ⟨1, 2, extendPacket4 0xc39⟩,
      ⟨1, 3, extendPacket4 0xc39⟩,
      ⟨1, 4, extendPacket4 0x1801⟩,
      ⟨1, 5, extendPacket4 0x2802⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0xf69⟩,
      ⟨2, 6, extendPacket4 0xbd8⟩,
      ⟨3, 4, extendPacket4 0x1089⟩,
      ⟨4, 5, extendPacket4 0x2b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x45, extendPacket4 0xa, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x13, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x3f, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x6889⟩,
      ⟨0, 2, extendPacket4 0x268b⟩,
      ⟨0, 3, extendPacket4 0x408b⟩,
      ⟨0, 5, extendPacket4 0x208a⟩,
      ⟨1, 2, extendPacket4 0x1ab1⟩,
      ⟨1, 3, extendPacket4 0x7088⟩,
      ⟨1, 4, extendPacket4 0x1089⟩,
      ⟨1, 5, extendPacket4 0x2802⟩,
      ⟨2, 3, extendPacket4 0x1089⟩,
      ⟨2, 4, extendPacket4 0xe89⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨3, 4, extendPacket4 0x1089⟩,
      ⟨3, 5, extendPacket4 0x4b1⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x96, extendPacket4 0x3, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x66, extendPacket4 0x33, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x64, extendPacket4 0x52, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x1089⟩,
      ⟨0, 2, extendPacket4 0xa38⟩,
      ⟨0, 4, extendPacket4 0x2b6⟩,
      ⟨0, 5, extendPacket4 0x6⟩,
      ⟨1, 5, extendPacket4 0x888⟩,
      ⟨1, 6, extendPacket4 0x888⟩,
      ⟨2, 3, extendPacket4 0x350⟩,
      ⟨2, 4, extendPacket4 0xf69⟩,
      ⟨2, 5, extendPacket4 0xa38⟩,
      ⟨2, 6, extendPacket4 0x601⟩,
      ⟨3, 4, extendPacket4 0x1688⟩,
      ⟨3, 6, extendPacket4 0x15d8⟩,
      ⟨4, 5, extendPacket4 0x2b0⟩,
      ⟨4, 6, extendPacket4 0x350⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf0, extendPacket4 0x30, extendPacket4 0x550⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x3b, extendPacket4 0x348⟩,
      ⟨extendPacket4 0x6c, extendPacket4 0x56, extendPacket4 0x618⟩], [
      ⟨0, 1, extendPacket4 0x888⟩,
      ⟨0, 2, extendPacket4 0xa38⟩,
      ⟨0, 5, extendPacket4 0x1e0⟩,
      ⟨1, 2, extendPacket4 0x1239⟩,
      ⟨1, 3, extendPacket4 0x1438⟩,
      ⟨1, 4, extendPacket4 0x2b0⟩,
      ⟨1, 5, extendPacket4 0x968⟩,
      ⟨1, 6, extendPacket4 0x1089⟩,
      ⟨2, 3, extendPacket4 0x1768⟩,
      ⟨2, 4, extendPacket4 0x350⟩,
      ⟨2, 5, extendPacket4 0xc39⟩,
      ⟨3, 5, extendPacket4 0x1e0⟩,
      ⟨3, 6, extendPacket4 0x15d8⟩,
      ⟨4, 5, extendPacket4 0x2b0⟩,
      ⟨4, 6, extendPacket4 0x350⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xa2, extendPacket4 0x1, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x6a, extendPacket4 0x45, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x5e, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x9e, extendPacket4 0x7, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x388b⟩,
      ⟨0, 2, extendPacket4 0x696f⟩,
      ⟨0, 4, extendPacket4 0x6001⟩,
      ⟨0, 6, extendPacket4 0x416d⟩,
      ⟨1, 2, extendPacket4 0x1e0⟩,
      ⟨1, 3, extendPacket4 0x588a⟩,
      ⟨1, 4, extendPacket4 0x388b⟩,
      ⟨1, 6, extendPacket4 0x968⟩,
      ⟨2, 3, extendPacket4 0x968⟩,
      ⟨2, 4, extendPacket4 0x968⟩,
      ⟨2, 6, extendPacket4 0x888⟩,
      ⟨3, 6, extendPacket4 0x1e0⟩,
      ⟨4, 6, extendPacket4 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2, extendPacket4 0x61, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x65, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0xd3, extendPacket4 0x9, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0xdb, extendPacket4 0xd, extendPacket4 0x4803⟩], [
      ⟨0, 2, extendPacket4 0x443c⟩,
      ⟨0, 3, extendPacket4 0x64b0⟩,
      ⟨0, 5, extendPacket4 0x6001⟩,
      ⟨0, 6, extendPacket4 0x6001⟩,
      ⟨1, 5, extendPacket4 0x1801⟩,
      ⟨1, 6, extendPacket4 0x1801⟩,
      ⟨2, 3, extendPacket4 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4, extendPacket4 0x72, extendPacket4 0x3030⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x76, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x4d, extendPacket4 0xe, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x19, extendPacket4 0x2211⟩], [
      ⟨0, 1, extendPacket4 0x6001⟩,
      ⟨0, 3, extendPacket4 0x6001⟩,
      ⟨0, 4, extendPacket4 0x2b0⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 4, extendPacket4 0x1239⟩,
      ⟨1, 5, extendPacket4 0x388b⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x13d9⟩,
      ⟨2, 4, extendPacket4 0x7e1⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0x4b1⟩,
      ⟨3, 4, extendPacket4 0x4b1⟩,
      ⟨3, 6, extendPacket4 0x15d8⟩,
      ⟨4, 5, extendPacket4 0x2b0⟩,
      ⟨4, 6, extendPacket4 0x350⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x79, extendPacket4 0xc, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xd5, extendPacket4 0x1a, extendPacket4 0x2211⟩,
      ⟨extendPacket4 0x4b, extendPacket4 0x1d, extendPacket4 0x891⟩], [
      ⟨0, 2, extendPacket4 0xe89⟩,
      ⟨0, 3, extendPacket4 0x4b1⟩,
      ⟨0, 4, extendPacket4 0x2b0⟩,
      ⟨1, 2, extendPacket4 0x3003⟩,
      ⟨1, 3, extendPacket4 0x1801⟩,
      ⟨1, 4, extendPacket4 0x2ab2⟩,
      ⟨2, 3, extendPacket4 0x1801⟩,
      ⟨2, 4, extendPacket4 0x2b0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532

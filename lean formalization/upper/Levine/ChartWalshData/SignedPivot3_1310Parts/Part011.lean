import Levine.ChartWalshData.SignedPivot3_1310Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x5a], 6, ![
    ⟨extendPacket7 0x19, extendPacket7 0x2a81⟩,
    ⟨extendPacket7 0x3c, extendPacket7 0x688⟩,
    ⟨extendPacket7 0x2a, extendPacket7 0x18c2⟩,
    ⟨extendPacket7 0x48, extendPacket7 0x2f84⟩,
    ⟨extendPacket7 0x50, extendPacket7 0x5050⟩,
    ⟨extendPacket7 0x68, extendPacket7 0x2ea0⟩], [
    ⟨8, [
      ⟨extendPacket7 0x74, extendPacket7 0xa, extendPacket7 0x210c⟩,
      ⟨extendPacket7 0x50, extendPacket7 0x10, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x7a, extendPacket7 0x14, extendPacket7 0x4092⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x1e, extendPacket7 0x186⟩,
      ⟨extendPacket7 0x54, extendPacket7 0x22, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x2c, extendPacket7 0x66⟩,
      ⟨extendPacket7 0x7b, extendPacket7 0xd, extendPacket7 0x1806⟩], [
      ⟨0, 1, extendPacket7 0xca4⟩,
      ⟨0, 2, extendPacket7 0x189a⟩,
      ⟨0, 3, extendPacket7 0x2c2e⟩,
      ⟨0, 5, extendPacket7 0x2802⟩,
      ⟨1, 2, extendPacket7 0x827⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨1, 5, extendPacket7 0xaf⟩,
      ⟨2, 3, extendPacket7 0x13c6⟩,
      ⟨2, 4, extendPacket7 0x5050⟩,
      ⟨2, 5, extendPacket7 0x27f⟩,
      ⟨3, 4, extendPacket7 0x104⟩,
      ⟨3, 5, extendPacket7 0xaf⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2a, extendPacket7 0x4, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x51, extendPacket7 0x9, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x19, extendPacket7 0x1144⟩,
      ⟨extendPacket7 0x4d, extendPacket7 0x23, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x2b, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x62, extendPacket7 0xc, extendPacket7 0x606⟩], [
      ⟨0, 1, extendPacket7 0x601⟩,
      ⟨0, 2, extendPacket7 0x1040⟩,
      ⟨0, 3, extendPacket7 0x6ae⟩,
      ⟨0, 5, extendPacket7 0x601⟩,
      ⟨1, 2, extendPacket7 0x601⟩,
      ⟨1, 3, extendPacket7 0xaf⟩,
      ⟨2, 3, extendPacket7 0x10ef⟩,
      ⟨2, 4, extendPacket7 0x1040⟩,
      ⟨3, 4, extendPacket7 0x104⟩,
      ⟨3, 5, extendPacket7 0xaf⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x19, extendPacket7 0x1, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x3, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0xf, extendPacket7 0x7, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x6, extendPacket7 0xa0a⟩], [
      ⟨0, 1, extendPacket7 0x2208⟩,
      ⟨0, 2, extendPacket7 0x827⟩,
      ⟨1, 2, extendPacket7 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x33, extendPacket7 0x5, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x75, extendPacket7 0x13, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x63, extendPacket7 0x15, extendPacket7 0x2211⟩,
      ⟨extendPacket7 0x46, extendPacket7 0x16, extendPacket7 0xa0a⟩], [
      ⟨0, 1, extendPacket7 0xa0a⟩,
      ⟨0, 2, extendPacket7 0xa0a⟩,
      ⟨0, 4, extendPacket7 0x2025⟩,
      ⟨1, 2, extendPacket7 0x1a4a⟩,
      ⟨1, 4, extendPacket7 0x52⟩,
      ⟨2, 4, extendPacket7 0x1012⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x48, extendPacket7 0x8, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x6c, extendPacket7 0x12, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x18, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x1a, extendPacket7 0x1818⟩], [
      ⟨0, 1, extendPacket7 0x282⟩,
      ⟨0, 3, extendPacket7 0x282⟩,
      ⟨0, 4, extendPacket7 0x282⟩,
      ⟨1, 2, extendPacket7 0x1290⟩,
      ⟨1, 3, extendPacket7 0xc0b⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨2, 3, extendPacket7 0x2d0⟩,
      ⟨3, 4, extendPacket7 0x1f9⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x6d, extendPacket7 0xb, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x32, extendPacket7 0x1c, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x1f, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x7e, extendPacket7 0x26, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x2c2e⟩,
      ⟨0, 2, extendPacket7 0xfd⟩,
      ⟨0, 3, extendPacket7 0x24a6⟩,
      ⟨0, 4, extendPacket7 0x62e5⟩,
      ⟨0, 5, extendPacket7 0x208a⟩,
      ⟨1, 2, extendPacket7 0x52⟩,
      ⟨1, 3, extendPacket7 0xaf⟩,
      ⟨1, 4, extendPacket7 0x40ed⟩,
      ⟨1, 5, extendPacket7 0x888⟩,
      ⟨2, 3, extendPacket7 0xaf⟩,
      ⟨2, 4, extendPacket7 0xaf⟩,
      ⟨2, 5, extendPacket7 0x282⟩,
      ⟨3, 4, extendPacket7 0xaf⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x4, extendPacket7 0x32, extendPacket7 0x78⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x35, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x47, extendPacket7 0xf, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0xc0b⟩,
      ⟨0, 3, extendPacket7 0x483⟩,
      ⟨0, 4, extendPacket7 0xfd⟩,
      ⟨0, 5, extendPacket7 0xaf⟩,
      ⟨1, 2, extendPacket7 0x27f⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨1, 4, extendPacket7 0xfd⟩,
      ⟨1, 5, extendPacket7 0xaf⟩,
      ⟨2, 3, extendPacket7 0x52⟩,
      ⟨2, 4, extendPacket7 0x52⟩,
      ⟨2, 5, extendPacket7 0x27f⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x49, extendPacket7 0x11, extendPacket7 0x2850⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0x1d, extendPacket7 0xc12⟩,
      ⟨extendPacket7 0x42, extendPacket7 0x24, extendPacket7 0x2442⟩], [
      ⟨0, 1, extendPacket7 0xca4⟩,
      ⟨0, 2, extendPacket7 0x2ad2⟩,
      ⟨0, 3, extendPacket7 0x888⟩,
      ⟨0, 4, extendPacket7 0x208a⟩,
      ⟨0, 5, extendPacket7 0x208a⟩,
      ⟨1, 2, extendPacket7 0xaa5⟩,
      ⟨1, 3, extendPacket7 0x483⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 5, extendPacket7 0x483⟩,
      ⟨2, 3, extendPacket7 0x52⟩,
      ⟨2, 4, extendPacket7 0x52⟩,
      ⟨2, 5, extendPacket7 0x52⟩,
      ⟨3, 4, extendPacket7 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1c, extendPacket7 0x2a, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x2d, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x36, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x2624⟩,
      ⟨0, 2, extendPacket7 0x282⟩,
      ⟨0, 3, extendPacket7 0x208a⟩,
      ⟨0, 4, extendPacket7 0x208a⟩,
      ⟨0, 5, extendPacket7 0x42c⟩,
      ⟨1, 2, extendPacket7 0xaf⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨1, 4, extendPacket7 0xaf⟩,
      ⟨1, 5, extendPacket7 0x827⟩,
      ⟨2, 3, extendPacket7 0x282⟩,
      ⟨2, 4, extendPacket7 0xaf⟩,
      ⟨2, 5, extendPacket7 0x22d⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x67, extendPacket7 0x27, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x2f, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0xca4⟩,
      ⟨0, 3, extendPacket7 0x483⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨2, 3, extendPacket7 0x52⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 1310 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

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

end Levine.ChartWalshPrice.SignedPivot3_1310

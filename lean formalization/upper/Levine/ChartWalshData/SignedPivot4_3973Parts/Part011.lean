import Levine.ChartWalshData.SignedPivot4_3973Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 3973 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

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

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x16], 7, ![
    ⟨extendPacket6 0x81, extendPacket6 0x1451⟩,
    ⟨extendPacket6 0xf2, extendPacket6 0x2012⟩,
    ⟨extendPacket6 0x48, extendPacket6 0x7880⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x4604⟩,
    ⟨extendPacket6 0x34, extendPacket6 0x7808⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x700⟩,
    ⟨extendPacket6 0xe0, extendPacket6 0x4660⟩], [
    ⟨16, [
      ⟨extendPacket6 0x81, extendPacket6 0x1, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0x48, extendPacket6 0x4, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x24, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x33, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0x3c, extendPacket6 0x34, extendPacket6 0x780⟩,
      ⟨extendPacket6 0xfc, extendPacket6 0x3c, extendPacket6 0x408c⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x186⟩], [
      ⟨0, 1, extendPacket6 0x20eb⟩,
      ⟨0, 2, extendPacket6 0x7834⟩,
      ⟨0, 3, extendPacket6 0x459a⟩,
      ⟨0, 4, extendPacket6 0x8e9⟩,
      ⟨0, 5, extendPacket6 0x10fb⟩,
      ⟨1, 2, extendPacket6 0x89b⟩,
      ⟨1, 3, extendPacket6 0x337⟩,
      ⟨1, 4, extendPacket6 0x888⟩,
      ⟨1, 5, extendPacket6 0x23bd⟩,
      ⟨2, 3, extendPacket6 0x4d01⟩,
      ⟨2, 4, extendPacket6 0x40ac⟩,
      ⟨2, 5, extendPacket6 0x1801⟩,
      ⟨3, 4, extendPacket6 0xe89⟩,
      ⟨3, 5, extendPacket6 0x4589⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x8e, extendPacket6 0x16, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0xf, extendPacket6 0x17, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x29, extendPacket6 0x550⟩,
      ⟨extendPacket6 0x72, extendPacket6 0x2a, extendPacket6 0x2112⟩], [
      ⟨0, 1, extendPacket6 0x20f8⟩,
      ⟨0, 2, extendPacket6 0x6dea⟩,
      ⟨0, 3, extendPacket6 0x45e8⟩,
      ⟨0, 4, extendPacket6 0xdcc⟩,
      ⟨0, 5, extendPacket6 0x544⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x268b⟩,
      ⟨1, 4, extendPacket6 0x2802⟩,
      ⟨1, 5, extendPacket6 0x23ae⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x73, extendPacket6 0x3, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x9, extendPacket6 0xd, extendPacket6 0x2211⟩,
      ⟨extendPacket6 0x7a, extendPacket6 0xe, extendPacket6 0x1212⟩], [
      ⟨0, 1, extendPacket6 0x15bf⟩,
      ⟨0, 2, extendPacket6 0x5025⟩,
      ⟨0, 3, extendPacket6 0x5301⟩,
      ⟨1, 2, extendPacket6 0x3003⟩,
      ⟨1, 3, extendPacket6 0x268b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x75, extendPacket6 0x19, extendPacket6 0xa14⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x1a, extendPacket6 0xa14⟩], [
      ⟨0, 1, extendPacket6 0x3010⟩,
      ⟨0, 2, extendPacket6 0x2802⟩,
      ⟨0, 3, extendPacket6 0x324⟩,
      ⟨1, 2, extendPacket6 0x1801⟩,
      ⟨1, 3, extendPacket6 0x324⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x34, extendPacket6 0x10, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x66, extendPacket6 0x942⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x6b, extendPacket6 0x3300⟩,
      ⟨extendPacket6 0xba, extendPacket6 0x6, extendPacket6 0x4092⟩,
      ⟨extendPacket6 0x41, extendPacket6 0x9, extendPacket6 0x55⟩,
      ⟨extendPacket6 0xfb, extendPacket6 0xf, extendPacket6 0x285⟩], [
      ⟨0, 1, extendPacket6 0x25dd⟩,
      ⟨0, 2, extendPacket6 0xddf⟩,
      ⟨0, 3, extendPacket6 0x660⟩,
      ⟨0, 4, extendPacket6 0x1812⟩,
      ⟨0, 5, extendPacket6 0x13cc⟩,
      ⟨0, 6, extendPacket6 0x544⟩,
      ⟨1, 2, extendPacket6 0x5025⟩,
      ⟨1, 3, extendPacket6 0x25bc⟩,
      ⟨1, 4, extendPacket6 0x2811⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨1, 6, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x15ac⟩,
      ⟨2, 4, extendPacket6 0x4824⟩,
      ⟨2, 5, extendPacket6 0x4b00⟩,
      ⟨2, 6, extendPacket6 0x1801⟩,
      ⟨3, 5, extendPacket6 0x4388⟩,
      ⟨3, 6, extendPacket6 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x7b, extendPacket6 0x27, extendPacket6 0x942⟩,
      ⟨extendPacket6 0x7d, extendPacket6 0x3d, extendPacket6 0x550⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x4f, extendPacket6 0x483⟩,
      ⟨extendPacket6 0xc9, extendPacket6 0x5, extendPacket6 0x891⟩], [
      ⟨0, 1, extendPacket6 0x61⟩,
      ⟨0, 3, extendPacket6 0x16e9⟩,
      ⟨0, 4, extendPacket6 0x72⟩,
      ⟨0, 6, extendPacket6 0x169b⟩,
      ⟨1, 2, extendPacket6 0x888⟩,
      ⟨1, 3, extendPacket6 0x612⟩,
      ⟨1, 5, extendPacket6 0x337⟩,
      ⟨1, 6, extendPacket6 0x13⟩,
      ⟨2, 3, extendPacket6 0x1089⟩,
      ⟨2, 5, extendPacket6 0x4824⟩,
      ⟨2, 6, extendPacket6 0x1089⟩,
      ⟨3, 4, extendPacket6 0x601⟩,
      ⟨3, 5, extendPacket6 0x4589⟩,
      ⟨4, 5, extendPacket6 0x324⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x74, extendPacket6 0x30, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0xe0, extendPacket6 0x40, extendPacket6 0x660⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x42, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0xb3, extendPacket6 0xb, extendPacket6 0x4242⟩], [
      ⟨0, 1, extendPacket6 0x208a⟩,
      ⟨0, 2, extendPacket6 0x7d02⟩,
      ⟨0, 3, extendPacket6 0x16fa⟩,
      ⟨0, 4, extendPacket6 0x1812⟩,
      ⟨0, 5, extendPacket6 0x109a⟩,
      ⟨0, 6, extendPacket6 0x544⟩,
      ⟨1, 2, extendPacket6 0x4824⟩,
      ⟨1, 3, extendPacket6 0x13⟩,
      ⟨1, 4, extendPacket6 0x2811⟩,
      ⟨1, 5, extendPacket6 0x2099⟩,
      ⟨1, 6, extendPacket6 0x20eb⟩,
      ⟨2, 3, extendPacket6 0x5500⟩,
      ⟨2, 4, extendPacket6 0x5025⟩,
      ⟨2, 5, extendPacket6 0x5025⟩,
      ⟨3, 4, extendPacket6 0x601⟩,
      ⟨3, 5, extendPacket6 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1d, extendPacket6 0x55, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x58, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x88, extendPacket6 0xc, extendPacket6 0x2a80⟩], [
      ⟨0, 2, extendPacket6 0x8fa⟩,
      ⟨0, 3, extendPacket6 0x660⟩,
      ⟨0, 4, extendPacket6 0xdbe⟩,
      ⟨0, 6, extendPacket6 0x536⟩,
      ⟨1, 2, extendPacket6 0x2811⟩,
      ⟨1, 4, extendPacket6 0x2811⟩,
      ⟨1, 6, extendPacket6 0x2099⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x888⟩,
      ⟨2, 6, extendPacket6 0x8e9⟩,
      ⟨3, 4, extendPacket6 0xe89⟩,
      ⟨3, 6, extendPacket6 0x660⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1c, extendPacket6 0x7c, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x3b, extendPacket6 0x7, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0xb5, extendPacket6 0x11, extendPacket6 0x4848⟩], [
      ⟨0, 1, extendPacket6 0x15ac⟩,
      ⟨0, 2, extendPacket6 0x10e8⟩,
      ⟨0, 3, extendPacket6 0x660⟩,
      ⟨0, 4, extendPacket6 0x15ac⟩,
      ⟨0, 5, extendPacket6 0x660⟩,
      ⟨0, 6, extendPacket6 0x544⟩,
      ⟨1, 2, extendPacket6 0x58ad⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x58ad⟩,
      ⟨2, 5, extendPacket6 0x888⟩,
      ⟨2, 6, extendPacket6 0x888⟩,
      ⟨3, 4, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x888⟩,
      ⟨4, 6, extendPacket6 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973

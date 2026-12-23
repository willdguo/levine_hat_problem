import Levine.ChartWalshData.SignedPivot3_669Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot3_669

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
    ⟨extendPacket5 0x11, extendPacket5 0x5541⟩,
    ⟨extendPacket5 0x72, extendPacket5 0x7112⟩,
    ⟨extendPacket5 0x24, extendPacket5 0x7918⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x6980⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x14⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x160⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket5 0x48, extendPacket5 0x8, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x2c, extendPacket5 0x4c, extendPacket5 0x618⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x62, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x63, extendPacket5 0x330⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x6c, extendPacket5 0x2a8⟩], [
      ⟨0, 1, extendPacket5 0x5280⟩,
      ⟨0, 2, extendPacket5 0xef6⟩,
      ⟨0, 3, extendPacket5 0x4e02⟩,
      ⟨0, 5, extendPacket5 0x4120⟩,
      ⟨0, 6, extendPacket5 0x5280⟩,
      ⟨1, 2, extendPacket5 0x1b5⟩,
      ⟨1, 3, extendPacket5 0x2121⟩,
      ⟨1, 5, extendPacket5 0x2121⟩,
      ⟨1, 6, extendPacket5 0x3480⟩,
      ⟨2, 3, extendPacket5 0x1b5⟩,
      ⟨2, 5, extendPacket5 0x7f⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩,
      ⟨3, 6, extendPacket5 0x1ab⟩,
      ⟨5, 6, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x11, extendPacket5 0x505⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x1e, extendPacket5 0x186⟩], [
      ⟨0, 1, extendPacket5 0x61f⟩,
      ⟨0, 2, extendPacket5 0x601⟩,
      ⟨0, 3, extendPacket5 0x15a1⟩,
      ⟨0, 4, extendPacket5 0x61f⟩,
      ⟨1, 2, extendPacket5 0x1b5⟩,
      ⟨1, 3, extendPacket5 0x1215⟩,
      ⟨1, 4, extendPacket5 0x1e⟩,
      ⟨2, 4, extendPacket5 0x1b5⟩,
      ⟨3, 4, extendPacket5 0x1b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x46, extendPacket5 0x16, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x1a, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x24, extendPacket5 0x1818⟩], [
      ⟨0, 1, extendPacket5 0x13a0⟩,
      ⟨0, 2, extendPacket5 0x13a0⟩,
      ⟨0, 4, extendPacket5 0x13a0⟩,
      ⟨1, 2, extendPacket5 0x1e⟩,
      ⟨1, 3, extendPacket5 0x1b36⟩,
      ⟨1, 5, extendPacket5 0x1215⟩,
      ⟨2, 3, extendPacket5 0x923⟩,
      ⟨2, 4, extendPacket5 0x93d⟩,
      ⟨2, 5, extendPacket5 0x888⟩,
      ⟨3, 4, extendPacket5 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0xe, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x1f, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x25, extendPacket5 0x2409⟩], [
      ⟨0, 1, extendPacket5 0x268b⟩,
      ⟨0, 2, extendPacket5 0x888⟩,
      ⟨0, 3, extendPacket5 0xe89⟩,
      ⟨0, 4, extendPacket5 0x601⟩,
      ⟨0, 5, extendPacket5 0x601⟩,
      ⟨1, 2, extendPacket5 0x888⟩,
      ⟨1, 3, extendPacket5 0x281c⟩,
      ⟨1, 4, extendPacket5 0x1ab⟩,
      ⟨1, 5, extendPacket5 0x2094⟩,
      ⟨2, 3, extendPacket5 0x1e⟩,
      ⟨2, 5, extendPacket5 0x1e⟩,
      ⟨3, 4, extendPacket5 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x11, extendPacket5 0x1, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x1a, extendPacket5 0x2a, extendPacket5 0x10c2⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x2b, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x15bf⟩,
      ⟨0, 2, extendPacket5 0x896⟩,
      ⟨0, 3, extendPacket5 0x1ce3⟩,
      ⟨0, 5, extendPacket5 0x7cb⟩,
      ⟨1, 5, extendPacket5 0x13c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x51, extendPacket5 0x41, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x46, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x47, extendPacket5 0x4b4b⟩], [
      ⟨0, 1, extendPacket5 0x554b⟩,
      ⟨0, 2, extendPacket5 0x49c9⟩,
      ⟨0, 6, extendPacket5 0x13a0⟩,
      ⟨1, 6, extendPacket5 0x15a1⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x50, extendPacket5 0x50, extendPacket5 0x1414⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x56, extendPacket5 0x1e1e⟩,
      ⟨extendPacket5 0x17, extendPacket5 0x57, extendPacket5 0xa0a⟩], [
      ⟨0, 1, extendPacket5 0x1e⟩,
      ⟨0, 2, extendPacket5 0x1c9c⟩,
      ⟨0, 6, extendPacket5 0x13a0⟩,
      ⟨1, 4, extendPacket5 0x1b5⟩,
      ⟨1, 6, extendPacket5 0x15a1⟩,
      ⟨2, 4, extendPacket5 0x1b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x14, extendPacket5 0x34, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x35, extendPacket5 0x2828⟩], [
      ⟨0, 1, extendPacket5 0x2140⟩,
      ⟨0, 2, extendPacket5 0x888⟩,
      ⟨0, 5, extendPacket5 0x13a0⟩,
      ⟨1, 5, extendPacket5 0x13c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa, extendPacket5 0x3a, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x3b, extendPacket5 0x8a2⟩], [
      ⟨0, 1, extendPacket5 0x1ca⟩,
      ⟨0, 3, extendPacket5 0x888⟩,
      ⟨0, 5, extendPacket5 0x13a0⟩,
      ⟨1, 5, extendPacket5 0x13c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8, extendPacket5 0x48, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x49, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x3480⟩,
      ⟨0, 3, extendPacket5 0x888⟩,
      ⟨0, 6, extendPacket5 0x13a0⟩,
      ⟨1, 6, extendPacket5 0x15a1⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x18, extendPacket5 0x58, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x59, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x3480⟩,
      ⟨0, 3, extendPacket5 0x888⟩,
      ⟨0, 6, extendPacket5 0x13a0⟩,
      ⟨1, 6, extendPacket5 0x15a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_669

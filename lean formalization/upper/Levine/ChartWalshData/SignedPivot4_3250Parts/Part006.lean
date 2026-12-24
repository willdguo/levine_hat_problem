import Levine.ChartWalshData.SignedPivot4_3250Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3250 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3250 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3250 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0x11, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0xe2, extendPacket2 0x7802⟩,
    ⟨extendPacket2 0xb4, extendPacket2 0x6008⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7980⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1804⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x60⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x600⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x1810⟩], [
    ⟨16, [
      ⟨extendPacket2 0x94, extendPacket2 0x24, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x32, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x34, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x3a, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x3b, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x4d, extendPacket2 0x3d, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x299d⟩,
      ⟨0, 2, extendPacket2 0x210b⟩,
      ⟨0, 3, extendPacket2 0x40ea⟩,
      ⟨0, 4, extendPacket2 0x499c⟩,
      ⟨1, 2, extendPacket2 0x6001⟩,
      ⟨1, 3, extendPacket2 0x210b⟩,
      ⟨1, 4, extendPacket2 0x281c⟩,
      ⟨1, 5, extendPacket2 0x61⟩,
      ⟨2, 3, extendPacket2 0x210b⟩,
      ⟨2, 4, extendPacket2 0x896⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨3, 4, extendPacket2 0x917⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨4, 5, extendPacket2 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc8, extendPacket2 0x18, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x8a, extendPacket2 0x2a, extendPacket2 0x1e0⟩,
      ⟨extendPacket2 0xa0, extendPacket2 0x30, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x47, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x4f, extendPacket2 0x4f, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x319c⟩,
      ⟨0, 3, extendPacket2 0x481d⟩,
      ⟨0, 6, extendPacket2 0x501c⟩,
      ⟨1, 2, extendPacket2 0x7800⟩,
      ⟨1, 3, extendPacket2 0x1097⟩,
      ⟨1, 4, extendPacket2 0x7800⟩,
      ⟨1, 5, extendPacket2 0x1860⟩,
      ⟨1, 6, extendPacket2 0x281c⟩,
      ⟨3, 4, extendPacket2 0x181⟩,
      ⟨3, 5, extendPacket2 0x1e0⟩,
      ⟨4, 5, extendPacket2 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x46, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x48, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x49, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x52, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x5d, extendPacket2 0x120c⟩], [
      ⟨0, 1, extendPacket2 0x1e00⟩,
      ⟨0, 2, extendPacket2 0x319c⟩,
      ⟨0, 3, extendPacket2 0x1696⟩,
      ⟨0, 4, extendPacket2 0x579c⟩,
      ⟨1, 2, extendPacket2 0x388b⟩,
      ⟨1, 3, extendPacket2 0x281c⟩,
      ⟨1, 4, extendPacket2 0x6897⟩,
      ⟨1, 6, extendPacket2 0x601⟩,
      ⟨2, 3, extendPacket2 0x210b⟩,
      ⟨2, 4, extendPacket2 0x281c⟩,
      ⟨2, 6, extendPacket2 0x601⟩,
      ⟨3, 4, extendPacket2 0x917⟩,
      ⟨3, 6, extendPacket2 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x96, extendPacket2 0x56, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x27, extendPacket2 0x67, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x28, extendPacket2 0x68, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x73, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0x45, extendPacket2 0x75, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x20eb⟩,
      ⟨0, 2, extendPacket2 0x1177⟩,
      ⟨0, 3, extendPacket2 0x501c⟩,
      ⟨0, 4, extendPacket2 0x1116⟩,
      ⟨1, 2, extendPacket2 0x501c⟩,
      ⟨1, 3, extendPacket2 0x301d⟩,
      ⟨1, 4, extendPacket2 0x1097⟩,
      ⟨1, 5, extendPacket2 0x8f7⟩,
      ⟨1, 6, extendPacket2 0x601⟩,
      ⟨2, 4, extendPacket2 0x208a⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨2, 6, extendPacket2 0x601⟩,
      ⟨3, 6, extendPacket2 0x601⟩,
      ⟨4, 5, extendPacket2 0x896⟩,
      ⟨4, 6, extendPacket2 0x601⟩,
      ⟨5, 6, extendPacket2 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc0, extendPacket2 0x50, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x60, extendPacket2 0x60, extendPacket2 0x660⟩,
      ⟨extendPacket2 0x4a, extendPacket2 0x7a, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x84, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0x46, extendPacket2 0x96, extendPacket2 0x1e⟩], [
      ⟨0, 1, extendPacket2 0x6180⟩,
      ⟨0, 2, extendPacket2 0x7096⟩,
      ⟨0, 4, extendPacket2 0x410a⟩,
      ⟨1, 2, extendPacket2 0x408b⟩,
      ⟨1, 3, extendPacket2 0x917⟩,
      ⟨1, 4, extendPacket2 0x7800⟩,
      ⟨1, 5, extendPacket2 0x8f7⟩,
      ⟨1, 6, extendPacket2 0x1097⟩,
      ⟨1, 7, extendPacket2 0x1097⟩,
      ⟨2, 4, extendPacket2 0x281c⟩,
      ⟨3, 4, extendPacket2 0x917⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨4, 5, extendPacket2 0x8f7⟩,
      ⟨4, 6, extendPacket2 0xe97⟩,
      ⟨4, 7, extendPacket2 0x896⟩,
      ⟨5, 6, extendPacket2 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xba, extendPacket2 0x9a, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x4, extendPacket2 0xa4, extendPacket2 0x4830⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0xaa, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x21, extendPacket2 0xb1, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x23, extendPacket2 0xc3, extendPacket2 0x1111⟩], [
      ⟨0, 1, extendPacket2 0x287d⟩,
      ⟨0, 2, extendPacket2 0x6060⟩,
      ⟨0, 3, extendPacket2 0x976⟩,
      ⟨0, 4, extendPacket2 0x519d⟩,
      ⟨0, 5, extendPacket2 0x181⟩,
      ⟨0, 6, extendPacket2 0x181⟩,
      ⟨0, 7, extendPacket2 0x501c⟩,
      ⟨1, 4, extendPacket2 0x896⟩,
      ⟨1, 5, extendPacket2 0x10f6⟩,
      ⟨1, 6, extendPacket2 0x1801⟩,
      ⟨1, 7, extendPacket2 0x501c⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨2, 7, extendPacket2 0x896⟩,
      ⟨3, 4, extendPacket2 0x896⟩,
      ⟨3, 5, extendPacket2 0x1e0⟩,
      ⟨4, 5, extendPacket2 0x896⟩,
      ⟨5, 7, extendPacket2 0x896⟩,
      ⟨6, 7, extendPacket2 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x11, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x47, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x8, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0xf, extendPacket2 0xf, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x6600⟩,
      ⟨0, 2, extendPacket2 0x7716⟩,
      ⟨0, 3, extendPacket2 0x1f81⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x896⟩,
      ⟨2, 3, extendPacket2 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd8, extendPacket2 0x88, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x8b, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x91, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x99, extendPacket2 0x2805⟩], [
      ⟨0, 1, extendPacket2 0x7f80⟩,
      ⟨0, 3, extendPacket2 0x1f81⟩,
      ⟨0, 4, extendPacket2 0x468a⟩,
      ⟨1, 3, extendPacket2 0x1980⟩,
      ⟨1, 4, extendPacket2 0x6001⟩,
      ⟨3, 4, extendPacket2 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6c, extendPacket2 0x8c, extendPacket2 0x198⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x9e, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x15, extendPacket2 0xa5, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0xb, extendPacket2 0xab, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x416b⟩,
      ⟨0, 2, extendPacket2 0x70f7⟩,
      ⟨0, 3, extendPacket2 0x1177⟩,
      ⟨0, 4, extendPacket2 0x410a⟩,
      ⟨0, 5, extendPacket2 0x1116⟩,
      ⟨0, 7, extendPacket2 0x501c⟩,
      ⟨1, 2, extendPacket2 0x588a⟩,
      ⟨1, 3, extendPacket2 0x319c⟩,
      ⟨1, 4, extendPacket2 0x408b⟩,
      ⟨1, 5, extendPacket2 0x38ea⟩,
      ⟨1, 7, extendPacket2 0x501c⟩,
      ⟨2, 4, extendPacket2 0x208a⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨2, 7, extendPacket2 0x896⟩,
      ⟨3, 4, extendPacket2 0x181⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨5, 7, extendPacket2 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4c, extendPacket2 0xac, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x41, extendPacket2 0xd1, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x6, extendPacket2 0xd6, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x3, extendPacket2 0xe3, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x8f7⟩,
      ⟨0, 2, extendPacket2 0x1116⟩,
      ⟨0, 4, extendPacket2 0x507d⟩,
      ⟨0, 5, extendPacket2 0x61⟩,
      ⟨0, 7, extendPacket2 0x1980⟩,
      ⟨1, 2, extendPacket2 0x388b⟩,
      ⟨1, 3, extendPacket2 0x281c⟩,
      ⟨1, 4, extendPacket2 0x7096⟩,
      ⟨1, 5, extendPacket2 0x20eb⟩,
      ⟨1, 6, extendPacket2 0x281c⟩,
      ⟨1, 7, extendPacket2 0x1801⟩,
      ⟨2, 3, extendPacket2 0x210b⟩,
      ⟨2, 4, extendPacket2 0x281c⟩,
      ⟨2, 5, extendPacket2 0x20eb⟩,
      ⟨2, 6, extendPacket2 0x208a⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨3, 7, extendPacket2 0x917⟩,
      ⟨5, 6, extendPacket2 0x61⟩,
      ⟨6, 7, extendPacket2 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x18, extendPacket2 0xd8, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x4e, extendPacket2 0xde, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x12, extendPacket2 0xe2, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x44, extendPacket2 0xe4, extendPacket2 0x2828⟩], [
      ⟨0, 1, extendPacket2 0x660⟩,
      ⟨0, 2, extendPacket2 0x10f6⟩,
      ⟨0, 3, extendPacket2 0x1e00⟩,
      ⟨0, 4, extendPacket2 0x1e00⟩,
      ⟨0, 5, extendPacket2 0x1696⟩,
      ⟨1, 2, extendPacket2 0x388b⟩,
      ⟨1, 3, extendPacket2 0x388b⟩,
      ⟨1, 4, extendPacket2 0x388b⟩,
      ⟨1, 5, extendPacket2 0x38ea⟩,
      ⟨1, 6, extendPacket2 0x601⟩,
      ⟨2, 3, extendPacket2 0x208a⟩,
      ⟨2, 4, extendPacket2 0x208a⟩,
      ⟨2, 5, extendPacket2 0x20eb⟩,
      ⟨3, 6, extendPacket2 0x601⟩,
      ⟨4, 6, extendPacket2 0x601⟩,
      ⟨5, 6, extendPacket2 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x62, extendPacket2 0x12, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x15, extendPacket2 0x210c⟩], [
      ⟨0, 1, extendPacket2 0x501c⟩,
      ⟨0, 2, extendPacket2 0x319c⟩,
      ⟨0, 3, extendPacket2 0x410a⟩,
      ⟨0, 4, extendPacket2 0x1116⟩,
      ⟨1, 2, extendPacket2 0x588a⟩,
      ⟨1, 3, extendPacket2 0x210b⟩,
      ⟨1, 4, extendPacket2 0x7096⟩,
      ⟨2, 3, extendPacket2 0x210b⟩,
      ⟨2, 4, extendPacket2 0x281c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a, extendPacket2 0x1a, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x2f, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x35, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x1717⟩,
      ⟨0, 3, extendPacket2 0x1f81⟩,
      ⟨0, 4, extendPacket2 0xe97⟩,
      ⟨1, 2, extendPacket2 0x896⟩,
      ⟨1, 3, extendPacket2 0x1801⟩,
      ⟨1, 4, extendPacket2 0x896⟩,
      ⟨1, 5, extendPacket2 0x896⟩,
      ⟨2, 3, extendPacket2 0x181⟩,
      ⟨2, 4, extendPacket2 0x896⟩,
      ⟨3, 4, extendPacket2 0x896⟩,
      ⟨3, 5, extendPacket2 0x181⟩,
      ⟨4, 5, extendPacket2 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x72, extendPacket2 0x4224⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x7c, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x7d, extendPacket2 0x408c⟩], [
      ⟨0, 1, extendPacket2 0x567c⟩,
      ⟨0, 2, extendPacket2 0x567c⟩,
      ⟨0, 3, extendPacket2 0x5eea⟩,
      ⟨0, 4, extendPacket2 0x499c⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x1801⟩,
      ⟨1, 4, extendPacket2 0x481d⟩,
      ⟨1, 5, extendPacket2 0x61⟩,
      ⟨1, 6, extendPacket2 0x601⟩,
      ⟨2, 4, extendPacket2 0x896⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨2, 6, extendPacket2 0x601⟩,
      ⟨3, 4, extendPacket2 0x917⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨3, 6, extendPacket2 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2e, extendPacket2 0xbe, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x17, extendPacket2 0xd7, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x9, extendPacket2 0xd9, extendPacket2 0x285⟩], [
      ⟨0, 1, extendPacket2 0xe97⟩,
      ⟨0, 2, extendPacket2 0x1717⟩,
      ⟨0, 3, extendPacket2 0x1f81⟩,
      ⟨0, 4, extendPacket2 0x501c⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x1097⟩,
      ⟨1, 4, extendPacket2 0x501c⟩,
      ⟨1, 5, extendPacket2 0x896⟩,
      ⟨1, 6, extendPacket2 0xe97⟩,
      ⟨2, 3, extendPacket2 0x181⟩,
      ⟨2, 4, extendPacket2 0x896⟩,
      ⟨2, 6, extendPacket2 0x601⟩,
      ⟨3, 5, extendPacket2 0x181⟩,
      ⟨3, 6, extendPacket2 0x780⟩,
      ⟨4, 5, extendPacket2 0x896⟩,
      ⟨4, 6, extendPacket2 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1f, extendPacket2 0x9f, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x43, extendPacket2 0xa3, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x6180⟩,
      ⟨0, 2, extendPacket2 0x6001⟩,
      ⟨0, 3, extendPacket2 0x1801⟩,
      ⟨0, 4, extendPacket2 0x1801⟩,
      ⟨0, 5, extendPacket2 0x1097⟩,
      ⟨1, 2, extendPacket2 0x7096⟩,
      ⟨1, 3, extendPacket2 0x210b⟩,
      ⟨1, 4, extendPacket2 0x208a⟩,
      ⟨1, 5, extendPacket2 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250

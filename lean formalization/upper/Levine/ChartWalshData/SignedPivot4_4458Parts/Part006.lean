import Levine.ChartWalshData.SignedPivot4_4458Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4458 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4458 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458


namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4458 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458


namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458


namespace Levine.ChartWalshPrice.SignedPivot4_4458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0x62, extendPacket3 0x6122⟩,
    ⟨extendPacket3 0xb4, extendPacket3 0x928⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x980⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x7004⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x140⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x7010⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x7600⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0xe, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0xf, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xe2, extendPacket3 0x12, extendPacket3 0x1122⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x15, extendPacket3 0x2d2d⟩,
      ⟨extendPacket3 0x56, extendPacket3 0x16, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x62b⟩,
      ⟨0, 2, extendPacket3 0x588a⟩,
      ⟨0, 3, extendPacket3 0x7cb⟩,
      ⟨0, 4, extendPacket3 0x2417⟩,
      ⟨1, 2, extendPacket3 0x4b7f⟩,
      ⟨1, 3, extendPacket3 0x223c⟩,
      ⟨1, 4, extendPacket3 0x223c⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2a, extendPacket3 0x1a, extendPacket3 0x10a4⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x21, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x5c, extendPacket3 0x2c, extendPacket3 0x1e0⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x34, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x35, extendPacket3 0x2d⟩], [
      ⟨0, 2, extendPacket3 0x423d⟩,
      ⟨0, 4, extendPacket3 0x4217⟩,
      ⟨0, 5, extendPacket3 0x1ca⟩,
      ⟨1, 2, extendPacket3 0x1e0⟩,
      ⟨1, 3, extendPacket3 0x1e0⟩,
      ⟨1, 4, extendPacket3 0x13f5⟩,
      ⟨2, 3, extendPacket3 0x1e0⟩,
      ⟨2, 4, extendPacket3 0x1215⟩,
      ⟨2, 5, extendPacket3 0x1e0⟩,
      ⟨3, 4, extendPacket3 0x13df⟩,
      ⟨3, 5, extendPacket3 0x1ca⟩,
      ⟨4, 5, extendPacket3 0x1215⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x46, extendPacket3 0x46, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x51, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x5e, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x6a, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x6b, extendPacket3 0x33⟩], [
      ⟨0, 1, extendPacket3 0x602b⟩,
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x4217⟩,
      ⟨0, 4, extendPacket3 0x1215⟩,
      ⟨0, 5, extendPacket3 0x1215⟩,
      ⟨0, 6, extendPacket3 0x2216⟩,
      ⟨1, 4, extendPacket3 0x13f5⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0x123f⟩,
      ⟨2, 6, extendPacket3 0x1215⟩,
      ⟨3, 4, extendPacket3 0x13df⟩,
      ⟨3, 5, extendPacket3 0x888⟩,
      ⟨3, 6, extendPacket3 0x1215⟩,
      ⟨5, 6, extendPacket3 0x1215⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x64, extendPacket3 0x3048⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x71, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x7e, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x7f, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x31e3⟩,
      ⟨0, 2, extendPacket3 0x423d⟩,
      ⟨0, 3, extendPacket3 0x1215⟩,
      ⟨0, 4, extendPacket3 0x7214⟩,
      ⟨0, 5, extendPacket3 0x1ca⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x6969⟩,
      ⟨1, 4, extendPacket3 0x73f4⟩,
      ⟨1, 5, extendPacket3 0x1e0⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x123f⟩,
      ⟨2, 5, extendPacket3 0x8a2⟩,
      ⟨3, 4, extendPacket3 0x1215⟩,
      ⟨3, 5, extendPacket3 0x942⟩,
      ⟨4, 5, extendPacket3 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc0, extendPacket3 0x80, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x86, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x87, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x93, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x5028⟩,
      ⟨0, 2, extendPacket3 0x1ab7⟩,
      ⟨0, 4, extendPacket3 0x3003⟩,
      ⟨1, 2, extendPacket3 0x4217⟩,
      ⟨1, 4, extendPacket3 0x3003⟩,
      ⟨1, 7, extendPacket3 0x601⟩,
      ⟨2, 7, extendPacket3 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc2, extendPacket3 0x32, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x3a, extendPacket3 0x1144⟩,
      ⟨extendPacket3 0xf2, extendPacket3 0x42, extendPacket3 0x1122⟩], [
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨0, 5, extendPacket3 0x5002⟩,
      ⟨0, 6, extendPacket3 0x5002⟩,
      ⟨1, 4, extendPacket3 0x51e2⟩,
      ⟨1, 5, extendPacket3 0x4217⟩,
      ⟨1, 6, extendPacket3 0x51e2⟩,
      ⟨2, 5, extendPacket3 0x8a2⟩,
      ⟨3, 4, extendPacket3 0x1215⟩,
      ⟨3, 5, extendPacket3 0x942⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x24, extendPacket3 0x44, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x45, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x4b, extendPacket3 0xc21⟩], [
      ⟨0, 1, extendPacket3 0x243d⟩,
      ⟨0, 2, extendPacket3 0xe89⟩,
      ⟨0, 3, extendPacket3 0x601⟩,
      ⟨1, 2, extendPacket3 0x1e0⟩,
      ⟨1, 3, extendPacket3 0x968⟩,
      ⟨2, 3, extendPacket3 0x942⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1b, extendPacket3 0x1b, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x2f, extendPacket3 0x483⟩], [
      ⟨0, 2, extendPacket3 0x601⟩,
      ⟨0, 4, extendPacket3 0x601⟩,
      ⟨0, 5, extendPacket3 0x601⟩,
      ⟨1, 2, extendPacket3 0x942⟩,
      ⟨1, 3, extendPacket3 0x968⟩,
      ⟨1, 4, extendPacket3 0x1ca⟩,
      ⟨1, 5, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x1e0⟩,
      ⟨2, 5, extendPacket3 0x8a2⟩,
      ⟨3, 4, extendPacket3 0x1ca⟩,
      ⟨3, 5, extendPacket3 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4458

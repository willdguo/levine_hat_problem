import Levine.ChartWalshData.SignedPivot3_993Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 7 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket10 0x31, extendPacket10 0x5001⟩,
    ⟨extendPacket10 0x42, extendPacket10 0x7e02⟩,
    ⟨extendPacket10 0x54, extendPacket10 0x6008⟩,
    ⟨extendPacket10 0x8, extendPacket10 0x7f80⟩,
    ⟨extendPacket10 0x60, extendPacket10 0x1d24⟩,
    ⟨extendPacket10 0x20, extendPacket10 0x540⟩,
    ⟨extendPacket10 0x70, extendPacket10 0x1d30⟩], [
    ⟨16, [
      ⟨extendPacket10 0x16, extendPacket10 0x6, extendPacket10 0x1e00⟩,
      ⟨extendPacket10 0x8, extendPacket10 0x8, extendPacket10 0x4c80⟩,
      ⟨extendPacket10 0x13, extendPacket10 0x13, extendPacket10 0x303⟩,
      ⟨extendPacket10 0x21, extendPacket10 0x51, extendPacket10 0x5005⟩,
      ⟨extendPacket10 0x5a, extendPacket10 0x5a, extendPacket10 0x186⟩], [
      ⟨0, 1, extendPacket10 0x1097⟩,
      ⟨0, 3, extendPacket10 0x534a⟩,
      ⟨0, 4, extendPacket10 0x501c⟩,
      ⟨0, 6, extendPacket10 0x408b⟩,
      ⟨1, 2, extendPacket10 0x1e55⟩,
      ⟨1, 3, extendPacket10 0x1cd7⟩,
      ⟨1, 4, extendPacket10 0x34⟩,
      ⟨1, 6, extendPacket10 0x10a3⟩,
      ⟨3, 4, extendPacket10 0x2b6⟩,
      ⟨3, 6, extendPacket10 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x1b, extendPacket10 0x1b, extendPacket10 0x40a1⟩,
      ⟨extendPacket10 0x19, extendPacket10 0x29, extendPacket10 0x20c1⟩,
      ⟨extendPacket10 0x1c, extendPacket10 0x3c, extendPacket10 0x528⟩,
      ⟨extendPacket10 0x44, extendPacket10 0x54, extendPacket10 0x6018⟩,
      ⟨extendPacket10 0x30, extendPacket10 0x70, extendPacket10 0x550⟩], [
      ⟨0, 1, extendPacket10 0x4209⟩,
      ⟨0, 2, extendPacket10 0x7096⟩,
      ⟨0, 3, extendPacket10 0x534a⟩,
      ⟨0, 4, extendPacket10 0x408b⟩,
      ⟨0, 5, extendPacket10 0x1143⟩,
      ⟨0, 6, extendPacket10 0x5028⟩,
      ⟨1, 2, extendPacket10 0x1441⟩,
      ⟨1, 3, extendPacket10 0x1595⟩,
      ⟨1, 4, extendPacket10 0x6661⟩,
      ⟨1, 5, extendPacket10 0x1595⟩,
      ⟨1, 6, extendPacket10 0x1441⟩,
      ⟨2, 3, extendPacket10 0x215e⟩,
      ⟨2, 5, extendPacket10 0x208a⟩,
      ⟨2, 6, extendPacket10 0x20be⟩,
      ⟨3, 4, extendPacket10 0x780⟩,
      ⟨3, 5, extendPacket10 0x4d6⟩,
      ⟨4, 5, extendPacket10 0x1e0⟩,
      ⟨5, 6, extendPacket10 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x1e, extendPacket10 0xe, extendPacket10 0x410a⟩,
      ⟨extendPacket10 0x11, extendPacket10 0x21, extendPacket10 0x4141⟩,
      ⟨extendPacket10 0x3, extendPacket10 0x43, extendPacket10 0x33⟩,
      ⟨extendPacket10 0x4, extendPacket10 0x64, extendPacket10 0x78⟩], [
      ⟨0, 1, extendPacket10 0x6283⟩,
      ⟨0, 2, extendPacket10 0x7096⟩,
      ⟨0, 3, extendPacket10 0x534a⟩,
      ⟨0, 4, extendPacket10 0x1e0⟩,
      ⟨0, 5, extendPacket10 0x415f⟩,
      ⟨0, 6, extendPacket10 0x1097⟩,
      ⟨1, 2, extendPacket10 0x329f⟩,
      ⟨1, 3, extendPacket10 0x351f⟩,
      ⟨1, 4, extendPacket10 0x660⟩,
      ⟨1, 5, extendPacket10 0x281c⟩,
      ⟨1, 6, extendPacket10 0x329f⟩,
      ⟨2, 3, extendPacket10 0x2208⟩,
      ⟨2, 5, extendPacket10 0x215e⟩,
      ⟨2, 6, extendPacket10 0x20be⟩,
      ⟨3, 4, extendPacket10 0x660⟩,
      ⟨3, 6, extendPacket10 0x362⟩,
      ⟨4, 5, extendPacket10 0x8a2⟩,
      ⟨5, 6, extendPacket10 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x7, extendPacket10 0x27, extendPacket10 0x4b⟩,
      ⟨extendPacket10 0xb, extendPacket10 0x4b, extendPacket10 0x33⟩,
      ⟨extendPacket10 0xc, extendPacket10 0x6c, extendPacket10 0x78⟩], [
      ⟨0, 1, extendPacket10 0x2208⟩,
      ⟨0, 2, extendPacket10 0x301d⟩,
      ⟨0, 3, extendPacket10 0x1215⟩,
      ⟨0, 4, extendPacket10 0x1e0⟩,
      ⟨0, 5, extendPacket10 0x1143⟩,
      ⟨0, 6, extendPacket10 0x1097⟩,
      ⟨1, 2, extendPacket10 0x329f⟩,
      ⟨1, 3, extendPacket10 0x351f⟩,
      ⟨1, 4, extendPacket10 0x660⟩,
      ⟨1, 5, extendPacket10 0x1b57⟩,
      ⟨1, 6, extendPacket10 0x329f⟩,
      ⟨2, 3, extendPacket10 0x2208⟩,
      ⟨2, 6, extendPacket10 0x20be⟩,
      ⟨3, 4, extendPacket10 0x660⟩,
      ⟨3, 5, extendPacket10 0x356⟩,
      ⟨3, 6, extendPacket10 0x362⟩,
      ⟨4, 5, extendPacket10 0x8a2⟩,
      ⟨5, 6, extendPacket10 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x5, extendPacket10 0x15, extendPacket10 0x2d⟩,
      ⟨extendPacket10 0xd, extendPacket10 0x1d, extendPacket10 0x2d⟩], [
      ⟨0, 1, extendPacket10 0x7214⟩,
      ⟨0, 2, extendPacket10 0x7096⟩,
      ⟨0, 3, extendPacket10 0x1215⟩,
      ⟨1, 2, extendPacket10 0x7214⟩,
      ⟨1, 3, extendPacket10 0x301d⟩,
      ⟨2, 3, extendPacket10 0x2208⟩,
      ⟨3, 4, extendPacket10 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x2, extendPacket10 0x32, extendPacket10 0x66⟩,
      ⟨extendPacket10 0xa, extendPacket10 0x3a, extendPacket10 0x66⟩], [
      ⟨1, 3, extendPacket10 0x502⟩,
      ⟨1, 5, extendPacket10 0x780⟩,
      ⟨3, 4, extendPacket10 0x34⟩,
      ⟨3, 5, extendPacket10 0x654⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x6, extendPacket10 0x56, extendPacket10 0x1e⟩,
      ⟨extendPacket10 0xe, extendPacket10 0x5e, extendPacket10 0x1e⟩], [
      ⟨0, 1, extendPacket10 0x7214⟩,
      ⟨0, 2, extendPacket10 0x7096⟩,
      ⟨0, 3, extendPacket10 0x356⟩,
      ⟨0, 4, extendPacket10 0x51c8⟩,
      ⟨1, 2, extendPacket10 0x7214⟩,
      ⟨1, 3, extendPacket10 0x215e⟩,
      ⟨1, 4, extendPacket10 0x51c8⟩,
      ⟨2, 3, extendPacket10 0x2208⟩,
      ⟨3, 4, extendPacket10 0x34⟩,
      ⟨3, 6, extendPacket10 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x1, extendPacket10 0x71, extendPacket10 0x55⟩,
      ⟨extendPacket10 0x9, extendPacket10 0x79, extendPacket10 0x55⟩], [
      ⟨0, 3, extendPacket10 0x1143⟩,
      ⟨0, 4, extendPacket10 0x51c8⟩,
      ⟨1, 3, extendPacket10 0x1441⟩,
      ⟨1, 4, extendPacket10 0x51c8⟩,
      ⟨1, 5, extendPacket10 0x780⟩,
      ⟨3, 4, extendPacket10 0x34⟩,
      ⟨3, 5, extendPacket10 0x654⟩,
      ⟨3, 6, extendPacket10 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x2c, extendPacket10 0x4c, extendPacket10 0x2a8⟩,
      ⟨extendPacket10 0x27, extendPacket10 0x7, extendPacket10 0x4803⟩,
      ⟨extendPacket10 0x5c, extendPacket10 0xc, extendPacket10 0x1980⟩,
      ⟨extendPacket10 0x2f, extendPacket10 0xf, extendPacket10 0x3003⟩,
      ⟨extendPacket10 0x34, extendPacket10 0x14, extendPacket10 0x210c⟩,
      ⟨extendPacket10 0x67, extendPacket10 0x37, extendPacket10 0x4224⟩], [
      ⟨0, 1, extendPacket10 0x5a08⟩,
      ⟨0, 2, extendPacket10 0x7096⟩,
      ⟨0, 3, extendPacket10 0x1143⟩,
      ⟨0, 4, extendPacket10 0x51fc⟩,
      ⟨0, 5, extendPacket10 0x501c⟩,
      ⟨1, 2, extendPacket10 0x7214⟩,
      ⟨1, 3, extendPacket10 0x1b57⟩,
      ⟨1, 4, extendPacket10 0x13f5⟩,
      ⟨1, 5, extendPacket10 0x1215⟩,
      ⟨1, 6, extendPacket10 0x2208⟩,
      ⟨2, 3, extendPacket10 0x2208⟩,
      ⟨2, 4, extendPacket10 0x208a⟩,
      ⟨2, 6, extendPacket10 0x208a⟩,
      ⟨3, 6, extendPacket10 0x1e0⟩,
      ⟨4, 5, extendPacket10 0x34⟩,
      ⟨4, 6, extendPacket10 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x3c, extendPacket10 0x1c, extendPacket10 0x2a8⟩,
      ⟨extendPacket10 0xf, extendPacket10 0x2f, extendPacket10 0x1089⟩,
      ⟨extendPacket10 0x14, extendPacket10 0x34, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0x15, extendPacket10 0x45, extendPacket10 0x909⟩,
      ⟨extendPacket10 0x6d, extendPacket10 0xd, extendPacket10 0x4b00⟩], [
      ⟨0, 1, extendPacket10 0x6001⟩,
      ⟨0, 2, extendPacket10 0x7096⟩,
      ⟨0, 3, extendPacket10 0x43dd⟩,
      ⟨0, 4, extendPacket10 0x1e0⟩,
      ⟨0, 5, extendPacket10 0x408b⟩,
      ⟨0, 6, extendPacket10 0x10a3⟩,
      ⟨1, 2, extendPacket10 0x501c⟩,
      ⟨1, 3, extendPacket10 0x19d5⟩,
      ⟨1, 4, extendPacket10 0x51c8⟩,
      ⟨1, 5, extendPacket10 0xa14⟩,
      ⟨1, 6, extendPacket10 0x3a09⟩,
      ⟨2, 6, extendPacket10 0x208a⟩,
      ⟨3, 4, extendPacket10 0x282⟩,
      ⟨3, 5, extendPacket10 0x282⟩,
      ⟨3, 6, extendPacket10 0x362⟩,
      ⟨4, 5, extendPacket10 0x8a2⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x40, extendPacket10 0x30, extendPacket10 0x1860⟩,
      ⟨extendPacket10 0x12, extendPacket10 0x62, extendPacket10 0x660⟩,
      ⟨extendPacket10 0x1a, extendPacket10 0x6a, extendPacket10 0x1980⟩,
      ⟨extendPacket10 0x51, extendPacket10 0x11, extendPacket10 0x505⟩,
      ⟨extendPacket10 0x59, extendPacket10 0x19, extendPacket10 0x285⟩], [
      ⟨0, 1, extendPacket10 0x654⟩,
      ⟨0, 3, extendPacket10 0x1097⟩,
      ⟨0, 4, extendPacket10 0x51c8⟩,
      ⟨1, 3, extendPacket10 0xbc0⟩,
      ⟨1, 4, extendPacket10 0x49c9⟩,
      ⟨1, 5, extendPacket10 0x1d4⟩,
      ⟨1, 6, extendPacket10 0x1e61⟩,
      ⟨3, 4, extendPacket10 0x7b4⟩,
      ⟨3, 5, extendPacket10 0x780⟩,
      ⟨3, 6, extendPacket10 0x1e0⟩,
      ⟨4, 5, extendPacket10 0x1e0⟩,
      ⟨4, 6, extendPacket10 0x1e0⟩,
      ⟨5, 6, extendPacket10 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x1d, extendPacket10 0x4d, extendPacket10 0x1089⟩,
      ⟨extendPacket10 0x18, extendPacket10 0x58, extendPacket10 0x1980⟩,
      ⟨extendPacket10 0x60, extendPacket10 0x10, extendPacket10 0x924⟩,
      ⟨extendPacket10 0x47, extendPacket10 0x17, extendPacket10 0x2d⟩], [
      ⟨0, 1, extendPacket10 0x1215⟩,
      ⟨0, 3, extendPacket10 0x13c1⟩,
      ⟨0, 4, extendPacket10 0x415f⟩,
      ⟨0, 6, extendPacket10 0x10a3⟩,
      ⟨1, 2, extendPacket10 0x301d⟩,
      ⟨1, 3, extendPacket10 0x3c5d⟩,
      ⟨1, 4, extendPacket10 0x7474⟩,
      ⟨1, 6, extendPacket10 0x3a09⟩,
      ⟨2, 3, extendPacket10 0x208a⟩,
      ⟨2, 4, extendPacket10 0x20be⟩,
      ⟨2, 6, extendPacket10 0x208a⟩,
      ⟨3, 4, extendPacket10 0x4e2⟩,
      ⟨3, 6, extendPacket10 0x362⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x17, extendPacket10 0x77, extendPacket10 0x4803⟩,
      ⟨extendPacket10 0x1f, extendPacket10 0x7f, extendPacket10 0x3003⟩,
      ⟨extendPacket10 0x22, extendPacket10 0x12, extendPacket10 0x6006⟩,
      ⟨extendPacket10 0x2a, extendPacket10 0x1a, extendPacket10 0x1806⟩], [
      ⟨0, 1, extendPacket10 0x7800⟩,
      ⟨0, 3, extendPacket10 0x1143⟩,
      ⟨0, 4, extendPacket10 0x1e0⟩,
      ⟨0, 5, extendPacket10 0x501c⟩,
      ⟨0, 6, extendPacket10 0x5028⟩,
      ⟨1, 2, extendPacket10 0x7800⟩,
      ⟨1, 3, extendPacket10 0x3c5d⟩,
      ⟨1, 4, extendPacket10 0x660⟩,
      ⟨1, 5, extendPacket10 0x281c⟩,
      ⟨1, 6, extendPacket10 0x2828⟩,
      ⟨3, 4, extendPacket10 0x654⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x42, extendPacket10 0x2, extendPacket10 0x6600⟩,
      ⟨extendPacket10 0x39, extendPacket10 0x9, extendPacket10 0x2d00⟩,
      ⟨extendPacket10 0x62, extendPacket10 0x22, extendPacket10 0x4b00⟩], [
      ⟨0, 1, extendPacket10 0x2e48⟩,
      ⟨0, 3, extendPacket10 0x356⟩,
      ⟨0, 5, extendPacket10 0x501c⟩,
      ⟨1, 3, extendPacket10 0x281c⟩,
      ⟨1, 5, extendPacket10 0x1f81⟩,
      ⟨3, 5, extendPacket10 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet10_ok : packet10.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet10 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block10 : Section.Block 3 993 := ⟨ledger0, packet10, ⟨packet10_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid10 : Section.Scores.paid block10 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993

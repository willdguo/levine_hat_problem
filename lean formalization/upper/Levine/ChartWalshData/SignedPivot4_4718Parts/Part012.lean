import Levine.ChartWalshData.SignedPivot4_4718Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 4718 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4718 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 4718 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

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

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket7 0x31, extendPacket7 0x5401⟩,
    ⟨extendPacket7 0xe2, extendPacket7 0x3522⟩,
    ⟨extendPacket7 0xb4, extendPacket7 0x3d28⟩,
    ⟨extendPacket7 0x48, extendPacket7 0x6980⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x4404⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x140⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x1600⟩,
    ⟨extendPacket7 0x90, extendPacket7 0x4410⟩], [
    ⟨16, [
      ⟨extendPacket7 0x7c, extendPacket7 0x1c, extendPacket7 0x10a4⟩,
      ⟨extendPacket7 0x91, extendPacket7 0x31, extendPacket7 0x1144⟩,
      ⟨extendPacket7 0x27, extendPacket7 0x47, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0xbc, extendPacket7 0x4c, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x51, extendPacket7 0x61, extendPacket7 0x4141⟩], [
      ⟨0, 1, extendPacket7 0x635⟩,
      ⟨0, 2, extendPacket7 0x54ab⟩,
      ⟨0, 3, extendPacket7 0x1414⟩,
      ⟨0, 4, extendPacket7 0x1414⟩,
      ⟨0, 5, extendPacket7 0x5481⟩,
      ⟨0, 6, extendPacket7 0x468a⟩,
      ⟨1, 2, extendPacket7 0x888⟩,
      ⟨1, 3, extendPacket7 0x4e28⟩,
      ⟨1, 4, extendPacket7 0x13c1⟩,
      ⟨1, 6, extendPacket7 0x635⟩,
      ⟨2, 3, extendPacket7 0x2a⟩,
      ⟨2, 4, extendPacket7 0x635⟩,
      ⟨3, 4, extendPacket7 0x7d5⟩,
      ⟨3, 6, extendPacket7 0x468a⟩,
      ⟨4, 5, extendPacket7 0x7d5⟩,
      ⟨5, 6, extendPacket7 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2e, extendPacket7 0xbe, extendPacket7 0x408c⟩,
      ⟨extendPacket7 0x3, extendPacket7 0xc3, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0xcd, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x6, extendPacket7 0xd6, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0x18, extendPacket7 0xd8, extendPacket7 0x1980⟩], [
      ⟨0, 1, extendPacket7 0x554b⟩,
      ⟨0, 2, extendPacket7 0x120b⟩,
      ⟨0, 3, extendPacket7 0x120b⟩,
      ⟨0, 4, extendPacket7 0x468a⟩,
      ⟨0, 5, extendPacket7 0x468a⟩,
      ⟨1, 2, extendPacket7 0x61f⟩,
      ⟨1, 3, extendPacket7 0x49fd⟩,
      ⟨1, 4, extendPacket7 0x476a⟩,
      ⟨1, 6, extendPacket7 0x7d5⟩,
      ⟨2, 3, extendPacket7 0x8a2⟩,
      ⟨2, 4, extendPacket7 0x2a⟩,
      ⟨2, 5, extendPacket7 0x888⟩,
      ⟨2, 6, extendPacket7 0x61f⟩,
      ⟨3, 4, extendPacket7 0x61f⟩,
      ⟨3, 5, extendPacket7 0x888⟩,
      ⟨3, 6, extendPacket7 0x7d5⟩,
      ⟨4, 5, extendPacket7 0x61f⟩,
      ⟨4, 6, extendPacket7 0x4095⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x48, extendPacket7 0x8, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x53, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x67, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x28, extendPacket7 0x68, extendPacket7 0x2a80⟩], [
      ⟨0, 1, extendPacket7 0x46a0⟩,
      ⟨0, 2, extendPacket7 0x4837⟩,
      ⟨0, 3, extendPacket7 0x4740⟩,
      ⟨0, 4, extendPacket7 0x120b⟩,
      ⟨0, 5, extendPacket7 0x4095⟩,
      ⟨0, 6, extendPacket7 0x468a⟩,
      ⟨1, 2, extendPacket7 0x942⟩,
      ⟨1, 4, extendPacket7 0x1ca⟩,
      ⟨1, 5, extendPacket7 0x26bf⟩,
      ⟨1, 6, extendPacket7 0x2695⟩,
      ⟨2, 3, extendPacket7 0x942⟩,
      ⟨2, 5, extendPacket7 0x8a2⟩,
      ⟨3, 5, extendPacket7 0x888⟩,
      ⟨3, 6, extendPacket7 0x7d5⟩,
      ⟨4, 6, extendPacket7 0x120b⟩,
      ⟨5, 6, extendPacket7 0x61f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xa2, extendPacket7 0x42, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x69, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x72, extendPacket7 0x66⟩], [
      ⟨0, 1, extendPacket7 0x67e0⟩,
      ⟨0, 2, extendPacket7 0x635⟩,
      ⟨0, 4, extendPacket7 0x61f⟩,
      ⟨0, 5, extendPacket7 0x7d5⟩,
      ⟨0, 6, extendPacket7 0x468a⟩,
      ⟨1, 2, extendPacket7 0x7d5⟩,
      ⟨1, 3, extendPacket7 0x6035⟩,
      ⟨1, 4, extendPacket7 0x61f⟩,
      ⟨1, 5, extendPacket7 0x216a⟩,
      ⟨1, 6, extendPacket7 0x635⟩,
      ⟨2, 3, extendPacket7 0x1e0⟩,
      ⟨2, 4, extendPacket7 0x635⟩,
      ⟨2, 6, extendPacket7 0x635⟩,
      ⟨3, 4, extendPacket7 0x7d5⟩,
      ⟨3, 5, extendPacket7 0x1ca⟩,
      ⟨3, 6, extendPacket7 0x61f⟩,
      ⟨4, 5, extendPacket7 0x7d5⟩,
      ⟨4, 6, extendPacket7 0x468a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x82, extendPacket7 0x62, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x2d, extendPacket7 0x7d, extendPacket7 0x1221⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x84, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x8b, extendPacket7 0x4803⟩], [
      ⟨0, 1, extendPacket7 0x415f⟩,
      ⟨0, 2, extendPacket7 0x4837⟩,
      ⟨0, 3, extendPacket7 0x5354⟩,
      ⟨0, 4, extendPacket7 0x120b⟩,
      ⟨0, 5, extendPacket7 0x120b⟩,
      ⟨0, 6, extendPacket7 0x120b⟩,
      ⟨0, 7, extendPacket7 0x120b⟩,
      ⟨1, 2, extendPacket7 0x2775⟩,
      ⟨1, 3, extendPacket7 0xf77⟩,
      ⟨1, 4, extendPacket7 0x1221⟩,
      ⟨1, 5, extendPacket7 0x208a⟩,
      ⟨1, 6, extendPacket7 0x26bf⟩,
      ⟨1, 7, extendPacket7 0x208a⟩,
      ⟨2, 3, extendPacket7 0x942⟩,
      ⟨2, 6, extendPacket7 0x635⟩,
      ⟨3, 6, extendPacket7 0x61f⟩,
      ⟨4, 6, extendPacket7 0x120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x21, extendPacket7 0x91, extendPacket7 0x1414⟩,
      ⟨extendPacket7 0xb0, extendPacket7 0xa0, extendPacket7 0x550⟩,
      ⟨extendPacket7 0x81, extendPacket7 0xa1, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x1, extendPacket7 0xb1, extendPacket7 0x55⟩], [
      ⟨0, 4, extendPacket7 0x120b⟩,
      ⟨0, 5, extendPacket7 0x15de⟩,
      ⟨0, 7, extendPacket7 0x1414⟩,
      ⟨1, 4, extendPacket7 0x4740⟩,
      ⟨1, 7, extendPacket7 0x5481⟩,
      ⟨4, 5, extendPacket7 0x7d5⟩,
      ⟨5, 7, extendPacket7 0x61f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x9b, extendPacket7 0xb, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0xe, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x15, extendPacket7 0x2828⟩], [
      ⟨0, 1, extendPacket7 0x216a⟩,
      ⟨0, 2, extendPacket7 0x2a⟩,
      ⟨0, 3, extendPacket7 0x1ca⟩,
      ⟨1, 2, extendPacket7 0x2a⟩,
      ⟨1, 3, extendPacket7 0x2828⟩,
      ⟨1, 4, extendPacket7 0x20a0⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1b, extendPacket7 0x1b, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x4141⟩,
      ⟨extendPacket7 0x76, extendPacket7 0x26, extendPacket7 0x942⟩], [
      ⟨0, 1, extendPacket7 0x7ff⟩,
      ⟨0, 2, extendPacket7 0x8a2⟩,
      ⟨0, 3, extendPacket7 0x415f⟩,
      ⟨0, 4, extendPacket7 0x5481⟩,
      ⟨0, 5, extendPacket7 0x415f⟩,
      ⟨1, 2, extendPacket7 0x942⟩,
      ⟨1, 3, extendPacket7 0x942⟩,
      ⟨1, 4, extendPacket7 0x54ab⟩,
      ⟨1, 5, extendPacket7 0x1ca⟩,
      ⟨2, 3, extendPacket7 0x942⟩,
      ⟨2, 4, extendPacket7 0x8a2⟩,
      ⟨2, 5, extendPacket7 0x942⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2f, extendPacket7 0xf, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0x1a, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x34, extendPacket7 0x2828⟩], [
      ⟨0, 1, extendPacket7 0x216a⟩,
      ⟨0, 2, extendPacket7 0x2a⟩,
      ⟨0, 3, extendPacket7 0x1ca⟩,
      ⟨1, 2, extendPacket7 0x2a⟩,
      ⟨1, 3, extendPacket7 0x2828⟩,
      ⟨1, 4, extendPacket7 0x216a⟩,
      ⟨1, 5, extendPacket7 0x20a0⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x2a⟩,
      ⟨2, 5, extendPacket7 0x888⟩,
      ⟨3, 4, extendPacket7 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf, extendPacket7 0x2f, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x35, extendPacket7 0x2805⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x3a, extendPacket7 0x1806⟩], [
      ⟨0, 1, extendPacket7 0x40bf⟩,
      ⟨0, 2, extendPacket7 0x1cb6⟩,
      ⟨0, 3, extendPacket7 0x61f⟩,
      ⟨0, 4, extendPacket7 0x61f⟩,
      ⟨1, 2, extendPacket7 0x942⟩,
      ⟨1, 3, extendPacket7 0x2140⟩,
      ⟨1, 4, extendPacket7 0x723e⟩,
      ⟨2, 3, extendPacket7 0x942⟩,
      ⟨2, 4, extendPacket7 0x635⟩,
      ⟨3, 4, extendPacket7 0x61f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xa0, extendPacket7 0x30, extendPacket7 0x4444⟩,
      ⟨extendPacket7 0x22, extendPacket7 0x52, extendPacket7 0x4224⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x7c, extendPacket7 0x660⟩], [
      ⟨0, 5, extendPacket7 0x468a⟩,
      ⟨1, 2, extendPacket7 0x1e0⟩,
      ⟨1, 3, extendPacket7 0x4175⟩,
      ⟨1, 4, extendPacket7 0x1414⟩,
      ⟨1, 5, extendPacket7 0x635⟩,
      ⟨1, 6, extendPacket7 0x635⟩,
      ⟨2, 5, extendPacket7 0x942⟩,
      ⟨2, 6, extendPacket7 0x635⟩,
      ⟨3, 5, extendPacket7 0x942⟩,
      ⟨3, 6, extendPacket7 0x4740⟩,
      ⟨4, 5, extendPacket7 0x61f⟩,
      ⟨4, 6, extendPacket7 0x1414⟩,
      ⟨5, 6, extendPacket7 0x7d5⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x15, extendPacket7 0x85, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x9e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0xaa, extendPacket7 0x8a2⟩], [
      ⟨0, 1, extendPacket7 0x20a0⟩,
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨1, 2, extendPacket7 0x2a⟩,
      ⟨1, 3, extendPacket7 0x2828⟩,
      ⟨1, 4, extendPacket7 0x216a⟩,
      ⟨1, 5, extendPacket7 0x2a⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x2a⟩,
      ⟨3, 4, extendPacket7 0x1ca⟩,
      ⟨3, 5, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1f, extendPacket7 0xbf, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0x2c, extendPacket7 0xcc, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x12, extendPacket7 0xe2, extendPacket7 0x660⟩], [
      ⟨0, 1, extendPacket7 0x46a0⟩,
      ⟨0, 2, extendPacket7 0x2a⟩,
      ⟨0, 3, extendPacket7 0x1ca⟩,
      ⟨0, 5, extendPacket7 0x1ca⟩,
      ⟨1, 2, extendPacket7 0x968⟩,
      ⟨1, 3, extendPacket7 0x49fd⟩,
      ⟨1, 4, extendPacket7 0x1221⟩,
      ⟨1, 5, extendPacket7 0x635⟩,
      ⟨1, 6, extendPacket7 0x7d5⟩,
      ⟨2, 4, extendPacket7 0x2a⟩,
      ⟨2, 5, extendPacket7 0x1ca⟩,
      ⟨2, 6, extendPacket7 0x61f⟩,
      ⟨3, 4, extendPacket7 0x1ca⟩,
      ⟨3, 5, extendPacket7 0x1ca⟩,
      ⟨3, 6, extendPacket7 0x468a⟩,
      ⟨4, 5, extendPacket7 0x1ca⟩,
      ⟨4, 6, extendPacket7 0x5481⟩,
      ⟨5, 6, extendPacket7 0x7d5⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x16, extendPacket7 0x46, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x48, extendPacket7 0x1e00⟩], [
      ⟨0, 1, extendPacket7 0x1414⟩,
      ⟨0, 2, extendPacket7 0x1414⟩,
      ⟨0, 3, extendPacket7 0x1414⟩,
      ⟨1, 2, extendPacket7 0x7d5⟩,
      ⟨1, 3, extendPacket7 0xf5d⟩,
      ⟨1, 6, extendPacket7 0x635⟩,
      ⟨2, 3, extendPacket7 0x942⟩,
      ⟨2, 6, extendPacket7 0x635⟩,
      ⟨3, 6, extendPacket7 0x61f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0xa4, extendPacket7 0x4830⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0xab, extendPacket7 0x4830⟩], [
      ⟨0, 1, extendPacket7 0x1e0⟩,
      ⟨0, 2, extendPacket7 0x4e02⟩,
      ⟨0, 3, extendPacket7 0x4740⟩,
      ⟨0, 7, extendPacket7 0x1414⟩,
      ⟨1, 2, extendPacket7 0x1e0⟩,
      ⟨1, 3, extendPacket7 0x968⟩,
      ⟨1, 7, extendPacket7 0x52b4⟩,
      ⟨2, 3, extendPacket7 0x942⟩,
      ⟨2, 7, extendPacket7 0x635⟩,
      ⟨3, 7, extendPacket7 0x61f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718

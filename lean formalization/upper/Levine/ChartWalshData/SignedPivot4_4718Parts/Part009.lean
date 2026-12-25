import Levine.ChartWalshData.SignedPivot4_4718Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4718 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4718 ledger0.rates packet3 = true)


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
def block3 : Section.Block 4 4718 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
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
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x1c], 7, ![
    ⟨extendPacket4 0x79, extendPacket4 0x3d81⟩,
    ⟨extendPacket4 0xe2, extendPacket4 0x3522⟩,
    ⟨extendPacket4 0xb4, extendPacket4 0x3d28⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x4404⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x140⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1600⟩,
    ⟨extendPacket4 0xd8, extendPacket4 0x2d90⟩], [
    ⟨16, [
      ⟨extendPacket4 0xa0, extendPacket4 0x18, extendPacket4 0x4444⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x2d, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x3a, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x49, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x4e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x81, extendPacket4 0x51, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x968⟩,
      ⟨0, 2, extendPacket4 0x1350⟩,
      ⟨0, 3, extendPacket4 0x53c5⟩,
      ⟨0, 4, extendPacket4 0x1485⟩,
      ⟨0, 5, extendPacket4 0x1414⟩,
      ⟨0, 6, extendPacket4 0x1ca⟩,
      ⟨1, 2, extendPacket4 0x833⟩,
      ⟨1, 4, extendPacket4 0x76e⟩,
      ⟨1, 5, extendPacket4 0x15b⟩,
      ⟨1, 6, extendPacket4 0x1ca⟩,
      ⟨3, 4, extendPacket4 0x461b⟩,
      ⟨3, 6, extendPacket4 0x4095⟩,
      ⟨4, 5, extendPacket4 0x15b⟩,
      ⟨4, 6, extendPacket4 0x91⟩,
      ⟨5, 6, extendPacket4 0x1485⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b, extendPacket4 0xb, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x17, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xa2, extendPacket4 0x22, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x1e0⟩,
      ⟨0, 2, extendPacket4 0x2e8c⟩,
      ⟨0, 3, extendPacket4 0x888⟩,
      ⟨0, 4, extendPacket4 0x208a⟩,
      ⟨0, 5, extendPacket4 0x29c8⟩,
      ⟨0, 6, extendPacket4 0x744⟩,
      ⟨1, 3, extendPacket4 0x2a⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨1, 5, extendPacket4 0x171⟩,
      ⟨1, 6, extendPacket4 0x13c1⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x61f⟩,
      ⟨5, 6, extendPacket4 0x1485⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x76, extendPacket4 0x16, extendPacket4 0x942⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x2a, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x31, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x45, extendPacket4 0x2121⟩], [
      ⟨0, 1, extendPacket4 0x2604⟩,
      ⟨0, 2, extendPacket4 0x2973⟩,
      ⟨0, 3, extendPacket4 0x3210⟩,
      ⟨0, 4, extendPacket4 0x15b⟩,
      ⟨0, 5, extendPacket4 0x2e1d⟩,
      ⟨0, 6, extendPacket4 0x334b⟩,
      ⟨1, 2, extendPacket4 0x833⟩,
      ⟨1, 3, extendPacket4 0x2a⟩,
      ⟨1, 4, extendPacket4 0x76e⟩,
      ⟨1, 5, extendPacket4 0x76e⟩,
      ⟨1, 6, extendPacket4 0x1221⟩,
      ⟨2, 4, extendPacket4 0x171⟩,
      ⟨3, 5, extendPacket4 0x120b⟩,
      ⟨4, 5, extendPacket4 0x744⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1a, extendPacket4 0x52, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x59, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x63, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x68, extendPacket4 0x780⟩], [
      ⟨0, 1, extendPacket4 0x154f⟩,
      ⟨0, 3, extendPacket4 0x91⟩,
      ⟨0, 4, extendPacket4 0x7d5⟩,
      ⟨0, 5, extendPacket4 0x61f⟩,
      ⟨0, 6, extendPacket4 0x744⟩,
      ⟨1, 4, extendPacket4 0x15b⟩,
      ⟨1, 5, extendPacket4 0x61f⟩,
      ⟨1, 6, extendPacket4 0x13c1⟩,
      ⟨3, 4, extendPacket4 0x15b⟩,
      ⟨3, 5, extendPacket4 0x120b⟩,
      ⟨5, 6, extendPacket4 0x1485⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2d, extendPacket4 0x3d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x5e, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x74, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x7f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x7ff⟩,
      ⟨0, 3, extendPacket4 0x1414⟩,
      ⟨0, 4, extendPacket4 0x744⟩,
      ⟨0, 6, extendPacket4 0x120b⟩,
      ⟨1, 3, extendPacket4 0x744⟩,
      ⟨1, 4, extendPacket4 0x744⟩,
      ⟨1, 5, extendPacket4 0x2a⟩,
      ⟨1, 6, extendPacket4 0x91⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x2a⟩,
      ⟨2, 6, extendPacket4 0x2a⟩,
      ⟨3, 4, extendPacket4 0x15b⟩,
      ⟨3, 5, extendPacket4 0x1414⟩,
      ⟨3, 6, extendPacket4 0x61f⟩,
      ⟨5, 6, extendPacket4 0x1414⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9b, extendPacket4 0x3, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x7, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x1c, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x2828⟩,
      ⟨0, 2, extendPacket4 0x888⟩,
      ⟨0, 3, extendPacket4 0x2802⟩,
      ⟨0, 4, extendPacket4 0x2802⟩,
      ⟨1, 2, extendPacket4 0x2a⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x82, extendPacket4 0x32, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x64, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x73, extendPacket4 0x3030⟩,
      ⟨extendPacket4 0xe2, extendPacket4 0x2, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0xb4, extendPacket4 0x4, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x744⟩,
      ⟨0, 2, extendPacket4 0x6a4⟩,
      ⟨0, 4, extendPacket4 0x129a⟩,
      ⟨0, 5, extendPacket4 0x1414⟩,
      ⟨0, 6, extendPacket4 0x3554⟩,
      ⟨1, 2, extendPacket4 0x171⟩,
      ⟨1, 4, extendPacket4 0x61f⟩,
      ⟨1, 5, extendPacket4 0x61f⟩,
      ⟨1, 6, extendPacket4 0x1350⟩,
      ⟨2, 5, extendPacket4 0x61f⟩,
      ⟨2, 6, extendPacket4 0xbb⟩,
      ⟨4, 5, extendPacket4 0x61f⟩,
      ⟨4, 6, extendPacket4 0x91⟩,
      ⟨5, 6, extendPacket4 0x120b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718

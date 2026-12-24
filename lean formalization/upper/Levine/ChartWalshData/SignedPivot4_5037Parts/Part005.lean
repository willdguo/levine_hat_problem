import Levine.ChartWalshData.SignedPivot4_5037Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5037 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5037 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5037 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x23], 7, ![
    ⟨extendPacket1 0x71, extendPacket1 0x5e01⟩,
    ⟨extendPacket1 0xd4, extendPacket1 0x6628⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x40, extendPacket1 0xa04⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6722⟩,
    ⟨extendPacket1 0x50, extendPacket1 0xa10⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1440⟩], [
    ⟨16, [
      ⟨extendPacket1 0x31, extendPacket1 0x9, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x35, extendPacket1 0x33⟩,
      ⟨extendPacket1 0xe6, extendPacket1 0x3a, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x4a, extendPacket1 0x5028⟩], [
      ⟨0, 1, extendPacket1 0x64e0⟩,
      ⟨0, 2, extendPacket1 0x2215⟩,
      ⟨0, 3, extendPacket1 0x29f⟩,
      ⟨0, 4, extendPacket1 0x29f⟩,
      ⟨0, 5, extendPacket1 0x29f⟩,
      ⟨0, 6, extendPacket1 0x561e⟩,
      ⟨1, 3, extendPacket1 0x2b5⟩,
      ⟨1, 4, extendPacket1 0x2a⟩,
      ⟨1, 5, extendPacket1 0x67e⟩,
      ⟨1, 6, extendPacket1 0x16bf⟩,
      ⟨2, 4, extendPacket1 0x2a⟩,
      ⟨2, 5, extendPacket1 0x654⟩,
      ⟨3, 4, extendPacket1 0x29f⟩,
      ⟨3, 5, extendPacket1 0x29f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a, extendPacket1 0x14, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0xf1, extendPacket1 0x41, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x4e, extendPacket1 0x1e0⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x53, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x3061⟩,
      ⟨0, 2, extendPacket1 0x2d56⟩,
      ⟨0, 4, extendPacket1 0x8bf⟩,
      ⟨0, 6, extendPacket1 0xc5e⟩,
      ⟨1, 2, extendPacket1 0x182⟩,
      ⟨1, 3, extendPacket1 0x4e1⟩,
      ⟨1, 4, extendPacket1 0x337⟩,
      ⟨1, 6, extendPacket1 0x10c1⟩,
      ⟨2, 3, extendPacket1 0x182⟩,
      ⟨2, 4, extendPacket1 0x182⟩,
      ⟨2, 6, extendPacket1 0x4cb⟩,
      ⟨3, 6, extendPacket1 0x4cb⟩,
      ⟨4, 6, extendPacket1 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8f, extendPacket1 0x17, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x21, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x57, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x62, extendPacket1 0x6018⟩], [
      ⟨0, 1, extendPacket1 0x52ff⟩,
      ⟨0, 2, extendPacket1 0x2441⟩,
      ⟨0, 4, extendPacket1 0x4e1⟩,
      ⟨0, 5, extendPacket1 0x29f⟩,
      ⟨0, 6, extendPacket1 0x408b⟩,
      ⟨1, 2, extendPacket1 0x2108⟩,
      ⟨1, 4, extendPacket1 0x2108⟩,
      ⟨1, 5, extendPacket1 0x26de⟩,
      ⟨1, 6, extendPacket1 0x34aa⟩,
      ⟨2, 6, extendPacket1 0x29f⟩,
      ⟨4, 6, extendPacket1 0x2a⟩,
      ⟨5, 6, extendPacket1 0x29f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1b, extendPacket1 0x1d, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x2c, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x31, extendPacket1 0x3003⟩], [
      ⟨0, 2, extendPacket1 0x304b⟩,
      ⟨0, 3, extendPacket1 0x10c1⟩,
      ⟨0, 4, extendPacket1 0x5a40⟩,
      ⟨0, 5, extendPacket1 0x4a81⟩,
      ⟨1, 2, extendPacket1 0x2835⟩,
      ⟨1, 3, extendPacket1 0x20a0⟩,
      ⟨1, 4, extendPacket1 0x2215⟩,
      ⟨1, 5, extendPacket1 0xa20⟩,
      ⟨2, 4, extendPacket1 0x2a⟩,
      ⟨3, 4, extendPacket1 0x2a⟩,
      ⟨4, 5, extendPacket1 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x19, extendPacket1 0x3300⟩], [
      ⟨0, 1, extendPacket1 0xa20⟩,
      ⟨0, 2, extendPacket1 0x3356⟩,
      ⟨0, 3, extendPacket1 0x140a⟩,
      ⟨0, 4, extendPacket1 0x1274⟩,
      ⟨1, 2, extendPacket1 0x2215⟩,
      ⟨1, 3, extendPacket1 0x2a80⟩,
      ⟨1, 4, extendPacket1 0x2215⟩,
      ⟨2, 3, extendPacket1 0x549⟩,
      ⟨2, 4, extendPacket1 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xc, extendPacket1 0x66, extendPacket1 0x348⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x7b, extendPacket1 0x348⟩], [
      ⟨0, 1, extendPacket1 0x3e8a⟩,
      ⟨0, 2, extendPacket1 0x275c⟩,
      ⟨0, 4, extendPacket1 0x654⟩,
      ⟨0, 6, extendPacket1 0x654⟩,
      ⟨1, 2, extendPacket1 0x31d⟩,
      ⟨1, 3, extendPacket1 0xa0a⟩,
      ⟨1, 4, extendPacket1 0x31d⟩,
      ⟨1, 6, extendPacket1 0x1420⟩,
      ⟨2, 3, extendPacket1 0x549⟩,
      ⟨2, 4, extendPacket1 0x31d⟩,
      ⟨2, 6, extendPacket1 0x654⟩,
      ⟨3, 6, extendPacket1 0x4cb⟩,
      ⟨4, 6, extendPacket1 0x4e1⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1f, extendPacket1 0x7f, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0xa5, extendPacket1 0x3, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x94, extendPacket1 0xa, extendPacket1 0xc0c⟩,
      ⟨extendPacket1 0xe5, extendPacket1 0xb, extendPacket1 0x2d⟩], [
      ⟨0, 1, extendPacket1 0x34aa⟩,
      ⟨0, 2, extendPacket1 0x2441⟩,
      ⟨0, 3, extendPacket1 0xc5e⟩,
      ⟨0, 4, extendPacket1 0x4e1⟩,
      ⟨0, 5, extendPacket1 0x4cb⟩,
      ⟨0, 6, extendPacket1 0x29f⟩,
      ⟨1, 2, extendPacket1 0x2108⟩,
      ⟨1, 3, extendPacket1 0x246b⟩,
      ⟨1, 4, extendPacket1 0x2108⟩,
      ⟨1, 5, extendPacket1 0x208a⟩,
      ⟨1, 6, extendPacket1 0x361f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037

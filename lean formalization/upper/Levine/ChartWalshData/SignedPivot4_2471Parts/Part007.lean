import Levine.ChartWalshData.SignedPivot4_2471Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 2471 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2471 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 2471 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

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

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0x11, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0x62, extendPacket4 0x6502⟩,
    ⟨extendPacket4 0xb4, extendPacket4 0x5508⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x5180⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x44⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x50⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x2d20⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x2e00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x80, extendPacket4 0x40, extendPacket4 0x2d00⟩,
      ⟨extendPacket4 0x91, extendPacket4 0x41, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x3b, extendPacket4 0x4b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x54, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x55, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x5a, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x25f7⟩,
      ⟨0, 2, extendPacket4 0x408b⟩,
      ⟨0, 3, extendPacket4 0x7d5⟩,
      ⟨0, 4, extendPacket4 0x4175⟩,
      ⟨1, 4, extendPacket4 0x1fe⟩,
      ⟨2, 4, extendPacket4 0x55⟩,
      ⟨2, 6, extendPacket4 0xa20⟩,
      ⟨3, 4, extendPacket4 0x1fe⟩,
      ⟨4, 6, extendPacket4 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xaa, extendPacket4 0xa, extendPacket4 0x3480⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x11, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x9b, extendPacket4 0x1b, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x3e, extendPacket4 0x1e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x1f, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x16f7⟩,
      ⟨0, 2, extendPacket4 0x1089⟩,
      ⟨0, 3, extendPacket4 0x55⟩,
      ⟨0, 4, extendPacket4 0x16a2⟩,
      ⟨1, 2, extendPacket4 0x2222⟩,
      ⟨1, 3, extendPacket4 0x1709⟩,
      ⟨1, 4, extendPacket4 0x23dc⟩,
      ⟨3, 4, extendPacket4 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x43, extendPacket4 0x23, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x9a, extendPacket4 0x2a, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x2c, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x2e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x3f, extendPacket4 0x2f, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x245c⟩,
      ⟨0, 2, extendPacket4 0x55⟩,
      ⟨0, 3, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x2389⟩,
      ⟨1, 3, extendPacket4 0x25a2⟩,
      ⟨2, 3, extendPacket4 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x1, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x73, extendPacket4 0x3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0xe, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x25f7⟩,
      ⟨0, 2, extendPacket4 0x67e⟩,
      ⟨0, 3, extendPacket4 0x1fe⟩,
      ⟨1, 2, extendPacket4 0x2222⟩,
      ⟨1, 3, extendPacket4 0x352b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x94, extendPacket4 0x14, extendPacket4 0x1144⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x21, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x31, extendPacket4 0x1414⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x3f, extendPacket4 0x1441⟩], [
      ⟨0, 1, extendPacket4 0x7d5⟩,
      ⟨0, 2, extendPacket4 0x7d5⟩,
      ⟨0, 3, extendPacket4 0x1177⟩,
      ⟨0, 4, extendPacket4 0x1177⟩,
      ⟨0, 5, extendPacket4 0x1122⟩,
      ⟨1, 3, extendPacket4 0x1709⟩,
      ⟨2, 4, extendPacket4 0x55⟩,
      ⟨4, 5, extendPacket4 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x44, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x4a, extendPacket4 0x8a2⟩], [
      ⟨0, 6, extendPacket4 0x5002⟩,
      ⟨1, 2, extendPacket4 0x1ab⟩,
      ⟨1, 3, extendPacket4 0x2409⟩,
      ⟨1, 4, extendPacket4 0x2222⟩,
      ⟨1, 5, extendPacket4 0x2222⟩,
      ⟨1, 6, extendPacket4 0x6922⟩,
      ⟨2, 3, extendPacket4 0x1ab⟩,
      ⟨2, 4, extendPacket4 0x1ab⟩,
      ⟨2, 5, extendPacket4 0x1ab⟩,
      ⟨2, 6, extendPacket4 0x1aa9⟩,
      ⟨3, 4, extendPacket4 0x1ab⟩,
      ⟨3, 5, extendPacket4 0x1ab⟩,
      ⟨3, 6, extendPacket4 0xda0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9e, extendPacket4 0x4e, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x6a, extendPacket4 0x8a2⟩], [
      ⟨1, 2, extendPacket4 0x1122⟩,
      ⟨1, 3, extendPacket4 0x1709⟩,
      ⟨1, 5, extendPacket4 0x1ab⟩,
      ⟨2, 3, extendPacket4 0x780⟩,
      ⟨2, 6, extendPacket4 0xa20⟩,
      ⟨3, 5, extendPacket4 0x1ab⟩,
      ⟨5, 6, extendPacket4 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b, extendPacket4 0x5b, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x3a, extendPacket4 0x7a, extendPacket4 0x8a2⟩], [
      ⟨0, 1, extendPacket4 0x1122⟩,
      ⟨0, 3, extendPacket4 0x780⟩,
      ⟨0, 6, extendPacket4 0xa20⟩,
      ⟨1, 3, extendPacket4 0x1709⟩,
      ⟨1, 5, extendPacket4 0x1ab⟩,
      ⟨3, 5, extendPacket4 0x1ab⟩,
      ⟨5, 6, extendPacket4 0xa20⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471

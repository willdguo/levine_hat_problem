import Levine.ChartWalshData.SignedPivot4_399Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 399 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 399 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 399 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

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

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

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
    ⟨extendPacket4 0x71, extendPacket4 0x5421⟩,
    ⟨extendPacket4 0xd2, extendPacket4 0x7122⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x7908⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x6980⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x30⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x140⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket4 0x15, extendPacket4 0x5, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x88, extendPacket4 0x8, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x5a, extendPacket4 0xa, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0xb, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x73f3⟩,
      ⟨0, 2, extendPacket4 0x1a83⟩,
      ⟨0, 3, extendPacket4 0x33⟩,
      ⟨1, 2, extendPacket4 0x3bf0⟩,
      ⟨1, 3, extendPacket4 0x29c8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x2b, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x41, extendPacket4 0x31, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x41, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x4a, extendPacket4 0x1122⟩], [
      ⟨0, 1, extendPacket4 0x33⟩,
      ⟨0, 2, extendPacket4 0x13f2⟩,
      ⟨0, 3, extendPacket4 0x120b⟩,
      ⟨0, 4, extendPacket4 0x46b9⟩,
      ⟨0, 5, extendPacket4 0x468a⟩,
      ⟨0, 6, extendPacket4 0x468a⟩,
      ⟨1, 2, extendPacket4 0x1ab0⟩,
      ⟨1, 3, extendPacket4 0x971⟩,
      ⟨1, 5, extendPacket4 0x33⟩,
      ⟨1, 6, extendPacket4 0x33⟩,
      ⟨3, 5, extendPacket4 0x33⟩,
      ⟨4, 5, extendPacket4 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3e, extendPacket4 0xe, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0xf, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x15, extendPacket4 0x2409⟩], [
      ⟨0, 1, extendPacket4 0x268b⟩,
      ⟨0, 2, extendPacket4 0x1ca⟩,
      ⟨0, 3, extendPacket4 0x15f3⟩,
      ⟨0, 4, extendPacket4 0x601⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x2831⟩,
      ⟨1, 4, extendPacket4 0x2140⟩,
      ⟨2, 3, extendPacket4 0x120b⟩,
      ⟨2, 4, extendPacket4 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3b, extendPacket4 0x1b, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x1e, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x35, extendPacket4 0x25, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x120b⟩,
      ⟨0, 2, extendPacket4 0x5379⟩,
      ⟨0, 3, extendPacket4 0x120b⟩,
      ⟨0, 4, extendPacket4 0x33⟩,
      ⟨0, 5, extendPacket4 0x120b⟩,
      ⟨1, 2, extendPacket4 0x1b7a⟩,
      ⟨1, 4, extendPacket4 0x1f9⟩,
      ⟨1, 5, extendPacket4 0x13c1⟩,
      ⟨2, 3, extendPacket4 0x1b49⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4a, extendPacket4 0x1a, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x24, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x2e, extendPacket4 0x4092⟩], [
      ⟨0, 1, extendPacket4 0x5280⟩,
      ⟨0, 2, extendPacket4 0x13f2⟩,
      ⟨0, 3, extendPacket4 0x534a⟩,
      ⟨1, 2, extendPacket4 0x1a83⟩,
      ⟨1, 4, extendPacket4 0x33⟩,
      ⟨1, 5, extendPacket4 0x33⟩,
      ⟨2, 3, extendPacket4 0x1a83⟩,
      ⟨2, 4, extendPacket4 0x942⟩,
      ⟨2, 5, extendPacket4 0x942⟩,
      ⟨3, 4, extendPacket4 0x1ca⟩,
      ⟨3, 5, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x21, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x35, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x6018⟩], [
      ⟨0, 1, extendPacket4 0x61f8⟩,
      ⟨0, 2, extendPacket4 0x46b9⟩,
      ⟨0, 3, extendPacket4 0x534a⟩,
      ⟨0, 4, extendPacket4 0x46b9⟩,
      ⟨0, 5, extendPacket4 0x1238⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x2831⟩,
      ⟨1, 5, extendPacket4 0x1238⟩,
      ⟨2, 3, extendPacket4 0x120b⟩,
      ⟨2, 5, extendPacket4 0x33⟩,
      ⟨3, 5, extendPacket4 0x33⟩,
      ⟨4, 5, extendPacket4 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b, extendPacket4 0x3b, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x44, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x4f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x5280⟩,
      ⟨0, 2, extendPacket4 0x5a3b⟩,
      ⟨0, 3, extendPacket4 0x534a⟩,
      ⟨0, 4, extendPacket4 0x408b⟩,
      ⟨0, 5, extendPacket4 0x408b⟩,
      ⟨0, 6, extendPacket4 0x4141⟩,
      ⟨1, 2, extendPacket4 0x1b7a⟩,
      ⟨1, 4, extendPacket4 0x1ca⟩,
      ⟨1, 5, extendPacket4 0x1ca⟩,
      ⟨1, 6, extendPacket4 0x1ca⟩,
      ⟨2, 3, extendPacket4 0x1b49⟩,
      ⟨2, 4, extendPacket4 0x942⟩,
      ⟨2, 5, extendPacket4 0x942⟩,
      ⟨3, 6, extendPacket4 0x942⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399

import Levine.ChartWalshData.SignedPivot3_1281Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x7], 6, ![
    ⟨extendPacket6 0x25, extendPacket6 0x2c09⟩,
    ⟨extendPacket6 0x56, extendPacket6 0x384a⟩,
    ⟨extendPacket6 0x48, extendPacket6 0x5980⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x124⟩,
    ⟨extendPacket6 0x30, extendPacket6 0x170⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x2600⟩], [
    ⟨16, [
      ⟨extendPacket6 0x48, extendPacket6 0x4, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x1e, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x24, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x2d, extendPacket6 0x5280⟩], [
      ⟨0, 1, extendPacket6 0x2a80⟩,
      ⟨0, 2, extendPacket6 0x588a⟩,
      ⟨0, 3, extendPacket6 0x2c8a⟩,
      ⟨0, 4, extendPacket6 0x2a80⟩,
      ⟨0, 5, extendPacket6 0x2208⟩,
      ⟨1, 2, extendPacket6 0x499c⟩,
      ⟨1, 3, extendPacket6 0x1089⟩,
      ⟨1, 5, extendPacket6 0x1089⟩,
      ⟨2, 3, extendPacket6 0x923⟩,
      ⟨2, 4, extendPacket6 0x49a3⟩,
      ⟨2, 5, extendPacket6 0x4803⟩,
      ⟨3, 5, extendPacket6 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x25, extendPacket6 0x1, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x9, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x17, extendPacket6 0xc21⟩], [
      ⟨0, 1, extendPacket6 0x601⟩,
      ⟨0, 2, extendPacket6 0x601⟩,
      ⟨0, 3, extendPacket6 0x2208⟩,
      ⟨0, 4, extendPacket6 0x601⟩,
      ⟨1, 2, extendPacket6 0x945⟩,
      ⟨1, 3, extendPacket6 0x1a0⟩,
      ⟨2, 3, extendPacket6 0x923⟩,
      ⟨2, 4, extendPacket6 0x945⟩,
      ⟨3, 4, extendPacket6 0x1a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x3, extendPacket6 0x33, extendPacket6 0x1212⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x3a, extendPacket6 0x1212⟩], [
      ⟨0, 1, extendPacket6 0x2402⟩,
      ⟨0, 2, extendPacket6 0x1116⟩,
      ⟨0, 3, extendPacket6 0x7aa⟩,
      ⟨0, 4, extendPacket6 0x34⟩,
      ⟨0, 5, extendPacket6 0x2208⟩,
      ⟨1, 3, extendPacket6 0x10db⟩,
      ⟨1, 5, extendPacket6 0x2409⟩,
      ⟨3, 4, extendPacket6 0x52⟩,
      ⟨3, 5, extendPacket6 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x56, extendPacket6 0x2, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x6, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x76, extendPacket6 0xa, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x68, extendPacket6 0xc, extendPacket6 0x10a4⟩], [
      ⟨0, 2, extendPacket6 0x2208⟩,
      ⟨0, 3, extendPacket6 0x888⟩,
      ⟨1, 2, extendPacket6 0x1082⟩,
      ⟨1, 3, extendPacket6 0x10ef⟩,
      ⟨2, 3, extendPacket6 0x8b7⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x15, extendPacket6 0x11, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0x66, extendPacket6 0x12, extendPacket6 0x3030⟩,
      ⟨extendPacket6 0x43, extendPacket6 0x13, extendPacket6 0x1111⟩], [
      ⟨0, 1, extendPacket6 0x3281⟩,
      ⟨0, 4, extendPacket6 0x34⟩,
      ⟨1, 3, extendPacket6 0x1a0⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x4d, extendPacket6 0xd, extendPacket6 0x40a1⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0xf, extendPacket6 0x40a1⟩], [
      ⟨0, 1, extendPacket6 0x1801⟩,
      ⟨0, 2, extendPacket6 0x180a⟩,
      ⟨1, 2, extendPacket6 0x499c⟩,
      ⟨1, 3, extendPacket6 0x1a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 1281 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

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

end Levine.ChartWalshPrice.SignedPivot3_1281

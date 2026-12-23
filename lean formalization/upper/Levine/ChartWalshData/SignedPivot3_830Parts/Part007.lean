import Levine.ChartWalshData.SignedPivot3_830Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 830 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 830 ledger1.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 830 := ⟨ledger1, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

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

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x61], 6, ![
    ⟨extendPacket2 0x72, extendPacket2 0x6012⟩,
    ⟨extendPacket2 0x64, extendPacket2 0x7e18⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x51, extendPacket2 0x5001⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x660⟩], [
    ⟨8, [
      ⟨extendPacket2 0x6, extendPacket2 0xb, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x1a, extendPacket2 0xc0c⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x26, extendPacket2 0x618⟩], [
      ⟨0, 1, extendPacket2 0xa20⟩,
      ⟨0, 3, extendPacket2 0x2094⟩,
      ⟨1, 2, extendPacket2 0x61e⟩,
      ⟨1, 3, extendPacket2 0x268a⟩,
      ⟨1, 4, extendPacket2 0xc3e⟩,
      ⟨1, 5, extendPacket2 0x61e⟩,
      ⟨3, 4, extendPacket2 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x23, extendPacket2 0x11, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x47, extendPacket2 0x13, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x18, extendPacket2 0xc, extendPacket2 0x7800⟩], [
      ⟨0, 1, extendPacket2 0x4803⟩,
      ⟨0, 2, extendPacket2 0x6001⟩,
      ⟨0, 3, extendPacket2 0x6001⟩,
      ⟨0, 4, extendPacket2 0x7088⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x1801⟩,
      ⟨1, 4, extendPacket2 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x4f, extendPacket2 0x17, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x4b, extendPacket2 0x35, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x2a, extendPacket2 0x7800⟩], [
      ⟨0, 1, extendPacket2 0x4803⟩,
      ⟨0, 2, extendPacket2 0x6001⟩,
      ⟨0, 3, extendPacket2 0x6001⟩,
      ⟨0, 4, extendPacket2 0x7088⟩,
      ⟨0, 5, extendPacket2 0x208a⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x1801⟩,
      ⟨1, 4, extendPacket2 0x1801⟩,
      ⟨4, 5, extendPacket2 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x33, extendPacket2 0x19, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x45, extendPacket2 0x3a, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x2d, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x3895⟩,
      ⟨0, 2, extendPacket2 0x1e⟩,
      ⟨0, 3, extendPacket2 0x2094⟩,
      ⟨0, 4, extendPacket2 0x1097⟩,
      ⟨0, 5, extendPacket2 0x208a⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x2094⟩,
      ⟨1, 4, extendPacket2 0x1801⟩,
      ⟨2, 3, extendPacket2 0x1e⟩,
      ⟨3, 4, extendPacket2 0x1e⟩,
      ⟨4, 5, extendPacket2 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x12, extendPacket2 0x21, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x4d, extendPacket2 0x3e, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x37, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x4223⟩,
      ⟨0, 2, extendPacket2 0x408b⟩,
      ⟨0, 3, extendPacket2 0x6001⟩,
      ⟨0, 4, extendPacket2 0x408b⟩,
      ⟨0, 5, extendPacket2 0x2a8⟩,
      ⟨1, 2, extendPacket2 0x600⟩,
      ⟨1, 3, extendPacket2 0x3003⟩,
      ⟨1, 4, extendPacket2 0x600⟩,
      ⟨1, 5, extendPacket2 0xa20⟩,
      ⟨2, 3, extendPacket2 0x2a8⟩,
      ⟨2, 5, extendPacket2 0xa20⟩,
      ⟨3, 4, extendPacket2 0x1089⟩,
      ⟨3, 5, extendPacket2 0x2a8⟩,
      ⟨4, 5, extendPacket2 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x2, extendPacket2 0x29, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x3c, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0x57, extendPacket2 0x1b, extendPacket2 0xc12⟩], [
      ⟨0, 1, extendPacket2 0x896⟩,
      ⟨0, 2, extendPacket2 0x223c⟩,
      ⟨0, 4, extendPacket2 0x208a⟩,
      ⟨0, 5, extendPacket2 0x2d6⟩,
      ⟨1, 2, extendPacket2 0xa20⟩,
      ⟨1, 4, extendPacket2 0x600⟩,
      ⟨1, 5, extendPacket2 0x600⟩,
      ⟨2, 5, extendPacket2 0xa40⟩,
      ⟨4, 5, extendPacket2 0x2c8⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x53, extendPacket2 0x39, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x38, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x31, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x1221⟩,
      ⟨0, 3, extendPacket2 0x1e⟩,
      ⟨0, 4, extendPacket2 0x1089⟩,
      ⟨0, 5, extendPacket2 0x2c8⟩,
      ⟨1, 3, extendPacket2 0x1221⟩,
      ⟨3, 4, extendPacket2 0x1089⟩,
      ⟨3, 5, extendPacket2 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x2b, extendPacket2 0x15, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x4c80⟩], [
      ⟨0, 1, extendPacket2 0x1e01⟩,
      ⟨0, 2, extendPacket2 0x2a8⟩,
      ⟨0, 4, extendPacket2 0x501c⟩,
      ⟨1, 4, extendPacket2 0xe96⟩,
      ⟨2, 4, extendPacket2 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x27, extendPacket2 0x33, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x22, extendPacket2 0x4848⟩], [
      ⟨0, 1, extendPacket2 0x1aa9⟩,
      ⟨0, 4, extendPacket2 0x501c⟩,
      ⟨0, 5, extendPacket2 0x2c8⟩,
      ⟨1, 4, extendPacket2 0xa3e⟩,
      ⟨4, 5, extendPacket2 0x2c8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830

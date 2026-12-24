import Levine.ChartWalshData.SignedPivot4_204Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xd600b1], 7, ![
    ⟨extendPacket2 0x710092, extendPacket2 0x54210c02⟩,
    ⟨extendPacket2 0x1200a4, extendPacket2 0x66621208⟩,
    ⟨extendPacket2 0xc80008, extendPacket2 0x14807f80⟩,
    ⟨extendPacket2 0x9000f1, extendPacket2 0x6a643e41⟩,
    ⟨extendPacket2 0x2000d0, extendPacket2 0x106b04⟩,
    ⟨extendPacket2 0xa40040, extendPacket2 0x12080160⟩,
    ⟨extendPacket2 0xc000e0, extendPacket2 0x6b006b10⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1200b9, extendPacket2 0x2002c, extendPacket2 0x606040a1⟩,
      ⟨extendPacket2 0xb9000a, extendPacket2 0x50035, extendPacket2 0x40a11806⟩,
      ⟨extendPacket2 0x29003c, extendPacket2 0xd0036, extendPacket2 0x280502a8⟩,
      ⟨extendPacket2 0x4a0011, extendPacket2 0xe0048, extendPacket2 0x18064411⟩,
      ⟨extendPacket2 0xc700a2, extendPacket2 0x230051, extendPacket2 0x4b0c12⟩,
      ⟨extendPacket2 0x1d0094, extendPacket2 0x250052, extendPacket2 0x1089120c⟩], [
      ⟨0, 1, extendPacket2 0x630f1214⟩,
      ⟨0, 2, extendPacket2 0x4107061e⟩,
      ⟨0, 3, extendPacket2 0x1d6f0000⟩,
      ⟨0, 4, extendPacket2 0xc14⟩,
      ⟨0, 5, extendPacket2 0x17040897⟩,
      ⟨0, 6, extendPacket2 0x897⟩,
      ⟨1, 2, extendPacket2 0x222f15be⟩,
      ⟨1, 3, extendPacket2 0x2ca604e2⟩,
      ⟨1, 4, extendPacket2 0x1b4⟩,
      ⟨1, 5, extendPacket2 0x10cf10e8⟩,
      ⟨1, 6, extendPacket2 0x1089⟩,
      ⟨2, 3, extendPacket2 0x7cb⟩,
      ⟨2, 4, extendPacket2 0x897⟩,
      ⟨2, 5, extendPacket2 0x78d4141⟩,
      ⟨2, 6, extendPacket2 0x4120⟩,
      ⟨3, 5, extendPacket2 0x329⟩,
      ⟨3, 6, extendPacket2 0x29d⟩,
      ⟨4, 5, extendPacket2 0x1b4⟩,
      ⟨4, 6, extendPacket2 0x1b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9900c7, extendPacket2 0x15000b, extendPacket2 0x40a1004b⟩,
      ⟨extendPacket2 0x1b004a, extendPacket2 0x1f0015, extendPacket2 0x48031806⟩,
      ⟨extendPacket2 0x340017, extendPacket2 0x28001b, extendPacket2 0x78000909⟩,
      ⟨extendPacket2 0x1a0023, extendPacket2 0x460029, extendPacket2 0x11221122⟩,
      ⟨extendPacket2 0x280002, extendPacket2 0x540031, extendPacket2 0x61800066⟩], [
      ⟨0, 1, extendPacket2 0x51ef0897⟩,
      ⟨0, 2, extendPacket2 0x518e0537⟩,
      ⟨0, 3, extendPacket2 0x19cb0c14⟩,
      ⟨0, 4, extendPacket2 0x41200da0⟩,
      ⟨0, 5, extendPacket2 0x52800000⟩,
      ⟨0, 6, extendPacket2 0x56240000⟩,
      ⟨1, 2, extendPacket2 0x21211723⟩,
      ⟨1, 3, extendPacket2 0x280216f6⟩,
      ⟨1, 4, extendPacket2 0x222f1089⟩,
      ⟨1, 5, extendPacket2 0x21211214⟩,
      ⟨1, 6, extendPacket2 0x21060000⟩,
      ⟨2, 3, extendPacket2 0x923061e⟩,
      ⟨2, 4, extendPacket2 0xc14⟩,
      ⟨2, 6, extendPacket2 0x4830000⟩,
      ⟨3, 4, extendPacket2 0x9230061⟩,
      ⟨3, 5, extendPacket2 0x92302fc⟩,
      ⟨4, 5, extendPacket2 0x1b4⟩,
      ⟨4, 6, extendPacket2 0x30e0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3b002b, extendPacket2 0xf002d, extendPacket2 0x8a24c80⟩,
      ⟨extendPacket2 0x32001d, extendPacket2 0x12002e, extendPacket2 0x22224209⟩,
      ⟨extendPacket2 0xc0004c, extendPacket2 0x400046, extendPacket2 0x4b000618⟩,
      ⟨extendPacket2 0x80019, extendPacket2 0x44004c, extendPacket2 0x61800891⟩], [
      ⟨0, 1, extendPacket2 0x4e20000⟩,
      ⟨0, 2, extendPacket2 0x45844c80⟩,
      ⟨0, 3, extendPacket2 0x9420000⟩,
      ⟨0, 5, extendPacket2 0xc14⟩,
      ⟨0, 6, extendPacket2 0x4a40000⟩,
      ⟨1, 2, extendPacket2 0x268b4417⟩,
      ⟨1, 3, extendPacket2 0x7aa029d⟩,
      ⟨1, 4, extendPacket2 0x222f0000⟩,
      ⟨1, 5, extendPacket2 0x29d⟩,
      ⟨1, 6, extendPacket2 0x2825029d⟩,
      ⟨2, 3, extendPacket2 0xda0061e⟩,
      ⟨2, 5, extendPacket2 0x29d⟩,
      ⟨2, 6, extendPacket2 0x78d0e89⟩,
      ⟨3, 5, extendPacket2 0x29d⟩,
      ⟨3, 6, extendPacket2 0xa0a029d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x90008, extendPacket2 0x1d0004, extendPacket2 0x28050780⟩,
      ⟨extendPacket2 0x260021, extendPacket2 0x2a0018, extendPacket2 0x18060505⟩,
      ⟨extendPacket2 0x130029, extendPacket2 0x5b001c, extendPacket2 0x30030285⟩], [
      ⟨0, 1, extendPacket2 0x36f0000⟩,
      ⟨0, 2, extendPacket2 0x270000⟩,
      ⟨0, 3, extendPacket2 0xde60000⟩,
      ⟨0, 4, extendPacket2 0x10ae0000⟩,
      ⟨0, 5, extendPacket2 0x13a00000⟩,
      ⟨0, 6, extendPacket2 0x10890000⟩,
      ⟨1, 2, extendPacket2 0x21210000⟩,
      ⟨1, 3, extendPacket2 0x4a40000⟩,
      ⟨1, 4, extendPacket2 0x270000⟩,
      ⟨1, 5, extendPacket2 0x270000⟩,
      ⟨1, 6, extendPacket2 0x28020000⟩,
      ⟨2, 3, extendPacket2 0x9040483⟩,
      ⟨2, 4, extendPacket2 0x1b4⟩,
      ⟨3, 4, extendPacket2 0x90407aa⟩,
      ⟨3, 5, extendPacket2 0x9040000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3d0036, extendPacket2 0x350003, extendPacket2 0x1089140a⟩,
      ⟨extendPacket2 0x2f003e, extendPacket2 0x370007, extendPacket2 0x3480208a⟩,
      ⟨extendPacket2 0x15001f, extendPacket2 0x61001f, extendPacket2 0x24093480⟩], [
      ⟨0, 2, extendPacket2 0x270923⟩,
      ⟨0, 4, extendPacket2 0x4830da0⟩,
      ⟨0, 6, extendPacket2 0x4830000⟩,
      ⟨1, 2, extendPacket2 0x26ac113d⟩,
      ⟨1, 3, extendPacket2 0x1214⟩,
      ⟨1, 4, extendPacket2 0x220813a0⟩,
      ⟨1, 5, extendPacket2 0x13a00000⟩,
      ⟨1, 6, extendPacket2 0x22080000⟩,
      ⟨2, 3, extendPacket2 0x25a2⟩,
      ⟨2, 4, extendPacket2 0x2c81⟩,
      ⟨2, 5, extendPacket2 0x30e0000⟩,
      ⟨3, 4, extendPacket2 0x7aa⟩,
      ⟨3, 5, extendPacket2 0x9230000⟩,
      ⟨4, 5, extendPacket2 0x30e0000⟩,
      ⟨5, 6, extendPacket2 0xa0a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x140027, extendPacket2 0x38004b, extendPacket2 0x7800410a⟩,
      ⟨extendPacket2 0x6002f, extendPacket2 0x3a004f, extendPacket2 0x1806208a⟩,
      ⟨extendPacket2 0x2e0038, extendPacket2 0x6e0054, extendPacket2 0x60066180⟩], [
      ⟨0, 1, extendPacket2 0x52800000⟩,
      ⟨0, 2, extendPacket2 0x41206896⟩,
      ⟨0, 4, extendPacket2 0x41200da0⟩,
      ⟨0, 6, extendPacket2 0x422e0000⟩,
      ⟨1, 2, extendPacket2 0x2106629c⟩,
      ⟨1, 4, extendPacket2 0x210613a0⟩,
      ⟨1, 6, extendPacket2 0x28020000⟩,
      ⟨2, 3, extendPacket2 0x27629c⟩,
      ⟨2, 4, extendPacket2 0x79ab⟩,
      ⟨3, 4, extendPacket2 0x2707aa⟩,
      ⟨3, 6, extendPacket2 0x270000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf0015, extendPacket2 0x27002a, extendPacket2 0x30032828⟩,
      ⟨extendPacket2 0x330034, extendPacket2 0x4b0032, extendPacket2 0x30032828⟩], [
      ⟨0, 1, extendPacket2 0x17040000⟩,
      ⟨0, 2, extendPacket2 0x142d0c14⟩,
      ⟨0, 3, extendPacket2 0x10890c14⟩,
      ⟨0, 5, extendPacket2 0x13870000⟩,
      ⟨0, 6, extendPacket2 0x10890000⟩,
      ⟨1, 2, extendPacket2 0x352b0537⟩,
      ⟨1, 3, extendPacket2 0x2802061e⟩,
      ⟨1, 4, extendPacket2 0x329⟩,
      ⟨1, 5, extendPacket2 0x21060000⟩,
      ⟨1, 6, extendPacket2 0x28020000⟩,
      ⟨2, 3, extendPacket2 0x2416⟩,
      ⟨2, 4, extendPacket2 0x2802⟩,
      ⟨3, 4, extendPacket2 0x348⟩,
      ⟨3, 5, extendPacket2 0x1b4⟩,
      ⟨4, 5, extendPacket2 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 204 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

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

end Levine.ChartWalshPrice.SignedPivot4_204

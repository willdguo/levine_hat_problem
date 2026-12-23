import Levine.ChartWalshData.SignedPivot3_143Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x140017], 6, ![
    ⟨extendPacket5 0x550071, extendPacket5 0x3a294221⟩,
    ⟨extendPacket5 0x360012, extendPacket5 0x1e6a6662⟩,
    ⟨extendPacket5 0x480048, extendPacket5 0x68806880⟩,
    ⟨extendPacket5 0x340034, extendPacket5 0x780c780c⟩,
    ⟨extendPacket5 0x200020, extendPacket5 0x700070⟩,
    ⟨extendPacket5 0x400040, extendPacket5 0x17001700⟩], [
    ⟨16, [
      ⟨extendPacket5 0x1d0012, extendPacket5 0x50002, extendPacket5 0x42094242⟩,
      ⟨extendPacket5 0x61000d, extendPacket5 0x9000d, extendPacket5 0x42244209⟩,
      ⟨extendPacket5 0x2001f, extendPacket5 0xa000f, extendPacket5 0x66004b⟩,
      ⟨extendPacket5 0x1f0012, extendPacket5 0xf0002, extendPacket5 0x4b0000⟩], [
      ⟨0, 1, extendPacket5 0x286323d7⟩,
      ⟨0, 2, extendPacket5 0x30c2b32⟩,
      ⟨0, 3, extendPacket5 0xbb74b00⟩,
      ⟨1, 2, extendPacket5 0x285f4862⟩,
      ⟨1, 3, extendPacket5 0x3c08da⟩,
      ⟨2, 3, extendPacket5 0x48030000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x160063, extendPacket5 0x120003, extendPacket5 0xc122442⟩,
      ⟨extendPacket5 0xb0019, extendPacket5 0x170015, extendPacket5 0x48320c1⟩,
      ⟨extendPacket5 0x9000b, extendPacket5 0x1d0017, extendPacket5 0x8910483⟩], [
      ⟨0, 1, extendPacket5 0x2d330061⟩,
      ⟨0, 2, extendPacket5 0x3c0000⟩,
      ⟨0, 3, extendPacket5 0x330000⟩,
      ⟨0, 4, extendPacket5 0x3c0362⟩,
      ⟨1, 2, extendPacket5 0x258725d6⟩,
      ⟨1, 4, extendPacket5 0x3c26e6⟩,
      ⟨2, 3, extendPacket5 0x8880000⟩,
      ⟨2, 4, extendPacket5 0x330000⟩,
      ⟨3, 4, extendPacket5 0x330000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x80014, extendPacket5 0x240018, extendPacket5 0x33001818⟩,
      ⟨extendPacket5 0x170006, extendPacket5 0x2b001a, extendPacket5 0x3030618⟩,
      ⟨extendPacket5 0x30008, extendPacket5 0x330024, extendPacket5 0x30031e00⟩], [
      ⟨0, 1, extendPacket5 0x19806060⟩,
      ⟨0, 2, extendPacket5 0x390a6032⟩,
      ⟨0, 3, extendPacket5 0x330000⟩,
      ⟨0, 4, extendPacket5 0x318d0362⟩,
      ⟨0, 5, extendPacket5 0x30c0000⟩,
      ⟨1, 2, extendPacket5 0x280d6530⟩,
      ⟨1, 3, extendPacket5 0x332588⟩,
      ⟨1, 4, extendPacket5 0xf0531⟩,
      ⟨1, 5, extendPacket5 0x30c0601⟩,
      ⟨2, 3, extendPacket5 0x2802⟩,
      ⟨2, 5, extendPacket5 0x3031207⟩,
      ⟨3, 4, extendPacket5 0x1980⟩,
      ⟨3, 5, extendPacket5 0x3031a83⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x14001a, extendPacket5 0x180026, extendPacket5 0x28280942⟩,
      ⟨extendPacket5 0x150005, extendPacket5 0x210029, extendPacket5 0x28280909⟩,
      ⟨extendPacket5 0x140017, extendPacket5 0x18002b, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x285023d7⟩,
      ⟨0, 2, extendPacket5 0x480c2b32⟩,
      ⟨0, 3, extendPacket5 0x68ba0330⟩,
      ⟨0, 4, extendPacket5 0x286c0000⟩,
      ⟨0, 5, extendPacket5 0x283e0330⟩,
      ⟨1, 2, extendPacket5 0x280d2863⟩,
      ⟨1, 3, extendPacket5 0x20eb⟩,
      ⟨1, 5, extendPacket5 0x330⟩,
      ⟨2, 3, extendPacket5 0x2802⟩,
      ⟨2, 5, extendPacket5 0x303⟩,
      ⟨3, 5, extendPacket5 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa0011, extendPacket5 0x2e0031, extendPacket5 0x11441111⟩,
      ⟨extendPacket5 0x10003, extendPacket5 0x390033, extendPacket5 0x11441111⟩], [
      ⟨0, 1, extendPacket5 0x12386661⟩,
      ⟨0, 2, extendPacket5 0x12046032⟩,
      ⟨0, 3, extendPacket5 0x3c0000⟩,
      ⟨0, 4, extendPacket5 0x126a0362⟩,
      ⟨0, 5, extendPacket5 0x30c0632⟩,
      ⟨1, 2, extendPacket5 0x5d4830⟩,
      ⟨1, 3, extendPacket5 0x3c1980⟩,
      ⟨1, 4, extendPacket5 0x610330⟩,
      ⟨1, 5, extendPacket5 0x30c0330⟩,
      ⟨2, 3, extendPacket5 0xf0000⟩,
      ⟨2, 5, extendPacket5 0x3030000⟩,
      ⟨3, 4, extendPacket5 0xf0000⟩,
      ⟨4, 5, extendPacket5 0x3030000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1c001c, extendPacket5 0x3c003c, extendPacket5 0x66004c8⟩,
      ⟨extendPacket5 0x2b000e, extendPacket5 0x7003e, extendPacket5 0x483001e⟩,
      ⟨extendPacket5 0x29002b, extendPacket5 0xd0007, extendPacket5 0x2850483⟩,
      ⟨extendPacket5 0x4a0065, extendPacket5 0xe0019, extendPacket5 0x660055⟩], [
      ⟨0, 1, extendPacket5 0x268b6363⟩,
      ⟨0, 2, extendPacket5 0x480c6885⟩,
      ⟨0, 3, extendPacket5 0x483f08b7⟩,
      ⟨0, 4, extendPacket5 0x30c0033⟩,
      ⟨0, 5, extendPacket5 0x3c0632⟩,
      ⟨1, 2, extendPacket5 0x208568e4⟩,
      ⟨1, 3, extendPacket5 0x53e2d3f⟩,
      ⟨1, 4, extendPacket5 0x56c25b7⟩,
      ⟨1, 5, extendPacket5 0x65c0653⟩,
      ⟨2, 3, extendPacket5 0x8882086⟩,
      ⟨2, 4, extendPacket5 0x20b5⟩,
      ⟨2, 5, extendPacket5 0x884⟩,
      ⟨3, 5, extendPacket5 0x884⟩,
      ⟨4, 5, extendPacket5 0x33⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 143 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 143 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143

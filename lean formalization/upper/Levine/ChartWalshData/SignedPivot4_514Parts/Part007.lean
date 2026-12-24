import Levine.ChartWalshData.SignedPivot4_514Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 514 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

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

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x7, 0x9a], 6, ![
    ⟨extendPacket2 0xf5, extendPacket2 0x3309⟩,
    ⟨extendPacket2 0xde, extendPacket2 0x7f8a⟩,
    ⟨extendPacket2 0x18, extendPacket2 0x7f84⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x6190⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x340⟩,
    ⟨extendPacket2 0xe8, extendPacket2 0x61a0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x18, extendPacket2 0x4, extendPacket2 0x5280⟩,
      ⟨extendPacket2 0x33, extendPacket2 0x7, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x3d, extendPacket2 0x9, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0xe, extendPacket2 0xe, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x21, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x25, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x42c7⟩,
      ⟨0, 2, extendPacket2 0x11c6⟩,
      ⟨0, 3, extendPacket2 0x1381⟩,
      ⟨0, 5, extendPacket2 0x1ca⟩,
      ⟨1, 2, extendPacket2 0x41fc⟩,
      ⟨1, 3, extendPacket2 0xb⟩,
      ⟨1, 5, extendPacket2 0x4141⟩,
      ⟨2, 3, extendPacket2 0x247⟩,
      ⟨2, 5, extendPacket2 0xb6⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xde, extendPacket2 0x2, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x3, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x16, extendPacket2 0xa, extendPacket2 0x1212⟩,
      ⟨extendPacket2 0xd0, extendPacket2 0xc, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0x25, extendPacket2 0xd, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x247⟩,
      ⟨0, 2, extendPacket2 0x247⟩,
      ⟨0, 3, extendPacket2 0x1381⟩,
      ⟨1, 2, extendPacket2 0xdc1⟩,
      ⟨1, 3, extendPacket2 0xcb6⟩,
      ⟨2, 3, extendPacket2 0x2f1⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc8, extendPacket2 0x8, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x26, extendPacket2 0x186⟩,
      ⟨extendPacket2 0xdb, extendPacket2 0x27, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0xd5, extendPacket2 0x29, extendPacket2 0x3030⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x2b, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x5146⟩,
      ⟨0, 2, extendPacket2 0x11cd⟩,
      ⟨0, 3, extendPacket2 0x1007⟩,
      ⟨0, 5, extendPacket2 0x208a⟩,
      ⟨1, 2, extendPacket2 0x408b⟩,
      ⟨1, 3, extendPacket2 0x41f7⟩,
      ⟨1, 5, extendPacket2 0x41fc⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xf5, extendPacket2 0x1, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0xfb, extendPacket2 0xf, extendPacket2 0x5280⟩,
      ⟨extendPacket2 0x9e, extendPacket2 0x12, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x58, extendPacket2 0x14, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0xad, extendPacket2 0x15, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x73, extendPacket2 0x17, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x7b3b⟩,
      ⟨0, 2, extendPacket2 0x2270⟩,
      ⟨0, 3, extendPacket2 0x11c6⟩,
      ⟨0, 4, extendPacket2 0x203c⟩,
      ⟨1, 2, extendPacket2 0x57a⟩,
      ⟨1, 3, extendPacket2 0x4080⟩,
      ⟨1, 4, extendPacket2 0x403d⟩,
      ⟨3, 4, extendPacket2 0x386⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb5, extendPacket2 0x11, extendPacket2 0x3048⟩,
      ⟨extendPacket2 0x36, extendPacket2 0x22, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x38, extendPacket2 0x2c, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x2f, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x6b, extendPacket2 0x13, extendPacket2 0x4141⟩], [
      ⟨0, 1, extendPacket2 0x530a⟩,
      ⟨0, 2, extendPacket2 0x214b⟩,
      ⟨0, 3, extendPacket2 0x2081⟩,
      ⟨0, 4, extendPacket2 0x303b⟩,
      ⟨0, 5, extendPacket2 0x308d⟩,
      ⟨1, 2, extendPacket2 0x443b⟩,
      ⟨1, 3, extendPacket2 0x4547⟩,
      ⟨1, 4, extendPacket2 0x4141⟩,
      ⟨1, 5, extendPacket2 0x4141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514

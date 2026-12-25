import Levine.ChartWalshData.SignedPivot5_424Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_424

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 424 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x120172, 0xbc009c], 7, ![
    ⟨extendPacket0 0xe101f1, extendPacket0 0x50052901⟩,
    ⟨extendPacket0 0x64006c, extendPacket0 0x78080788⟩,
    ⟨extendPacket0 0x15a015a, extendPacket0 0x60826082⟩,
    ⟨extendPacket0 0x1280118, extendPacket0 0x6900684⟩,
    ⟨extendPacket0 0x880120, extendPacket0 0x7aa07910⟩,
    ⟨extendPacket0 0xc80088, extendPacket0 0x7ac07aa0⟩,
    ⟨extendPacket0 0x10001c8, extendPacket0 0x790003c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe10042, extendPacket0 0x1000c, extendPacket0 0x50056006⟩,
      ⟨extendPacket0 0x16002e, extendPacket0 0xe000e, extendPacket0 0xa0a6006⟩,
      ⟨extendPacket0 0xec0042, extendPacket0 0x12000c, extendPacket0 0x2a80000⟩,
      ⟨extendPacket0 0xd0042, extendPacket0 0x13000c, extendPacket0 0x10a40000⟩,
      ⟨extendPacket0 0x1b0042, extendPacket0 0x1d000c, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0x18040000⟩,
      ⟨0, 2, extendPacket0 0x416b0000⟩,
      ⟨0, 3, extendPacket0 0x416b216a⟩,
      ⟨0, 4, extendPacket0 0x50f50000⟩,
      ⟨1, 2, extendPacket0 0x99a6283⟩,
      ⟨1, 3, extendPacket0 0x216a01b7⟩,
      ⟨1, 4, extendPacket0 0x99a0000⟩,
      ⟨2, 3, extendPacket0 0x23e822b1⟩,
      ⟨2, 4, extendPacket0 0x99a0000⟩,
      ⟨3, 4, extendPacket0 0x2820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x64006c, extendPacket0 0x20002, extendPacket0 0x78000780⟩,
      ⟨extendPacket0 0x850038, extendPacket0 0x30018, extendPacket0 0x28050780⟩,
      ⟨extendPacket0 0x4d006c, extendPacket0 0x230002, extendPacket0 0x10890000⟩,
      ⟨extendPacket0 0x165006c, extendPacket0 0x2b0002, extendPacket0 0x44440000⟩,
      ⟨extendPacket0 0x3f006c, extendPacket0 0x2f0002, extendPacket0 0x4c80000⟩], [
      ⟨0, 1, extendPacket0 0x28022802⟩,
      ⟨0, 3, extendPacket0 0x416e216a⟩,
      ⟨0, 5, extendPacket0 0x50070000⟩,
      ⟨1, 2, extendPacket0 0x96822b1⟩,
      ⟨1, 3, extendPacket0 0x216a0660⟩,
      ⟨1, 4, extendPacket0 0xfe6⟩,
      ⟨2, 3, extendPacket0 0x258822b1⟩,
      ⟨2, 4, extendPacket0 0xb180000⟩,
      ⟨2, 5, extendPacket0 0x2700000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_424

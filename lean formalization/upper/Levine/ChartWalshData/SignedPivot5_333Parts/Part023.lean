import Levine.ChartWalshData.SignedPivot5_333Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot5_333

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0xaa00ec], 8, ![
    ⟨extendPacket2 0xb100b1, extendPacket2 0x56415641⟩,
    ⟨extendPacket2 0x1e401d2, extendPacket2 0x52084c02⟩,
    ⟨extendPacket2 0x1d201e4, extendPacket2 0x4c025208⟩,
    ⟨extendPacket2 0x100010, extendPacket2 0x40004⟩,
    ⟨extendPacket2 0x1a001a0, extendPacket2 0x2a102a10⟩,
    ⟨extendPacket2 0x4001c0, extendPacket2 0x602a60⟩,
    ⟨extendPacket2 0x880088, extendPacket2 0x7c807c80⟩,
    ⟨extendPacket2 0x1000100, extendPacket2 0x29002900⟩], [
    ⟨16, [
      ⟨extendPacket2 0x360026, extendPacket2 0x6000e, extendPacket2 0x140a140a⟩,
      ⟨extendPacket2 0x4400a3, extendPacket2 0x120023, extendPacket2 0x78003003⟩,
      ⟨extendPacket2 0x40024, extendPacket2 0x320024, extendPacket2 0x28282828⟩,
      ⟨extendPacket2 0x320095, extendPacket2 0x340025, extendPacket2 0x44220c21⟩], [
      ⟨0, 1, extendPacket2 0x46700483⟩,
      ⟨0, 2, extendPacket2 0x5be812d1⟩,
      ⟨0, 3, extendPacket2 0x12b0⟩,
      ⟨0, 4, extendPacket2 0x1b022802⟩,
      ⟨0, 5, extendPacket2 0x440812b0⟩,
      ⟨1, 2, extendPacket2 0xb8b0b8b⟩,
      ⟨1, 3, extendPacket2 0x483⟩,
      ⟨1, 4, extendPacket2 0xb8b2389⟩,
      ⟨1, 5, extendPacket2 0x2780483⟩,
      ⟨2, 3, extendPacket2 0x239⟩,
      ⟨2, 4, extendPacket2 0x4832802⟩,
      ⟨2, 5, extendPacket2 0x9f30258⟩,
      ⟨4, 5, extendPacket2 0x23890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x870036, extendPacket2 0x70006, extendPacket2 0x48481e00⟩,
      ⟨extendPacket2 0x830044, extendPacket2 0x350014, extendPacket2 0x30307800⟩,
      ⟨extendPacket2 0x140012, extendPacket2 0x3a0022, extendPacket2 0x18186600⟩,
      ⟨extendPacket2 0x220036, extendPacket2 0x3c0006, extendPacket2 0x60600000⟩], [
      ⟨0, 1, extendPacket2 0x527a59b0⟩,
      ⟨0, 2, extendPacket2 0x129042b2⟩,
      ⟨0, 3, extendPacket2 0x56980000⟩,
      ⟨0, 4, extendPacket2 0x6e725f0a⟩,
      ⟨0, 5, extendPacket2 0x46704408⟩,
      ⟨1, 2, extendPacket2 0x2190d31⟩,
      ⟨1, 3, extendPacket2 0x2190000⟩,
      ⟨1, 4, extendPacket2 0x2192c81⟩,
      ⟨1, 5, extendPacket2 0x2190000⟩,
      ⟨2, 3, extendPacket2 0xd110000⟩,
      ⟨2, 4, extendPacket2 0xd112802⟩,
      ⟨2, 5, extendPacket2 0xd110000⟩,
      ⟨3, 4, extendPacket2 0x21900000⟩,
      ⟨3, 5, extendPacket2 0x610000⟩,
      ⟨4, 5, extendPacket2 0x2389⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_333

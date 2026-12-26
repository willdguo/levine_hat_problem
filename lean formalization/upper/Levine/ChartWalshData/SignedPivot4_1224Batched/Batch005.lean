import Levine.ChartWalshData.SignedPivot4_1224Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1224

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

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x8800c6], 7, ![
    ⟨extendPacket4 0x310031, extendPacket4 0x55015501⟩,
    ⟨extendPacket4 0xba00b2, extendPacket4 0x3b824402⟩,
    ⟨extendPacket4 0xec0008, extendPacket4 0x23887f80⟩,
    ⟨extendPacket4 0x100010, extendPacket4 0x40004⟩,
    ⟨extendPacket4 0x400020, extendPacket4 0x6100050⟩,
    ⟨extendPacket4 0x600084, extendPacket4 0x6405a48⟩,
    ⟨extendPacket4 0xc800c0, extendPacket4 0x5ba02420⟩], [
    ⟨16, [
      ⟨extendPacket4 0x310008, extendPacket4 0x10004, extendPacket4 0x55001980⟩,
      ⟨extendPacket4 0x210011, extendPacket4 0x90011, extendPacket4 0x5051111⟩,
      ⟨extendPacket4 0x460019, extendPacket4 0xe0015, extendPacket4 0x18060891⟩,
      ⟨extendPacket4 0x240008, extendPacket4 0x440004, extendPacket4 0x28280000⟩,
      ⟨extendPacket4 0x620008, extendPacket4 0x4a0004, extendPacket4 0x60060000⟩,
      ⟨extendPacket4 0x50008, extendPacket4 0x4d0004, extendPacket4 0x2d0000⟩], [
      ⟨0, 1, extendPacket4 0x11080000⟩,
      ⟨0, 2, extendPacket4 0x12b0b81⟩,
      ⟨0, 3, extendPacket4 0x55780000⟩,
      ⟨0, 4, extendPacket4 0x1108⟩,
      ⟨0, 5, extendPacket4 0x1380⟩,
      ⟨0, 6, extendPacket4 0x40210000⟩,
      ⟨1, 2, extendPacket4 0x31020000⟩,
      ⟨1, 3, extendPacket4 0x28280000⟩,
      ⟨1, 6, extendPacket4 0x48030000⟩,
      ⟨2, 3, extendPacket4 0xaa0000⟩,
      ⟨2, 4, extendPacket4 0x8d0⟩,
      ⟨2, 5, extendPacket4 0x1150⟩,
      ⟨3, 6, extendPacket4 0xaa0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x270018, extendPacket4 0x17000c, extendPacket4 0x3031980⟩,
      ⟨extendPacket4 0x30001, extendPacket4 0x530019, extendPacket4 0x3031111⟩,
      ⟨extendPacket4 0x270009, extendPacket4 0x17001d, extendPacket4 0x891⟩], [
      ⟨0, 1, extendPacket4 0x41a00000⟩,
      ⟨0, 2, extendPacket4 0x10230b81⟩,
      ⟨0, 4, extendPacket4 0x1108⟩,
      ⟨0, 5, extendPacket4 0x1380⟩,
      ⟨0, 6, extendPacket4 0x1810000⟩,
      ⟨1, 2, extendPacket4 0x13720000⟩,
      ⟨1, 6, extendPacket4 0x425b0000⟩,
      ⟨2, 4, extendPacket4 0x8d0⟩,
      ⟨2, 5, extendPacket4 0x1150⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1224 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1224 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 1224) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

import Levine.ChartWalshData.SignedPivot4_1213Batched.Batch003

namespace Levine.ChartWalshPrice.SignedPivot4_1213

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

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x9008c008f0047], 3, ![
    ⟨extendPacket2 0x2000100030003, extendPacket2 0x6666555533333333⟩,
    ⟨extendPacket2 0x4000200050005, extendPacket2 0x787866662d2d2d2d⟩,
    ⟨extendPacket2 0x9000c00090008, extendPacket2 0x2ad507f82ad57f80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x200030006000b, extendPacket2 0x1000300030005, extendPacket2 0x60603030181840a1⟩,
      ⟨extendPacket2 0x6000d000a000d, extendPacket2 0x3000500050006, extendPacket2 0x18185028186040a1⟩,
      ⟨extendPacket2 0x9000e000c000b, extendPacket2 0x4000600060005, extendPacket2 0x2850601800780000⟩,
      ⟨extendPacket2 0xd00030006000b, extendPacket2 0x6000300030005, extendPacket2 0x5028000000000000⟩], [
      ⟨0, 1, extendPacket2 0x5279755052f826a1⟩,
      ⟨0, 2, extendPacket2 0x6808145814586489⟩,
      ⟨1, 2, extendPacket2 0x1a7a25780a5862d1⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb000200050008, extendPacket2 0x5000200020004, extendPacket2 0x483066024096180⟩,
      ⟨extendPacket2 0xf000c000f000e, extendPacket2 0x7000400070007, extendPacket2 0x48302a824096180⟩,
      ⟨extendPacket2 0xb000f00050008, extendPacket2 0x5000700020004, extendPacket2 0x4c800000000⟩], [
      ⟨0, 1, extendPacket2 0x2f0302d04e890780⟩,
      ⟨0, 2, extendPacket2 0x29284e8a68286489⟩,
      ⟨1, 2, extendPacket2 0x26a142f9062b62d1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1213 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1213 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1213 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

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

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 1213) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

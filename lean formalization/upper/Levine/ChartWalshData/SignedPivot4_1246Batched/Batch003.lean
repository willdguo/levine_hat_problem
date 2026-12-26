import Levine.ChartWalshData.SignedPivot4_1246Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1246 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1246 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x110032007300f100f600c200110072, 0xc2009d00ed006c00cb005500da00b9], 3, ![
    ⟨extendPacket1 0x40005000700020007000500040004, extendPacket1 0x78782d2d4b4b66664b4b2d2d78787878⟩,
    ⟨extendPacket1 0x80009001200110023006e000a0023, extendPacket1 0x7f802ad566625551336367de19e63363⟩,
    ⟨extendPacket1 0x110013002100250042000d00130042, extendPacket1 0x5551333755052d7d607652ad33376076⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8000c001200130007000500170023, extendPacket1 0x20003000200030001000100050002, extendPacket1 0x66000618442203034803280542090303⟩,
      ⟨extendPacket1 0x110016001500250023000d001d0027, extendPacket1 0x40005000300040002000400070003, extendPacket1 0x55000618052809093003500542090303⟩,
      ⟨extendPacket1 0x15001a002100270024000800170023, extendPacket1 0x50006000400050003000500050002, extendPacket1 0x90910c255000a0a7800780000000000⟩,
      ⟨extendPacket1 0x19001f002600130007000500170023, extendPacket1 0x60007000500030001000100050002, extendPacket1 0x2a8010c2140a00000000000000000000⟩,
      ⟨extendPacket1 0x1d000c001200130007000500170023, extendPacket1 0x70003000200030001000100050002, extendPacket1 0x10890000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x58da14fc01ab0bf338b51085602b4721⟩,
      ⟨0, 2, extendPacket1 0x61801c9e11985a5a14a379810ca214a3⟩,
      ⟨1, 2, extendPacket1 0x6510a3c401b4361448b09052a295028⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1246 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1246 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

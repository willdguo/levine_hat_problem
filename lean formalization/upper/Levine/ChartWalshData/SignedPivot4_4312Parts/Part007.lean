import Levine.ChartWalshData.SignedPivot4_4312Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4312 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4312 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0x44], 6, ![
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xb2, extendPacket0 0x4552⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x154⟩,
    ⟨extendPacket0 0xf4, extendPacket0 0x5f08⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x2320⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x9, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x24, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x25, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x4740⟩,
      ⟨0, 2, extendPacket0 0x1177⟩,
      ⟨0, 3, extendPacket0 0x4451⟩,
      ⟨0, 5, extendPacket0 0x2ef⟩,
      ⟨1, 2, extendPacket0 0x3369⟩,
      ⟨1, 5, extendPacket0 0x2208⟩,
      ⟨2, 3, extendPacket0 0x51⟩,
      ⟨2, 5, extendPacket0 0x51⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x1, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x3, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x2c, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x2e, extendPacket0 0x1806⟩], [
      ⟨0, 1, extendPacket0 0x1801⟩,
      ⟨0, 2, extendPacket0 0x524⟩,
      ⟨0, 3, extendPacket0 0x1402⟩,
      ⟨0, 5, extendPacket0 0x138e⟩,
      ⟨1, 2, extendPacket0 0x1b57⟩,
      ⟨1, 3, extendPacket0 0xa36⟩,
      ⟨1, 5, extendPacket0 0xf04⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0xb, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x26, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x27, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0xbc8⟩,
      ⟨0, 2, extendPacket0 0x1177⟩,
      ⟨0, 3, extendPacket0 0x51⟩,
      ⟨0, 5, extendPacket0 0x2ef⟩,
      ⟨1, 2, extendPacket0 0x19e9⟩,
      ⟨1, 3, extendPacket0 0x888⟩,
      ⟨1, 5, extendPacket0 0x888⟩,
      ⟨2, 3, extendPacket0 0x51⟩,
      ⟨2, 5, extendPacket0 0x51⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x8a, extendPacket0 0xe, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0xed, extendPacket0 0x13, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x14, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x57, extendPacket0 0x15, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x2ef⟩,
      ⟨0, 2, extendPacket0 0x109f⟩,
      ⟨0, 3, extendPacket0 0x1130⟩,
      ⟨0, 4, extendPacket0 0x10ce⟩,
      ⟨1, 2, extendPacket0 0x1e8⟩,
      ⟨1, 3, extendPacket0 0x888⟩,
      ⟨1, 4, extendPacket0 0x888⟩,
      ⟨2, 4, extendPacket0 0x1e8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4312 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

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

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x2400f300b40025, 0x78005c00e80079], 6, ![
    ⟨extendPacket1 0x190019003900ca, extendPacket1 0x2ac12ac12b813fc2⟩,
    ⟨extendPacket1 0xca00fc00ea0039, extendPacket1 0x3fc220883e822b81⟩,
    ⟨extendPacket1 0x4800ea00480048, extendPacket1 0x7bc43e827bc47bc4⟩,
    ⟨extendPacket1 0xfc006800fc00fc, extendPacket1 0x20887a8420882088⟩,
    ⟨extendPacket1 0x50005000700050, extendPacket1 0x450045005100450⟩,
    ⟨extendPacket1 0x8000a000a00080, extendPacket1 0x2260232023202260⟩], [
    ⟨16, [
      ⟨extendPacket1 0x5100f300c500f3, extendPacket1 0x5000500090003, extendPacket1 0x5005144109091441⟩,
      ⟨extendPacket1 0xe5000f001600c5, extendPacket1 0x90007000a000a, extendPacket1 0xa41004b0a0a0909⟩,
      ⟨extendPacket1 0x100710001000f, extendPacket1 0x1500090015000b, extendPacket1 0x1441500505053048⟩,
      ⟨extendPacket1 0x1b002100020018, extendPacket1 0x27001900260014, extendPacket1 0x4c80441106062d00⟩,
      ⟨extendPacket1 0x7c002e00c500f3, extendPacket1 0x28001e00090003, extendPacket1 0x2a8001e00000000⟩,
      ⟨extendPacket1 0x2d00f300c500f3, extendPacket1 0x2d000500090003, extendPacket1 0x2d000000000000⟩], [
      ⟨0, 1, extendPacket1 0xd9c008f0a202d3d⟩,
      ⟨0, 2, extendPacket1 0x9010412039d2959⟩,
      ⟨0, 3, extendPacket1 0x282800de039d3858⟩,
      ⟨0, 4, extendPacket1 0x465049d05272dc4⟩,
      ⟨0, 5, extendPacket1 0x2af7000000000000⟩,
      ⟨1, 2, extendPacket1 0x44610000008f0000⟩,
      ⟨1, 3, extendPacket1 0x8f008f0107⟩,
      ⟨1, 4, extendPacket1 0x14ec00de05a80000⟩,
      ⟨1, 5, extendPacket1 0x49d0000078f0000⟩,
      ⟨2, 3, extendPacket1 0x8f100600000000⟩,
      ⟨2, 4, extendPacket1 0x4ea0412008f04eb⟩,
      ⟨2, 5, extendPacket1 0x40fc0000008f0000⟩,
      ⟨3, 4, extendPacket1 0x444700000000⟩,
      ⟨3, 5, extendPacket1 0x20d7000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1900e5002f0071, extendPacket1 0x10003000b0006, extendPacket1 0x2a800a41208a5005⟩,
      ⟨extendPacket1 0x2f005c00170017, extendPacket1 0xb0022001f001f, extendPacket1 0x348002a80a0a4209⟩,
      ⟨extendPacket1 0x18000c005c007c, extendPacket1 0x14003200280028, extendPacket1 0x1e00019802a802a8⟩,
      ⟨extendPacket1 0x19001a0065000d, extendPacket1 0x100340029002e, extendPacket1 0x942282810a4⟩,
      ⟨extendPacket1 0x190003002f0071, extendPacket1 0x10035000b0006, extendPacket1 0x3300000000⟩], [
      ⟨0, 1, extendPacket1 0x34b4080728280251⟩,
      ⟨0, 2, extendPacket1 0xa2008070a204631⟩,
      ⟨0, 3, extendPacket1 0x20a0000001ba3029⟩,
      ⟨0, 4, extendPacket1 0xa200a710a200000⟩,
      ⟨0, 5, extendPacket1 0xa712828361c⟩,
      ⟨1, 2, extendPacket1 0x1071000001ba0000⟩,
      ⟨1, 3, extendPacket1 0x141400000000008f⟩,
      ⟨1, 4, extendPacket1 0x14ec00de008f008f⟩,
      ⟨1, 5, extendPacket1 0x120039d0076⟩,
      ⟨2, 3, extendPacket1 0x1ba40fd⟩,
      ⟨2, 4, extendPacket1 0x4ea005100004460⟩,
      ⟨2, 5, extendPacket1 0x12000000076⟩,
      ⟨3, 4, extendPacket1 0x8f008f⟩,
      ⟨3, 5, extendPacket1 0x2059⟩,
      ⟨4, 5, extendPacket1 0x22700000643⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2e00190071002e, extendPacket1 0x1e00010005001d, extendPacket1 0x60062a8050056006⟩,
      ⟨extendPacket1 0x2001600140002, extendPacket1 0x260006002c0025, extendPacket1 0x60061e0050286006⟩,
      ⟨extendPacket1 0x2e002d002d002e, extendPacket1 0x1e002b002d001d, extendPacket1 0x1089002d0000⟩,
      ⟨extendPacket1 0x2e00150071002e, extendPacket1 0x1e00330005001d, extendPacket1 0x240900000000⟩], [
      ⟨0, 1, extendPacket1 0xa2000000000⟩,
      ⟨0, 2, extendPacket1 0xeec50020000⟩,
      ⟨0, 3, extendPacket1 0x1089233d0076⟩,
      ⟨0, 4, extendPacket1 0x20a0202f0000202f⟩,
      ⟨0, 5, extendPacket1 0x202f008f⟩,
      ⟨1, 3, extendPacket1 0x7702a812210000⟩,
      ⟨1, 4, extendPacket1 0x8f008f00000000⟩,
      ⟨1, 5, extendPacket1 0x8f228710890000⟩,
      ⟨2, 3, extendPacket1 0x4004108940044004⟩,
      ⟨2, 4, extendPacket1 0x400404cc00004004⟩,
      ⟨2, 5, extendPacket1 0x4004141440044004⟩,
      ⟨3, 5, extendPacket1 0x20d70000219520d6⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4312 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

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

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xb4, 0x88], 6, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0xea, extendPacket2 0x3e82⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x444⟩,
    ⟨extendPacket2 0xfc, extendPacket2 0x2088⟩,
    ⟨extendPacket2 0x70, extendPacket2 0x510⟩,
    ⟨extendPacket2 0xa8, extendPacket2 0x5ca0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1, extendPacket2 0x15, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x1f, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x22, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x2c, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x2d, extendPacket2 0x2409⟩], [
      ⟨0, 1, extendPacket2 0x263f⟩,
      ⟨0, 3, extendPacket2 0x50a8⟩,
      ⟨0, 4, extendPacket2 0x4021⟩,
      ⟨0, 5, extendPacket2 0x549f⟩,
      ⟨1, 2, extendPacket2 0x22a2⟩,
      ⟨1, 3, extendPacket2 0x22a2⟩,
      ⟨1, 4, extendPacket2 0x1706⟩,
      ⟨1, 5, extendPacket2 0x22a2⟩,
      ⟨2, 5, extendPacket2 0xaa⟩,
      ⟨3, 4, extendPacket2 0x527⟩,
      ⟨3, 5, extendPacket2 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x71, extendPacket2 0x5, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x16, extendPacket2 0xa, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x27, extendPacket2 0xb, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x26, extendPacket2 0x606⟩], [
      ⟨0, 1, extendPacket2 0x5c17⟩,
      ⟨0, 2, extendPacket2 0x5435⟩,
      ⟨0, 3, extendPacket2 0x5435⟩,
      ⟨1, 2, extendPacket2 0x69f⟩,
      ⟨1, 3, extendPacket2 0x202⟩,
      ⟨1, 5, extendPacket2 0x202⟩,
      ⟨2, 5, extendPacket2 0x49d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x41, extendPacket2 0x11, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x65, extendPacket2 0x29, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x33, extendPacket2 0x330⟩,
      ⟨extendPacket2 0xea, extendPacket2 0x2, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0xcd, extendPacket2 0x9, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x2a80⟩,
      ⟨0, 3, extendPacket2 0x1023⟩,
      ⟨0, 4, extendPacket2 0x1023⟩,
      ⟨1, 3, extendPacket2 0x2cb5⟩,
      ⟨1, 4, extendPacket2 0x3b8⟩,
      ⟨1, 5, extendPacket2 0xa20⟩,
      ⟨3, 5, extendPacket2 0x243d⟩,
      ⟨4, 5, extendPacket2 0x1ba⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

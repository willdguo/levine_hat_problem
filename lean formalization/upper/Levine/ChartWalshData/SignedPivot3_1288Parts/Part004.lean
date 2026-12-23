import Levine.ChartWalshData.SignedPivot3_1288Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1288 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x31003300050033, 0xc003d0038000c], 5, ![
    ⟨extendPacket0 0x42001100420011, extendPacket0 0x4e4255014e425501⟩,
    ⟨extendPacket0 0x3c003c0045003c, extendPacket0 0x688068805090688⟩,
    ⟨extendPacket0 0x11002a00400022, extendPacket0 0x550118c228246742⟩,
    ⟨extendPacket0 0x30003000300030, extendPacket0 0x170017001700170⟩,
    ⟨extendPacket0 0x40004000680040, extendPacket0 0x2824282456802824⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc00070007000f, extendPacket0 0xa000700030007, extendPacket0 0x78004b030304c8⟩,
      ⟨extendPacket0 0x2000c0002000c, extendPacket0 0x11000a0005000a, extendPacket0 0x660078060604c8⟩,
      ⟨extendPacket0 0xe000b0005000f, extendPacket0 0x1b000d00060007, extendPacket0 0x1e003305050000⟩], [
      ⟨0, 1, extendPacket0 0x445a10890e070088⟩,
      ⟨0, 2, extendPacket0 0x71005c002b60518⟩,
      ⟨0, 3, extendPacket0 0x177043d0125054a⟩,
      ⟨0, 4, extendPacket0 0x258000000000000⟩,
      ⟨1, 2, extendPacket0 0x4602140a09170088⟩,
      ⟨1, 3, extendPacket0 0x43d00000088⟩,
      ⟨1, 4, extendPacket0 0x23e000000000000⟩,
      ⟨2, 3, extendPacket0 0x17700000141⟩,
      ⟨3, 4, extendPacket0 0x34000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x11002a00720003, extendPacket0 0x400040009000d, extendPacket0 0x550010c248300303⟩,
      ⟨extendPacket0 0x7e002d0075002d, extendPacket0 0x30003000a0003, extendPacket0 0x4848108900784209⟩,
      ⟨extendPacket0 0x5300160070001e, extendPacket0 0x50006000c0006, extendPacket0 0x942140a2850410a⟩,
      ⟨extendPacket0 0x2d002100770003, extendPacket0 0x60009000f000d, extendPacket0 0x1089144160180000⟩,
      ⟨extendPacket0 0x6f002a00720003, extendPacket0 0x700040009000d, extendPacket0 0x483000000000000⟩], [
      ⟨0, 1, extendPacket0 0x48df040941c80319⟩,
      ⟨0, 2, extendPacket0 0x4d4d05c06c51425b⟩,
      ⟨0, 3, extendPacket0 0x100301250141⟩,
      ⟨1, 2, extendPacket0 0x140a008a24ba020a⟩,
      ⟨1, 3, extendPacket0 0x48300000000⟩,
      ⟨2, 3, extendPacket0 0x1c90000020a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x4e003b00370022, extendPacket0 0xb0005000b0004, extendPacket0 0x4092480348032442⟩,
      ⟨extendPacket0 0x21001d00320033, extendPacket0 0xc000b000d0005, extendPacket0 0x441140a160063003⟩,
      ⟨extendPacket0 0x5f001a00350021, extendPacket0 0xf000c000e0009, extendPacket0 0x48308a228051441⟩], [
      ⟨0, 1, extendPacket0 0x4051400141930000⟩,
      ⟨0, 2, extendPacket0 0x454b4dc76c37351f⟩,
      ⟨0, 3, extendPacket0 0x11140670125154b⟩,
      ⟨1, 2, extendPacket0 0x48304d124870000⟩,
      ⟨1, 3, extendPacket0 0x52006600000000⟩,
      ⟨2, 3, extendPacket0 0x52092300000141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1288 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1288 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1288 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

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

end Levine.ChartWalshPrice.SignedPivot3_1288

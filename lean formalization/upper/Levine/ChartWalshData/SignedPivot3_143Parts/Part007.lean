import Levine.ChartWalshData.SignedPivot3_143Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x29002900240041], 6, ![
    ⟨extendPacket3 0x12001200510012, extendPacket3 0x6662666242516662⟩,
    ⟨extendPacket3 0x6c006c00120024, extendPacket3 0x1088108866627808⟩,
    ⟨extendPacket3 0x71007100480008, extendPacket3 0x4221422168807f80⟩,
    ⟨extendPacket3 0x10001000100010, extendPacket3 0x4000400040004⟩,
    ⟨extendPacket3 0x68006800240020, extendPacket3 0x68f068f078080070⟩,
    ⟨extendPacket3 0x40004000400071, extendPacket3 0x1700170017004221⟩], [
    ⟨16, [
      ⟨extendPacket3 0x63006300240002, extendPacket3 0x5000500100009, extendPacket3 0x2442244278000066⟩,
      ⟨extendPacket3 0x200020011000a, extendPacket3 0x900090021000d, extendPacket3 0x6600660055000066⟩,
      ⟨extendPacket3 0xd000d00030006, extendPacket3 0xe000e0023001b, extendPacket3 0x420942093300001e⟩,
      ⟨extendPacket3 0x1f001f0008000e, extendPacket3 0xf000f0024001f, extendPacket3 0x4b004b1e00001e⟩], [
      ⟨0, 1, extendPacket3 0x43da43da00002a81⟩,
      ⟨0, 2, extendPacket3 0x6661666128022850⟩,
      ⟨0, 3, extendPacket3 0x2542254200000000⟩,
      ⟨0, 4, extendPacket3 0x3a803a84b000000⟩,
      ⟨0, 5, extendPacket3 0x468a0000⟩,
      ⟨1, 2, extendPacket3 0x2d002209⟩,
      ⟨1, 4, extendPacket3 0x19800000⟩,
      ⟨1, 5, extendPacket3 0x23890000⟩,
      ⟨2, 4, extendPacket3 0x362036228020033⟩,
      ⟨2, 5, extendPacket3 0x120b0000⟩,
      ⟨4, 5, extendPacket3 0x1a830000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x40004001a0008, extendPacket3 0x12001200260004, extendPacket3 0x2828282810c22a80⟩,
      ⟨extendPacket3 0x16001600010016, extendPacket3 0x13001300290013, extendPacket3 0xa0a0a0a14410a0a⟩,
      ⟨extendPacket3 0x1900190013001e, extendPacket3 0x140014002b0017, extendPacket3 0x221122110303208a⟩,
      ⟨extendPacket3 0xb000b00180008, extendPacket3 0x150015002c0004, extendPacket3 0x33003307800000⟩], [
      ⟨0, 1, extendPacket3 0x23ba23ba25cb2a81⟩,
      ⟨0, 2, extendPacket3 0x234323432b420283⟩,
      ⟨0, 4, extendPacket3 0xbb80bb819800000⟩,
      ⟨0, 5, extendPacket3 0x3400000⟩,
      ⟨1, 2, extendPacket3 0xd8a0888⟩,
      ⟨1, 3, extendPacket3 0x430000⟩,
      ⟨1, 4, extendPacket3 0x19802802⟩,
      ⟨1, 5, extendPacket3 0x3400000⟩,
      ⟨2, 3, extendPacket3 0x8880000⟩,
      ⟨2, 4, extendPacket3 0x362036200000283⟩,
      ⟨2, 5, extendPacket3 0x11080000⟩,
      ⟨3, 4, extendPacket3 0x19800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x14001400120004, extendPacket3 0x1a001a00020012, extendPacket3 0x78007822220078⟩,
      ⟨extendPacket3 0x600060019000c, extendPacket3 0x1b001b00050016, extendPacket3 0xa0a0a0a22110078⟩,
      ⟨extendPacket3 0x90009000b0004, extendPacket3 0x1c001c00070012, extendPacket3 0xa410a4100330000⟩,
      ⟨extendPacket3 0x1b001b00120004, extendPacket3 0x1d001d00020012, extendPacket3 0x33003300000000⟩], [
      ⟨0, 1, extendPacket3 0x3fa03fa43bb2a81⟩,
      ⟨0, 2, extendPacket3 0x303030363022850⟩,
      ⟨0, 4, extendPacket3 0xbb80bb800000000⟩,
      ⟨1, 2, extendPacket3 0x60232209⟩,
      ⟨1, 4, extendPacket3 0x810081000000000⟩,
      ⟨2, 4, extendPacket3 0xb720b7200000033⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x12001200020014, extendPacket3 0x10001000a001a, extendPacket3 0x4242424222220078⟩,
      ⟨extendPacket3 0x1d001d0009001c, extendPacket3 0x60006000d001e, extendPacket3 0x4209420922110078⟩,
      ⟨extendPacket3 0xf000f001b0014, extendPacket3 0x70007000f001a, extendPacket3 0x4b004b00330000⟩], [
      ⟨0, 1, extendPacket3 0x43da43da43bb2a81⟩,
      ⟨0, 2, extendPacket3 0x4323432363022850⟩,
      ⟨0, 4, extendPacket3 0x3a803a800000000⟩,
      ⟨1, 2, extendPacket3 0x60232209⟩,
      ⟨2, 4, extendPacket3 0x362036200000033⟩]⟩]⟩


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
theorem packet3_ok : packet3.valid 3 143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 143 ledger0.rates packet3 = true)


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
def block3 : Section.Block 3 143 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143

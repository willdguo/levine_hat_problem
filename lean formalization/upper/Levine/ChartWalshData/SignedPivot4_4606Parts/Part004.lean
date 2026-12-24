import Levine.ChartWalshData.SignedPivot4_4606Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 4606 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4606 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4606 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4606 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xf100c3, 0x320034], 6, ![
    ⟨extendPacket0 0x400b1, extendPacket0 0x78781041⟩,
    ⟨extendPacket0 0xc800c8, extendPacket0 0x31803180⟩,
    ⟨extendPacket0 0xb10030, extendPacket0 0x10410154⟩,
    ⟨extendPacket0 0x300024, extendPacket0 0x1547938⟩,
    ⟨extendPacket0 0x520072, extendPacket0 0x6c326d72⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x4e004e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x810081, extendPacket0 0xc0005, extendPacket0 0x11111111⟩,
      ⟨extendPacket0 0x560056, extendPacket0 0x110018, extendPacket0 0x140a140a⟩,
      ⟨extendPacket0 0x8002c, extendPacket0 0x22002a, extendPacket0 0x7800618⟩,
      ⟨extendPacket0 0xc0003, extendPacket0 0x230031, extendPacket0 0x2a80303⟩,
      ⟨extendPacket0 0x230081, extendPacket0 0x340005, extendPacket0 0x330000⟩], [
      ⟨0, 1, extendPacket0 0x20be0000⟩,
      ⟨0, 2, extendPacket0 0x30640059⟩,
      ⟨0, 3, extendPacket0 0x5310d0⟩,
      ⟨0, 4, extendPacket0 0x2cfb065b⟩,
      ⟨0, 5, extendPacket0 0x1ace168b⟩,
      ⟨1, 2, extendPacket0 0x210e1119⟩,
      ⟨1, 3, extendPacket0 0x1113001e⟩,
      ⟨1, 4, extendPacket0 0x36011119⟩,
      ⟨1, 5, extendPacket0 0x110d1705⟩,
      ⟨2, 3, extendPacket0 0x530000⟩,
      ⟨2, 4, extendPacket0 0x530059⟩,
      ⟨2, 5, extendPacket0 0x4d0000⟩,
      ⟨3, 4, extendPacket0 0x65b⟩,
      ⟨3, 5, extendPacket0 0x61c⟩,
      ⟨4, 5, extendPacket0 0xc160602⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x40024, extendPacket0 0x10008, extendPacket0 0x48487800⟩,
      ⟨extendPacket0 0x1b0014, extendPacket0 0x1e000c, extendPacket0 0x48034848⟩,
      ⟨extendPacket0 0x1f001f, extendPacket0 0x1f001f, extendPacket0 0x4b3048⟩], [
      ⟨0, 1, extendPacket0 0x695d2104⟩,
      ⟨0, 2, extendPacket0 0x484d1140⟩,
      ⟨0, 3, extendPacket0 0x49c910ce⟩,
      ⟨0, 4, extendPacket0 0x784e0000⟩,
      ⟨1, 2, extendPacket0 0x2143⟩,
      ⟨1, 3, extendPacket0 0x1119⟩,
      ⟨1, 4, extendPacket0 0x301d301d⟩,
      ⟨2, 3, extendPacket0 0x4990⟩,
      ⟨2, 4, extendPacket0 0x59⟩,
      ⟨3, 4, extendPacket0 0x59⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b0008, extendPacket0 0x160022, extendPacket0 0x4834b00⟩,
      ⟨extendPacket0 0x2f0027, extendPacket0 0x170039, extendPacket0 0x4834803⟩,
      ⟨extendPacket0 0x2b0017, extendPacket0 0x16003d, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x10c40000⟩,
      ⟨0, 2, extendPacket0 0x300301c9⟩,
      ⟨0, 3, extendPacket0 0x4800⟩,
      ⟨0, 4, extendPacket0 0x60216cc⟩,
      ⟨0, 5, extendPacket0 0x602⟩,
      ⟨1, 2, extendPacket0 0x304e0000⟩,
      ⟨1, 3, extendPacket0 0x4800⟩,
      ⟨1, 4, extendPacket0 0x1705⟩,
      ⟨1, 5, extendPacket0 0x602⟩,
      ⟨2, 3, extendPacket0 0x190⟩,
      ⟨2, 4, extendPacket0 0x65b⟩,
      ⟨2, 5, extendPacket0 0x602⟩,
      ⟨3, 4, extendPacket0 0x4214⟩,
      ⟨3, 5, extendPacket0 0xa14⟩,
      ⟨4, 5, extendPacket0 0xa14⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13000b, extendPacket0 0x3c0013, extendPacket0 0x3030483⟩,
      ⟨extendPacket0 0x17002f, extendPacket0 0x3d001b, extendPacket0 0x3030483⟩], [
      ⟨0, 1, extendPacket0 0x11401140⟩,
      ⟨0, 2, extendPacket0 0x30030190⟩,
      ⟨0, 3, extendPacket0 0x1097⟩,
      ⟨0, 4, extendPacket0 0x6020000⟩,
      ⟨0, 5, extendPacket0 0x6020000⟩,
      ⟨1, 2, extendPacket0 0x304e0059⟩,
      ⟨1, 3, extendPacket0 0x1097⟩,
      ⟨3, 4, extendPacket0 0x602⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606

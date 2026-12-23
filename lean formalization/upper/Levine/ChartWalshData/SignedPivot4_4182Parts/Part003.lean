import Levine.ChartWalshData.SignedPivot4_4182Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4182 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4182 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb70042, 0xc900f5], 6, ![
    ⟨extendPacket0 0xc200b1, extendPacket0 0x78624841⟩,
    ⟨extendPacket0 0xb100a8, extendPacket0 0x48416280⟩,
    ⟨extendPacket0 0xe00090, extendPacket0 0x1f441c54⟩,
    ⟨extendPacket0 0xf40084, extendPacket0 0x67286438⟩,
    ⟨extendPacket0 0xd000c2, extendPacket0 0x1e107862⟩,
    ⟨extendPacket0 0xa800a0, extendPacket0 0x62801d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x730021, extendPacket0 0x30005, extendPacket0 0x30035005⟩,
      ⟨extendPacket0 0x22000d, extendPacket0 0x5000f, extendPacket0 0x242410a4⟩,
      ⟨extendPacket0 0x14006a, extendPacket0 0xc0012, extendPacket0 0x502808a2⟩,
      ⟨extendPacket0 0x610067, extendPacket0 0x12001d, extendPacket0 0x44114803⟩,
      ⟨extendPacket0 0x60021, extendPacket0 0x1d0005, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x701729ca⟩,
      ⟨0, 2, extendPacket0 0x7d3a0940⟩,
      ⟨0, 3, extendPacket0 0x51bb29a7⟩,
      ⟨0, 4, extendPacket0 0x48db0047⟩,
      ⟨1, 2, extendPacket0 0x68031d7⟩,
      ⟨1, 3, extendPacket0 0x4097⟩,
      ⟨1, 4, extendPacket0 0x2db408b⟩,
      ⟨2, 3, extendPacket0 0x2b631a6⟩,
      ⟨2, 4, extendPacket0 0xe97005b⟩,
      ⟨3, 4, extendPacket0 0x29c0036⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x670019, extendPacket0 0xf0003, extendPacket0 0x48482a80⟩,
      ⟨extendPacket0 0x12002c, extendPacket0 0x11000a, extendPacket0 0x424202a8⟩,
      ⟨extendPacket0 0x6a0014, extendPacket0 0x21000c, extendPacket0 0x8a22828⟩,
      ⟨extendPacket0 0xd0019, extendPacket0 0x2e0003, extendPacket0 0x2a80000⟩], [
      ⟨0, 1, extendPacket0 0x58a06b86⟩,
      ⟨0, 2, extendPacket0 0x23304990⟩,
      ⟨0, 3, extendPacket0 0x49fd4990⟩,
      ⟨0, 4, extendPacket0 0x4a470000⟩,
      ⟨0, 5, extendPacket0 0xa8b0000⟩,
      ⟨1, 2, extendPacket0 0x50da6001⟩,
      ⟨1, 3, extendPacket0 0x62ab⟩,
      ⟨1, 5, extendPacket0 0x29c0000⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0xa8b0000⟩,
      ⟨2, 5, extendPacket0 0x208a0000⟩,
      ⟨3, 5, extendPacket0 0x29c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4182 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4182 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182

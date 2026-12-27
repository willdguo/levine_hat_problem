import Levine.ChartWalshData.SignedPivot6_61PrefixBatched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 6 61 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 61 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 10 0 [0x171], 9, ![
    ⟨extendPacket0 0x52, extendPacket0 0x6642⟩,
    ⟨extendPacket0 0x264, extendPacket0 0x48⟩,
    ⟨extendPacket0 0x288, extendPacket0 0x480⟩,
    ⟨extendPacket0 0x131, extendPacket0 0x5001⟩,
    ⟨extendPacket0 0x190, extendPacket0 0x644⟩,
    ⟨extendPacket0 0x1a0, extendPacket0 0x650⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x300⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x660⟩,
    ⟨extendPacket0 0x200, extendPacket0 0x7800⟩], [
    ⟨16, [
      ⟨extendPacket0 0x52, extendPacket0 0x1, extendPacket0 0x2442⟩,
      ⟨extendPacket0 0xec, extendPacket0 0x6, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x27b, extendPacket0 0x1d, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x36, extendPacket0 0x103, extendPacket0 0x140a⟩], [
      ⟨0, 1, extendPacket0 0x4ccb⟩,
      ⟨0, 2, extendPacket0 0x64c9⟩,
      ⟨0, 3, extendPacket0 0x7800⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨0, 8, extendPacket0 0x54ca⟩,
      ⟨1, 2, extendPacket0 0x4c8⟩,
      ⟨1, 3, extendPacket0 0x5002⟩,
      ⟨1, 8, extendPacket0 0x7e⟩,
      ⟨2, 3, extendPacket0 0x54b4⟩,
      ⟨2, 4, extendPacket0 0x4c8⟩,
      ⟨3, 4, extendPacket0 0x5002⟩,
      ⟨3, 8, extendPacket0 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x297, extendPacket0 0x1b, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0x200, extendPacket0 0x100, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x64, extendPacket0 0x102, extendPacket0 0x4848⟩], [
      ⟨0, 1, extendPacket0 0x6349⟩,
      ⟨0, 3, extendPacket0 0x7800⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨0, 8, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x7e⟩,
      ⟨1, 4, extendPacket0 0x348⟩,
      ⟨1, 8, extendPacket0 0x187f⟩,
      ⟨3, 4, extendPacket0 0x5002⟩,
      ⟨3, 8, extendPacket0 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f, extendPacket0 0x1f, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x88, extendPacket0 0x104, extendPacket0 0x3480⟩], [
      ⟨0, 1, extendPacket0 0x6001⟩,
      ⟨0, 2, extendPacket0 0x4c8⟩,
      ⟨0, 3, extendPacket0 0x7800⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨0, 8, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x4b6⟩,
      ⟨1, 3, extendPacket0 0x5002⟩,
      ⟨2, 3, extendPacket0 0x4b6⟩,
      ⟨2, 4, extendPacket0 0x4c8⟩,
      ⟨2, 8, extendPacket0 0x4b6⟩,
      ⟨3, 4, extendPacket0 0x5002⟩,
      ⟨3, 8, extendPacket0 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f, extendPacket0 0x2f, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x97, extendPacket0 0x11b, extendPacket0 0x4b⟩], [
      ⟨0, 2, extendPacket0 0x4803⟩,
      ⟨0, 3, extendPacket0 0x7800⟩,
      ⟨0, 4, extendPacket0 0x4803⟩,
      ⟨0, 5, extendPacket0 0x4803⟩,
      ⟨0, 8, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x7e⟩,
      ⟨1, 4, extendPacket0 0x348⟩,
      ⟨1, 5, extendPacket0 0x348⟩,
      ⟨1, 8, extendPacket0 0x7e⟩,
      ⟨2, 3, extendPacket0 0x4803⟩,
      ⟨3, 4, extendPacket0 0x4803⟩,
      ⟨3, 5, extendPacket0 0x4803⟩,
      ⟨3, 8, extendPacket0 0x6001⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 6 61 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 61 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 6 61 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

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

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 10 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 10 0 [0x173], 9, ![
    ⟨extendPacket1 0x131, extendPacket1 0x5001⟩,
    ⟨extendPacket1 0x264, extendPacket1 0x48⟩,
    ⟨extendPacket1 0x288, extendPacket1 0x480⟩,
    ⟨extendPacket1 0x1d2, extendPacket1 0x6002⟩,
    ⟨extendPacket1 0x190, extendPacket1 0x644⟩,
    ⟨extendPacket1 0x1a0, extendPacket1 0x650⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x300⟩,
    ⟨extendPacket1 0x1c0, extendPacket1 0x660⟩,
    ⟨extendPacket1 0x200, extendPacket1 0x7800⟩], [
    ⟨16, [
      ⟨extendPacket1 0xe3, extendPacket1 0x9, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x287, extendPacket1 0xb, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x200, extendPacket1 0x100, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x64, extendPacket1 0x102, extendPacket1 0x4848⟩], [
      ⟨0, 1, extendPacket1 0x187d⟩,
      ⟨0, 3, extendPacket1 0x7800⟩,
      ⟨0, 8, extendPacket1 0x5002⟩,
      ⟨1, 3, extendPacket1 0x487f⟩,
      ⟨1, 8, extendPacket1 0x187d⟩,
      ⟨3, 8, extendPacket1 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x26b, extendPacket1 0xd, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x88, extendPacket1 0x104, extendPacket1 0x3480⟩], [
      ⟨0, 2, extendPacket1 0x4b4⟩,
      ⟨0, 3, extendPacket1 0x7800⟩,
      ⟨0, 8, extendPacket1 0x5002⟩,
      ⟨2, 3, extendPacket1 0x4b4⟩,
      ⟨2, 8, extendPacket1 0x4b4⟩,
      ⟨3, 8, extendPacket1 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0xf, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x87, extendPacket1 0x10b, extendPacket1 0x4b⟩], [
      ⟨0, 2, extendPacket1 0x4803⟩,
      ⟨0, 3, extendPacket1 0x7800⟩,
      ⟨0, 8, extendPacket1 0x6001⟩,
      ⟨1, 2, extendPacket1 0x7c⟩,
      ⟨1, 8, extendPacket1 0x7c⟩,
      ⟨2, 3, extendPacket1 0x4803⟩,
      ⟨3, 8, extendPacket1 0x5002⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

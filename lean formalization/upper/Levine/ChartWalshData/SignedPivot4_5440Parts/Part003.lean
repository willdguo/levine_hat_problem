import Levine.ChartWalshData.SignedPivot4_5440Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5440 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5440


namespace Levine.ChartWalshPrice.SignedPivot4_5440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5440 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xb5], 7, ![
    ⟨extendPacket0 0xe2, extendPacket0 0x962⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x5580⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x4504⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x150⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x2a00⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x3d68⟩], [
    ⟨16, [
      ⟨extendPacket0 0xfb, extendPacket0 0x27, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x29, extendPacket0 0x6666⟩,
      ⟨extendPacket0 0xf1, extendPacket0 0x2a, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x2b, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x56, extendPacket0 0x41, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xfc, extendPacket0 0x44, extendPacket0 0x4848⟩], [
      ⟨0, 1, extendPacket0 0x4e59⟩,
      ⟨0, 2, extendPacket0 0xf43⟩,
      ⟨0, 3, extendPacket0 0xbe4⟩,
      ⟨0, 5, extendPacket0 0x2802⟩,
      ⟨0, 6, extendPacket0 0xa0a⟩,
      ⟨1, 2, extendPacket0 0x411a⟩,
      ⟨1, 3, extendPacket0 0x551e⟩,
      ⟨1, 5, extendPacket0 0x76d2⟩,
      ⟨1, 6, extendPacket0 0x54f0⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨2, 6, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe2, extendPacket0 0x1, extendPacket0 0x942⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0xf, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x24, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x26, extendPacket0 0x20c1⟩], [
      ⟨0, 1, extendPacket0 0x4453⟩,
      ⟨0, 2, extendPacket0 0xa0a⟩,
      ⟨0, 3, extendPacket0 0xf43⟩,
      ⟨0, 5, extendPacket0 0x1c4⟩,
      ⟨1, 2, extendPacket0 0x1c4⟩,
      ⟨1, 3, extendPacket0 0x4141⟩,
      ⟨1, 5, extendPacket0 0x6887⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x92, extendPacket0 0x31, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x48, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0xf6, extendPacket0 0x49, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0xf4, extendPacket0 0x60, extendPacket0 0x348⟩], [
      ⟨0, 1, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0xf43⟩,
      ⟨0, 4, extendPacket0 0x2a⟩,
      ⟨0, 5, extendPacket0 0x23e6⟩,
      ⟨0, 6, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x2802⟩,
      ⟨3, 6, extendPacket0 0x2a⟩,
      ⟨4, 5, extendPacket0 0x2208⟩,
      ⟨5, 6, extendPacket0 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x2, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0xf3, extendPacket0 0x3, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0xa, extendPacket0 0xd, extendPacket0 0x1860⟩], [
      ⟨0, 1, extendPacket0 0x1b6d⟩,
      ⟨0, 2, extendPacket0 0xf69⟩,
      ⟨0, 3, extendPacket0 0xa20⟩,
      ⟨1, 2, extendPacket0 0x1116⟩,
      ⟨1, 3, extendPacket0 0x10d2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x4, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x12, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x81, extendPacket0 0x1a, extendPacket0 0x1111⟩], [
      ⟨0, 2, extendPacket0 0x549⟩,
      ⟨0, 3, extendPacket0 0x549⟩,
      ⟨1, 2, extendPacket0 0x551e⟩,
      ⟨1, 3, extendPacket0 0x1089⟩,
      ⟨1, 4, extendPacket0 0x500c⟩,
      ⟨2, 4, extendPacket0 0x549⟩,
      ⟨3, 4, extendPacket0 0x5b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5, extendPacket0 0x4a, extendPacket0 0xc0c⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x61, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0xfe, extendPacket0 0x6d, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0xa20⟩,
      ⟨0, 2, extendPacket0 0xa0a⟩,
      ⟨0, 3, extendPacket0 0x4a7⟩,
      ⟨0, 5, extendPacket0 0x29ec⟩,
      ⟨0, 6, extendPacket0 0x2208⟩,
      ⟨1, 2, extendPacket0 0x512⟩,
      ⟨1, 3, extendPacket0 0x1116⟩,
      ⟨1, 5, extendPacket0 0x4d6⟩,
      ⟨1, 6, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x1116⟩,
      ⟨2, 5, extendPacket0 0xa0a⟩,
      ⟨3, 5, extendPacket0 0xb95⟩,
      ⟨3, 6, extendPacket0 0x2a⟩,
      ⟨5, 6, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf9, extendPacket0 0xe, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0x90, extendPacket0 0x18, extendPacket0 0x4444⟩], [
      ⟨0, 1, extendPacket0 0x1c4⟩,
      ⟨0, 2, extendPacket0 0x549⟩,
      ⟨0, 3, extendPacket0 0x549⟩,
      ⟨0, 4, extendPacket0 0x1c4⟩,
      ⟨1, 2, extendPacket0 0x4408⟩,
      ⟨1, 3, extendPacket0 0x1116⟩,
      ⟨1, 4, extendPacket0 0x4408⟩,
      ⟨2, 3, extendPacket0 0x1116⟩,
      ⟨3, 4, extendPacket0 0x1c4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0x45, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x47, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0xf32⟩,
      ⟨0, 2, extendPacket0 0x549⟩,
      ⟨1, 2, extendPacket0 0x1c4⟩,
      ⟨1, 5, extendPacket0 0x2802⟩,
      ⟨1, 6, extendPacket0 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5440


namespace Levine.ChartWalshPrice.SignedPivot4_5440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5440 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5440 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5440


namespace Levine.ChartWalshPrice.SignedPivot4_5440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5440 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5440

import Levine.ChartWalshData.SignedPivot5_2191Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2191 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2191 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2191 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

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

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0x1b601b4], 8, ![
    ⟨extendPacket1 0x1f101f1, extendPacket1 0x64016401⟩,
    ⟨extendPacket1 0x1920112, extendPacket1 0x56424e42⟩,
    ⟨extendPacket1 0x1c801c8, extendPacket1 0x4e804e80⟩,
    ⟨extendPacket1 0x900090, extendPacket1 0x18041804⟩,
    ⟨extendPacket1 0x1a401a4, extendPacket1 0x48084808⟩,
    ⟨extendPacket1 0x1800180, extendPacket1 0x30203020⟩,
    ⟨extendPacket1 0xa000a0, extendPacket1 0x18501850⟩,
    ⟨extendPacket1 0x1c001c0, extendPacket1 0x31003100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x5a0039, extendPacket1 0x60005, extendPacket1 0x10c22a80⟩,
      ⟨extendPacket1 0x48004a, extendPacket1 0x24000e, extendPacket1 0x528008c4⟩,
      ⟨extendPacket1 0x2b0055, extendPacket1 0x270011, extendPacket1 0x40a12409⟩,
      ⟨extendPacket1 0x82008f, extendPacket1 0x2a0017, extendPacket1 0x66004b⟩,
      ⟨extendPacket1 0x1290026, extendPacket1 0x2d001a, extendPacket1 0x2850606⟩], [
      ⟨0, 1, extendPacket1 0x51bd657b⟩,
      ⟨0, 2, extendPacket1 0xa1e23a3⟩,
      ⟨0, 3, extendPacket1 0xc1f4408⟩,
      ⟨0, 4, extendPacket1 0x6934⟩,
      ⟨0, 5, extendPacket1 0x11360000⟩,
      ⟨1, 2, extendPacket1 0x520282⟩,
      ⟨1, 3, extendPacket1 0x15e71b7a⟩,
      ⟨1, 4, extendPacket1 0x40d9⟩,
      ⟨1, 5, extendPacket1 0x523015⟩,
      ⟨2, 3, extendPacket1 0x13b4089e⟩,
      ⟨2, 4, extendPacket1 0xa1c⟩,
      ⟨2, 5, extendPacket1 0x19aa0000⟩,
      ⟨3, 4, extendPacket1 0x4815⟩,
      ⟨3, 5, extendPacket1 0x19aa0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1c8001f, extendPacket1 0x4001f, extendPacket1 0x4c801089⟩,
      ⟨extendPacket1 0x39001d, extendPacket1 0x50035, extendPacket1 0x2a801089⟩,
      ⟨extendPacket1 0x12001f, extendPacket1 0x22001f, extendPacket1 0x66000000⟩], [
      ⟨0, 1, extendPacket1 0x709c4815⟩,
      ⟨0, 2, extendPacket1 0x6bb40000⟩,
      ⟨0, 3, extendPacket1 0x6529⟩,
      ⟨0, 4, extendPacket1 0x4c96⟩,
      ⟨0, 5, extendPacket1 0x709c0483⟩,
      ⟨1, 2, extendPacket1 0x60108cc⟩,
      ⟨1, 3, extendPacket1 0x601⟩,
      ⟨1, 4, extendPacket1 0x4408⟩,
      ⟨1, 5, extendPacket1 0x6010601⟩,
      ⟨1, 6, extendPacket1 0x1b28⟩,
      ⟨2, 3, extendPacket1 0x282⟩,
      ⟨2, 5, extendPacket1 0x282⟩,
      ⟨2, 6, extendPacket1 0xa4e⟩,
      ⟨3, 4, extendPacket1 0x408b⟩,
      ⟨3, 5, extendPacket1 0x388b⟩,
      ⟨4, 5, extendPacket1 0x89e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2191 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2191 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2191 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

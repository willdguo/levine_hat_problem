import Levine.ChartWalshData.SignedPivot4_4675Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4675 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4675 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4675 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4675 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x64006400440044, 0x3a003a00bb003a], 6, ![
    ⟨extendPacket0 0x19001900390031, extendPacket0 0x2ac12ac12b815401⟩,
    ⟨extendPacket0 0xe200e2009a0092, extendPacket0 0x514251423b924412⟩,
    ⟨extendPacket0 0x68006800180018, extendPacket0 0x6ac46ac47f947f94⟩,
    ⟨extendPacket0 0xdc00dc00280028, extendPacket0 0x318831887ec07ec0⟩,
    ⟨extendPacket0 0x70007000d400dc, extendPacket0 0x155015504e083188⟩,
    ⟨extendPacket0 0x80008000a000a8, extendPacket0 0x2260226023205ca0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc500c500210018, extendPacket0 0x9000900050004, extendPacket0 0xa410a4114140780⟩,
      ⟨extendPacket0 0x56005600280029, extendPacket0 0xe000e00080005, extendPacket0 0xa0a0a0a1e000285⟩,
      ⟨extendPacket0 0x18001800090001, extendPacket0 0x140014000d000d, extendPacket0 0x2d002d0000550505⟩,
      ⟨extendPacket0 0xc400c400c50018, extendPacket0 0x1c001c00190004, extendPacket0 0xc0c0c0c0a410000⟩,
      ⟨extendPacket0 0xa000a00210018, extendPacket0 0x26002600050004, extendPacket0 0x66006600000000⟩,
      ⟨extendPacket0 0x13001300210018, extendPacket0 0x27002700050004, extendPacket0 0x2121212100000000⟩], [
      ⟨0, 1, extendPacket0 0x6859685910500000⟩,
      ⟨0, 2, extendPacket0 0x4a514a5100d10348⟩,
      ⟨0, 3, extendPacket0 0x805080505ac048b⟩,
      ⟨0, 4, extendPacket0 0x214021400ae70000⟩,
      ⟨0, 5, extendPacket0 0x202d202d00000000⟩,
      ⟨1, 2, extendPacket0 0x8d008d10810000⟩,
      ⟨1, 3, extendPacket0 0xfa00fa11b00000⟩,
      ⟨1, 4, extendPacket0 0x16d016d00000000⟩,
      ⟨1, 5, extendPacket0 0x434e434e00000000⟩,
      ⟨2, 3, extendPacket0 0x770077044c010c⟩,
      ⟨2, 4, extendPacket0 0x8d008d00000000⟩,
      ⟨2, 5, extendPacket0 0x4006400600000000⟩,
      ⟨3, 4, extendPacket0 0x4ea04ea00c70000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190019001800c4, extendPacket0 0x1000100040014, extendPacket0 0xa410a4155000c0c⟩,
      ⟨extendPacket0 0x27002700110056, extendPacket0 0xb000b00090016, extendPacket0 0xa0a0a0a55000a0a⟩,
      ⟨extendPacket0 0x1000100180022, extendPacket0 0x15001500040026, extendPacket0 0x55005500000606⟩,
      ⟨extendPacket0 0x260026001800c4, extendPacket0 0x1e001e00040014, extendPacket0 0x1e001e00000000⟩], [
      ⟨0, 1, extendPacket0 0xb3a0b3a10500000⟩,
      ⟨0, 2, extendPacket0 0x8d008d41ba0000⟩,
      ⟨0, 3, extendPacket0 0xada0ada05ac0000⟩,
      ⟨0, 4, extendPacket0 0x197019700000000⟩,
      ⟨1, 2, extendPacket0 0x77007710810864⟩,
      ⟨1, 3, extendPacket0 0x10810000⟩,
      ⟨1, 4, extendPacket0 0x7700770000048b⟩,
      ⟨1, 5, extendPacket0 0x48b⟩,
      ⟨2, 3, extendPacket0 0x8d008d44000000⟩,
      ⟨2, 4, extendPacket0 0x244⟩,
      ⟨2, 5, extendPacket0 0x244⟩,
      ⟨3, 4, extendPacket0 0xfa00fa00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675

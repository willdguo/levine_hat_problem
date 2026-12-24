import Levine.ChartWalshData.SignedPivot5_1248Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1248 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1248


namespace Levine.ChartWalshPrice.SignedPivot5_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1248 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x152015201520042, 0xe400e400e401f4, 0x28002800c801d8], 6, ![
    ⟨extendPacket0 0xd100d100d10091, extendPacket0 0x5011501150115041⟩,
    ⟨extendPacket0 0x17a017a017a0110, extendPacket0 0x4882488248825104⟩,
    ⟨extendPacket0 0x1ec01ec01e40024, extendPacket0 0x538853882c087848⟩,
    ⟨extendPacket0 0x11001100110017a, extendPacket0 0x5104510451044882⟩,
    ⟨extendPacket0 0xa800a800a800a8, extendPacket0 0x7aa07aa07aa07aa0⟩,
    ⟨extendPacket0 0x1c001c001c00180, extendPacket0 0x5440544054405410⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1570157004f0024, extendPacket0 0xf000f00070004, extendPacket0 0xa0a0a0a34807800⟩,
      ⟨extendPacket0 0x1d201d2006a006a, extendPacket0 0x120012000a000a, extendPacket0 0x2222222201861806⟩,
      ⟨extendPacket0 0x3e003e0025004e, extendPacket0 0x160016000d000e, extendPacket0 0x208a208a05056006⟩,
      ⟨extendPacket0 0x13001300130024, extendPacket0 0x1b001b001b0004, extendPacket0 0x33003330030000⟩,
      ⟨extendPacket0 0x6b006b004f0024, extendPacket0 0x23002300070004, extendPacket0 0x891089100000000⟩], [
      ⟨0, 1, extendPacket0 0x40670000⟩,
      ⟨0, 2, extendPacket0 0x228022810650000⟩,
      ⟨0, 3, extendPacket0 0x11001151060000⟩,
      ⟨0, 4, extendPacket0 0xbb00bb10c70000⟩,
      ⟨0, 5, extendPacket0 0x11001100000000⟩,
      ⟨1, 2, extendPacket0 0xaa00aa00cc03015⟩,
      ⟨1, 3, extendPacket0 0x888088851a45828⟩,
      ⟨1, 4, extendPacket0 0x2820282184f0000⟩,
      ⟨1, 5, extendPacket0 0x888088800000000⟩,
      ⟨2, 3, extendPacket0 0x228022825642802⟩,
      ⟨2, 4, extendPacket0 0x2208220828020000⟩,
      ⟨3, 4, extendPacket0 0xaa00aa00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x470047015f015e, extendPacket0 0x70007000f000c, extendPacket0 0x3030303208a3048⟩,
      ⟨extendPacket0 0x6a006a00360039, extendPacket0 0xa000a00160011, extendPacket0 0x1860186140a20c1⟩,
      ⟨extendPacket0 0x2d002d006b001d, extendPacket0 0xd000d00230015, extendPacket0 0x28502854c801089⟩,
      ⟨extendPacket0 0x4700470024015e, extendPacket0 0x700070024000c, extendPacket0 0x78000000⟩], [
      ⟨0, 1, extendPacket0 0x406f406f50020000⟩,
      ⟨0, 2, extendPacket0 0x1a601a67c48284b⟩,
      ⟨0, 3, extendPacket0 0x406f406f000018fc⟩,
      ⟨0, 4, extendPacket0 0x500210d6⟩,
      ⟨0, 5, extendPacket0 0x50020000⟩,
      ⟨1, 2, extendPacket0 0x28202820cc00000⟩,
      ⟨1, 3, extendPacket0 0x406f406f00a20000⟩,
      ⟨1, 4, extendPacket0 0x604f0000⟩,
      ⟨1, 5, extendPacket0 0x448d0000⟩,
      ⟨2, 3, extendPacket0 0x324032420282028⟩,
      ⟨2, 4, extendPacket0 0x448208a⟩,
      ⟨2, 5, extendPacket0 0x34050000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1248


namespace Levine.ChartWalshPrice.SignedPivot5_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1248 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1248 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1248


namespace Levine.ChartWalshPrice.SignedPivot5_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1248 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1248

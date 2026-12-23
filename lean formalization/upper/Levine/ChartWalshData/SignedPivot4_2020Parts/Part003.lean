import Levine.ChartWalshData.SignedPivot4_2020Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2020 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2020 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xf100f100f10091, 0xa800a8006a00f6], 6, ![
    ⟨extendPacket0 0xa200a200f40022, extendPacket0 0x600660067f486642⟩,
    ⟨extendPacket0 0xf400f400a20008, extendPacket0 0x7f487f4860067f80⟩,
    ⟨extendPacket0 0x110011001100e5, extendPacket0 0x5541554155412a09⟩,
    ⟨extendPacket0 0x500050009000b4, extendPacket0 0x150015006507e0c⟩,
    ⟨extendPacket0 0xa000a000600060, extendPacket0 0x660066001600160⟩,
    ⟨extendPacket0 0xc800c800c80090, extendPacket0 0x7880788078800650⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa200a200110022, extendPacket0 0x1000100040001, extendPacket0 0x6006600614416600⟩,
      ⟨extendPacket0 0x41004100320008, extendPacket0 0xc000c000a0002, extendPacket0 0x4411441106063300⟩,
      ⟨extendPacket0 0xa000a000360051, extendPacket0 0x1000100013000c, extendPacket0 0x6600660120c5005⟩,
      ⟨extendPacket0 0x2000200270031, extendPacket0 0x1100110017001c, extendPacket0 0x22442244004b0505⟩,
      ⟨extendPacket0 0x13001300110022, extendPacket0 0x15001500040001, extendPacket0 0x303030300000000⟩,
      ⟨extendPacket0 0xf000f000110022, extendPacket0 0x18001800040001, extendPacket0 0x330033000000000⟩], [
      ⟨0, 1, extendPacket0 0x160016014962870⟩,
      ⟨0, 2, extendPacket0 0x408b408b367b4a94⟩,
      ⟨0, 3, extendPacket0 0x6001600106014410⟩,
      ⟨0, 4, extendPacket0 0x6000614900601⟩,
      ⟨1, 2, extendPacket0 0x530053020f31728⟩,
      ⟨1, 3, extendPacket0 0x25c325c300061129⟩,
      ⟨1, 4, extendPacket0 0x25c325c300060345⟩,
      ⟨2, 3, extendPacket0 0x79007903480000⟩,
      ⟨2, 4, extendPacket0 0x25102510419000d⟩,
      ⟨3, 4, extendPacket0 0x33103310348000d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1100110023002a, extendPacket0 0x40004000e0003, extendPacket0 0x1441144111111980⟩,
      ⟨extendPacket0 0x600060004004a, extendPacket0 0xb000b00190013, extendPacket0 0x140a140a181808a2⟩,
      ⟨extendPacket0 0x17001700150013, extendPacket0 0xf000f001d001d, extendPacket0 0x4b004b09091122⟩], [
      ⟨0, 1, extendPacket0 0x14a014a011a00a12⟩,
      ⟨0, 2, extendPacket0 0x20f320f31a190ef6⟩,
      ⟨0, 3, extendPacket0 0x1500072⟩,
      ⟨0, 4, extendPacket0 0x15c00000⟩,
      ⟨1, 2, extendPacket0 0x367b367b00791728⟩,
      ⟨1, 3, extendPacket0 0x12a112a100791129⟩,
      ⟨1, 4, extendPacket0 0x19a1⟩,
      ⟨2, 3, extendPacket0 0x429042902180000⟩,
      ⟨2, 4, extendPacket0 0x348034804190072⟩,
      ⟨3, 4, extendPacket0 0x348034801500072⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2020 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2020 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020

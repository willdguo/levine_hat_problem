import Levine.ChartWalshData.SignedPivot4_2374Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2374 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2374 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x32003200320062, 0xdc00dc00680038], 6, ![
    ⟨extendPacket0 0x71007100710019, extendPacket0 0x5605560556052ac1⟩,
    ⟨extendPacket0 0xf400f400f400f4, extendPacket0 0x5208520852085208⟩,
    ⟨extendPacket0 0xe200e200e20068, extendPacket0 0x4c024c024c027cc4⟩,
    ⟨extendPacket0 0x700070007000aa, extendPacket0 0x350035003503082⟩,
    ⟨extendPacket0 0x48004800480070, extendPacket0 0x7c807c807c800350⟩,
    ⟨extendPacket0 0xc000c000800080, extendPacket0 0x2a202a2029202920⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16001600160019, extendPacket0 0x6000600060001, extendPacket0 0x1e001e001e000a41⟩,
      ⟨extendPacket0 0x1000100010047, extendPacket0 0x900090009000b, extendPacket0 0x550055005500004b⟩,
      ⟨extendPacket0 0x17001700170036, extendPacket0 0xf000f000f000e, extendPacket0 0x4b004b004b000a0a⟩], [
      ⟨0, 1, extendPacket0 0x12b012b012900a69⟩,
      ⟨0, 2, extendPacket0 0x1ca81ca81ca808a2⟩,
      ⟨0, 3, extendPacket0 0xabb⟩,
      ⟨1, 2, extendPacket0 0x4631463146110219⟩,
      ⟨1, 3, extendPacket0 0x13a013a013a00000⟩,
      ⟨2, 3, extendPacket0 0xf080f080f0800d2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4800480048002f, extendPacket0 0x1000100010000f, extendPacket0 0x3480348034803480⟩,
      ⟨extendPacket0 0x2f002f002f0018, extendPacket0 0x17001700170014, extendPacket0 0x3480348034803480⟩], [
      ⟨0, 1, extendPacket0 0x5002500250023230⟩,
      ⟨0, 2, extendPacket0 0x56b856b856980648⟩,
      ⟨0, 3, extendPacket0 0x22ec⟩,
      ⟨0, 4, extendPacket0 0x20a020a020a022ec⟩,
      ⟨1, 2, extendPacket0 0x4631463146110451⟩,
      ⟨1, 3, extendPacket0 0x1290⟩,
      ⟨1, 4, extendPacket0 0x20a020a020a01242⟩,
      ⟨2, 3, extendPacket0 0x451⟩,
      ⟨2, 4, extendPacket0 0x20a020a020a00648⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2374 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2374 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374

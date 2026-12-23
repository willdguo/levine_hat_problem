import Levine.ChartWalshData.SignedPivot4_2238Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2238


namespace Levine.ChartWalshPrice.SignedPivot4_2238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2238 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2238


namespace Levine.ChartWalshPrice.SignedPivot4_2238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2238 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x5600f100740066, 0xa800a80059009a], 6, ![
    ⟨extendPacket0 0xd900a200820019, extendPacket0 0x2dc1600660422ac1⟩,
    ⟨extendPacket0 0x42005400d9004a, extendPacket0 0x674279482dc118c2⟩,
    ⟨extendPacket0 0x28001100e800e8, extendPacket0 0x7fc4554178c478c4⟩,
    ⟨extendPacket0 0x9c00f00038005c, extendPacket0 0x1c807507fd006c8⟩,
    ⟨extendPacket0 0xf000a000680060, extendPacket0 0x75006607ee00160⟩,
    ⟨extendPacket0 0xa000c8009c00f0, extendPacket0 0x660788001c80750⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2f00a2006a002a, extendPacket0 0xf000100050012, extendPacket0 0x4836006180608a2⟩,
      ⟨extendPacket0 0xf0001100330033, extendPacket0 0x10000400130013, extendPacket0 0x550414130030303⟩,
      ⟨extendPacket0 0x2900450002003c, extendPacket0 0x11000600150018, extendPacket0 0x8912409600602a8⟩,
      ⟨extendPacket0 0x100f0000b0025, extendPacket0 0x150008001b0019, extendPacket0 0x1144055048030909⟩,
      ⟨extendPacket0 0x60006006a002a, extendPacket0 0x1e000b00050012, extendPacket0 0x1806001e00000000⟩], [
      ⟨0, 1, extendPacket0 0xe7b607e204808f7⟩,
      ⟨0, 2, extendPacket0 0x1fed000060010000⟩,
      ⟨0, 3, extendPacket0 0x8f7007f408b02e9⟩,
      ⟨0, 4, extendPacket0 0x24bd000000c20000⟩,
      ⟨1, 2, extendPacket0 0x10046529491a0000⟩,
      ⟨1, 3, extendPacket0 0x4c5011918010a61⟩,
      ⟨1, 4, extendPacket0 0x20070000084a0130⟩,
      ⟨2, 3, extendPacket0 0x1004044803290000⟩,
      ⟨2, 4, extendPacket0 0x12040000⟩,
      ⟨3, 4, extendPacket0 0x130⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x28001700310019, extendPacket0 0x4000f00060001, extendPacket0 0x4b00480350050a41⟩,
      ⟨extendPacket0 0xf1000200380016, extendPacket0 0x500110008000a, extendPacket0 0x5005606078000a0a⟩,
      ⟨extendPacket0 0x6a00130009000f, extendPacket0 0x60015000e000b, extendPacket0 0x180630032805004b⟩,
      ⟨extendPacket0 0x7000400310019, extendPacket0 0xb001a00060001, extendPacket0 0x303186000000000⟩], [
      ⟨0, 1, extendPacket0 0x496358f320480807⟩,
      ⟨0, 2, extendPacket0 0x132d607860010000⟩,
      ⟨0, 3, extendPacket0 0x557408b40490219⟩,
      ⟨0, 4, extendPacket0 0x40f200000000⟩,
      ⟨1, 2, extendPacket0 0x12bf1801491a0000⟩,
      ⟨1, 3, extendPacket0 0x6f30000104b0a61⟩,
      ⟨1, 4, extendPacket0 0x8f100000000⟩,
      ⟨2, 3, extendPacket0 0x1089112d0000⟩,
      ⟨2, 4, extendPacket0 0x11900000000⟩,
      ⟨3, 4, extendPacket0 0x16000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2238


namespace Levine.ChartWalshPrice.SignedPivot4_2238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2238 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2238 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2238

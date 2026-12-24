import Levine.ChartWalshData.SignedPivot5_4279Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 4279 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4279 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x1a101a101d10172, 0x76007600760104, 0x180018006801b8], 6, ![
    ⟨extendPacket0 0x42004201aa0031, extendPacket0 0x6422642204a25401⟩,
    ⟨extendPacket0 0x180018000390042, extendPacket0 0x1c041c042b816422⟩,
    ⟨extendPacket0 0x39003900940068, extendPacket0 0x2b812b8170287c84⟩,
    ⟨extendPacket0 0xb800b800b800b8, extendPacket0 0x7690769076907690⟩,
    ⟨extendPacket0 0xe000e000e000e0, extendPacket0 0xb400b400b400b40⟩,
    ⟨extendPacket0 0x17c017c0180017c, extendPacket0 0x10a810a81c0410a8⟩], [
    ⟨16, [
      ⟨extendPacket0 0x101010100b80059, extendPacket0 0xe000e00080005, extendPacket0 0x4114411466002805⟩,
      ⟨extendPacket0 0xd900d9002c002a, extendPacket0 0x140014000c0006, extendPacket0 0x20c120c106181806⟩,
      ⟨extendPacket0 0x1a001a001500b8, extendPacket0 0x190019000e0008, extendPacket0 0x1122112224093480⟩,
      ⟨extendPacket0 0x610061006100cb, extendPacket0 0x1c001c001a000b, extendPacket0 0x5050505044110483⟩,
      ⟨extendPacket0 0xbe00be00b80059, extendPacket0 0x23002300080005, extendPacket0 0x208a208a00000000⟩,
      ⟨extendPacket0 0xc500c500b80059, extendPacket0 0x26002600080005, extendPacket0 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket0 0x78727872043c0417⟩,
      ⟨0, 2, extendPacket0 0x29a429a40000384f⟩,
      ⟨0, 3, extendPacket0 0x2a002a00001081⟩,
      ⟨0, 4, extendPacket0 0x442e442e043c0000⟩,
      ⟨0, 5, extendPacket0 0x242f242f00000000⟩,
      ⟨1, 2, extendPacket0 0x1859185962e9384f⟩,
      ⟨1, 3, extendPacket0 0x8dc08dc0416208a⟩,
      ⟨1, 4, extendPacket0 0xd120d1200930000⟩,
      ⟨1, 5, extendPacket0 0x416041600000000⟩,
      ⟨2, 3, extendPacket0 0x904090400930000⟩,
      ⟨2, 4, extendPacket0 0x2917291740320000⟩,
      ⟨2, 5, extendPacket0 0x99009900000000⟩,
      ⟨3, 4, extendPacket0 0x1d801d800930000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x42004200940073, extendPacket0 0x1000100040003, extendPacket0 0x4422442250283003⟩,
      ⟨extendPacket0 0xb800b800cc0068, extendPacket0 0x80008001c0004, extendPacket0 0x6600660001983480⟩,
      ⟨extendPacket0 0xc300c3002a001b, extendPacket0 0xd000d00210007, extendPacket0 0x33003310a40483⟩,
      ⟨extendPacket0 0x23002301010073, extendPacket0 0x1d001d002a0003, extendPacket0 0x2211221141140000⟩], [
      ⟨0, 1, extendPacket0 0x43c341c⟩,
      ⟨0, 2, extendPacket0 0x267e267e14201081⟩,
      ⟨0, 3, extendPacket0 0x442e442e04850000⟩,
      ⟨0, 4, extendPacket0 0x2405240500b90000⟩,
      ⟨0, 5, extendPacket0 0x43c0000⟩,
      ⟨1, 2, extendPacket0 0xd120d1241e0208a⟩,
      ⟨1, 3, extendPacket0 0x3100000⟩,
      ⟨1, 4, extendPacket0 0xd120d1203100000⟩,
      ⟨1, 5, extendPacket0 0x5c40000⟩,
      ⟨2, 3, extendPacket0 0x40180000⟩,
      ⟨2, 4, extendPacket0 0xa8d0a8d002a0000⟩,
      ⟨2, 5, extendPacket0 0x54120000⟩,
      ⟨3, 4, extendPacket0 0x99009903100000⟩,
      ⟨3, 5, extendPacket0 0x4160000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 4279 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 4279 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 4279 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4279

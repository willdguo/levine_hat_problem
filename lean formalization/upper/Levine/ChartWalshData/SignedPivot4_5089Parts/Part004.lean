import Levine.ChartWalshData.SignedPivot4_5089Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 5089 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5089 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5089 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5089 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb60096, 0x2a002a], 6, ![
    ⟨extendPacket0 0xd100d1, extendPacket0 0x4b014b01⟩,
    ⟨extendPacket0 0x2200a2, extendPacket0 0x67227322⟩,
    ⟨extendPacket0 0xe80068, extendPacket0 0x60847484⟩,
    ⟨extendPacket0 0x78003c, extendPacket0 0x749006a8⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0xa400a40⟩,
    ⟨extendPacket0 0xbc00f8, extendPacket0 0x12a86090⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1b00d1, extendPacket0 0x70001, extendPacket0 0x44224b00⟩,
      ⟨extendPacket0 0x91001b, extendPacket0 0x110007, extendPacket0 0x414140a1⟩,
      ⟨extendPacket0 0x8a003c, extendPacket0 0x160008, extendPacket0 0x6602a8⟩,
      ⟨extendPacket0 0x10085, extendPacket0 0x1d000d, extendPacket0 0x5050909⟩], [
      ⟨0, 1, extendPacket0 0x4276403d⟩,
      ⟨0, 2, extendPacket0 0x435f48ca⟩,
      ⟨0, 3, extendPacket0 0x1030b09⟩,
      ⟨0, 4, extendPacket0 0x425c0000⟩,
      ⟨1, 2, extendPacket0 0x24040129⟩,
      ⟨1, 3, extendPacket0 0x240410b0⟩,
      ⟨1, 4, extendPacket0 0x6730000⟩,
      ⟨2, 3, extendPacket0 0x2404109a⟩,
      ⟨2, 4, extendPacket0 0x24b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd10091, extendPacket0 0x10011, extendPacket0 0x4b004141⟩,
      ⟨extendPacket0 0x8b008a, extendPacket0 0xb0016, extendPacket0 0x40a101e0⟩,
      ⟨extendPacket0 0xbc000f, extendPacket0 0x20001b, extendPacket0 0x2a81089⟩,
      ⟨extendPacket0 0x850014, extendPacket0 0x25001c, extendPacket0 0x9095028⟩], [
      ⟨0, 1, extendPacket0 0x403d4375⟩,
      ⟨0, 2, extendPacket0 0x84113d2⟩,
      ⟨0, 3, extendPacket0 0x408b403d⟩,
      ⟨0, 4, extendPacket0 0x348⟩,
      ⟨0, 5, extendPacket0 0xb090000⟩,
      ⟨1, 2, extendPacket0 0x21895011⟩,
      ⟨1, 3, extendPacket0 0x20a0102c⟩,
      ⟨1, 4, extendPacket0 0x348⟩,
      ⟨1, 5, extendPacket0 0x20a00000⟩,
      ⟨2, 3, extendPacket0 0x208a109a⟩,
      ⟨2, 4, extendPacket0 0x24b⟩,
      ⟨2, 5, extendPacket0 0x208a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x90008b, extendPacket0 0xc0023, extendPacket0 0x14144830⟩,
      ⟨extendPacket0 0x1a0015, extendPacket0 0x1a0029, extendPacket0 0x11222828⟩,
      ⟨extendPacket0 0x15000e, extendPacket0 0x29002e, extendPacket0 0x5286018⟩,
      ⟨extendPacket0 0xe008b, extendPacket0 0x2e0023, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x6510786c⟩,
      ⟨0, 2, extendPacket0 0x6102109a⟩,
      ⟨0, 3, extendPacket0 0x487c⟩,
      ⟨0, 5, extendPacket0 0x2a009c⟩,
      ⟨1, 2, extendPacket0 0x619e6001⟩,
      ⟨1, 3, extendPacket0 0x30b8102c⟩,
      ⟨1, 4, extendPacket0 0x213f0000⟩,
      ⟨1, 5, extendPacket0 0x53b102c⟩,
      ⟨2, 3, extendPacket0 0x3480109a⟩,
      ⟨2, 4, extendPacket0 0x208a0000⟩,
      ⟨2, 5, extendPacket0 0x9c109a⟩,
      ⟨3, 4, extendPacket0 0x10840000⟩,
      ⟨3, 5, extendPacket0 0xb600b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf001a, extendPacket0 0x330032, extendPacket0 0x30481860⟩,
      ⟨extendPacket0 0x140001, extendPacket0 0x340035, extendPacket0 0x30485050⟩,
      ⟨extendPacket0 0xf0084, extendPacket0 0x330038, extendPacket0 0x4830⟩], [
      ⟨0, 1, extendPacket0 0x62601a0c⟩,
      ⟨0, 2, extendPacket0 0x42c042c0⟩,
      ⟨0, 3, extendPacket0 0x10844856⟩,
      ⟨0, 4, extendPacket0 0x3480348⟩,
      ⟨0, 5, extendPacket0 0x2a009c⟩,
      ⟨1, 2, extendPacket0 0x643910b0⟩,
      ⟨1, 3, extendPacket0 0x108410b0⟩,
      ⟨1, 4, extendPacket0 0x3480348⟩,
      ⟨1, 5, extendPacket0 0x9c102c⟩,
      ⟨2, 3, extendPacket0 0x140a10b0⟩,
      ⟨2, 4, extendPacket0 0x24b024b⟩,
      ⟨2, 5, extendPacket0 0x2a109a⟩,
      ⟨3, 5, extendPacket0 0xb6⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089

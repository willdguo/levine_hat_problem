import Levine.ChartWalshData.SignedPivot4_1330Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1330 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1330 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x340034003400b10014003500b50037, 0xfa00fa00fa00ce00fa00fb007b00f9], 6, ![
    ⟨extendPacket0 0x31003100310072005500d100f10052, extendPacket0 0x55015501550161322a29414141116162⟩,
    ⟨extendPacket0 0xb200b200b200a400d600b2007200d1, extendPacket0 0x7522752275226b380a0a752261324141⟩,
    ⟨extendPacket0 0xf000f000f000f1003400f000d000f0, extendPacket0 0x1444144414444111782c144414141444⟩,
    ⟨extendPacket0 0x640064006400d000c0006400640064, extendPacket0 0x7f287f287f28141414107f287f287f28⟩,
    ⟨extendPacket0 0x480048004800480048004800480048, extendPacket0 0x78807880788078807880788078807880⟩,
    ⟨extendPacket0 0xc000c000c000e000a000c000e000c0, extendPacket0 0x14101410141014401340141014401410⟩], [
    ⟨16, [
      ⟨extendPacket0 0x310031003100270061002100d00021, extendPacket0 0x10001000100070005000500040006, extendPacket0 0x55005500550003035005500514145005⟩,
      ⟨extendPacket0 0xc100c100c100d00016001100210011, extendPacket0 0x5000500050008000a002100050022, extendPacket0 0x4141414141411414140a111105051111⟩,
      ⟨extendPacket0 0x26002600260006002200e1001100e1, extendPacket0 0xe000e000e000b000e002500210026, extendPacket0 0x6060606060606060606411411114114⟩,
      ⟨extendPacket0 0x17001700170011001d002100d00021, extendPacket0 0xf000f000f00240011000500040006, extendPacket0 0x3030303030311114209000000000000⟩,
      ⟨extendPacket0 0x10001000100270061002100d00021, extendPacket0 0x250025002500070005000500040006, extendPacket0 0x11441144114400000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x10b010b010b0114024c000000000000⟩,
      ⟨0, 2, extendPacket0 0x449444944494001f0887010b14970000⟩,
      ⟨0, 3, extendPacket0 0x30303030303054f024c000000000000⟩,
      ⟨0, 4, extendPacket0 0x1a1f000000000000⟩,
      ⟨0, 5, extendPacket0 0x1140000408b010b40cc⟩,
      ⟨1, 2, extendPacket0 0x514051405140217129714800121010b⟩,
      ⟨1, 3, extendPacket0 0xec40000000000000000⟩,
      ⟨1, 5, extendPacket0 0x12101210121089700001480003d0047⟩,
      ⟨2, 3, extendPacket0 0xc970c970c9711d014c4000008a20000⟩,
      ⟨2, 4, extendPacket0 0x1c081c081c080000480300001c080000⟩,
      ⟨2, 5, extendPacket0 0x4400440044001f0000041e0000109c⟩,
      ⟨3, 4, extendPacket0 0x1c080000000000000000⟩,
      ⟨3, 5, extendPacket0 0x8a208a208a200000000000008a20000⟩,
      ⟨4, 5, extendPacket0 0x1c081c081c081c08000000001c080000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1330 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1330 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1330 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330

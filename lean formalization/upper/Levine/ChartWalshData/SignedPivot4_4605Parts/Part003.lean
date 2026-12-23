import Levine.ChartWalshData.SignedPivot4_4605Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4605


namespace Levine.ChartWalshPrice.SignedPivot4_4605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4605 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4605


namespace Levine.ChartWalshPrice.SignedPivot4_4605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4605 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xf90031007f00b7], 7, ![
    ⟨extendPacket0 0xc200c200590051, extendPacket0 0x2822282220815f01⟩,
    ⟨extendPacket0 0xbc00b400c200c2, extendPacket0 0x42a83d2828222822⟩,
    ⟨extendPacket0 0x59000800bc0008, extendPacket0 0x20817f8042a87f80⟩,
    ⟨extendPacket0 0xe80051008000e0, extendPacket0 0x30845f0144044f04⟩,
    ⟨extendPacket0 0x280080002800b4, extendPacket0 0x7ec044047ec03d28⟩,
    ⟨extendPacket0 0x60004000600040, extendPacket0 0xb000a400b000a40⟩,
    ⟨extendPacket0 0x9000f000f80090, extendPacket0 0x44104f1030904410⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2500bc000f002a, extendPacket0 0x1e00060017000e, extendPacket0 0x242402a830481806⟩,
      ⟨extendPacket0 0xa2002f001e0027, extendPacket0 0x21000f00260013, extendPacket0 0x22221089410a4803⟩,
      ⟨extendPacket0 0x1300110022000d, extendPacket0 0x2d0028002a001d, extendPacket0 0x303144160065005⟩,
      ⟨extendPacket0 0x1100020091002a, extendPacket0 0x3400310039000e, extendPacket0 0x4141066011440000⟩,
      ⟨extendPacket0 0xa000bc000f002a, extendPacket0 0x3800060017000e, extendPacket0 0x4444000000000000⟩], [
      ⟨0, 1, extendPacket0 0x23251d7c20a0711b⟩,
      ⟨0, 2, extendPacket0 0x204708f1432e601f⟩,
      ⟨0, 3, extendPacket0 0x208a019960c649d7⟩,
      ⟨0, 4, extendPacket0 0x20a0000000001104⟩,
      ⟨0, 5, extendPacket0 0x232502d123c20000⟩,
      ⟨1, 2, extendPacket0 0x40725a1663570942⟩,
      ⟨1, 3, extendPacket0 0x43f7049d406601a7⟩,
      ⟨1, 4, extendPacket0 0xe97442230f00942⟩,
      ⟨1, 5, extendPacket0 0xac710a303480000⟩,
      ⟨2, 3, extendPacket0 0xcd02d103620000⟩,
      ⟨2, 4, extendPacket0 0x7d50000537e0000⟩,
      ⟨2, 5, extendPacket0 0x3480000⟩,
      ⟨3, 4, extendPacket0 0x348000050c501a7⟩,
      ⟨3, 5, extendPacket0 0x38502d103480000⟩,
      ⟨4, 5, extendPacket0 0x71802d113c10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xbc000800bc0005, extendPacket0 0x2000400040019, extendPacket0 0x2a84b0002a80505⟩,
      ⟨extendPacket0 0x28002700280011, extendPacket0 0x10000b00100021, extendPacket0 0x6600480352804141⟩,
      ⟨extendPacket0 0xf0013001400a0, extendPacket0 0x170019001c0028, extendPacket0 0x4c8030350284444⟩,
      ⟨extendPacket0 0x2000800bc0005, extendPacket0 0x19000400040019, extendPacket0 0x6060000000000000⟩], [
      ⟨0, 1, extendPacket0 0x60f8094200000968⟩,
      ⟨0, 2, extendPacket0 0x4b2c00000000⟩,
      ⟨0, 3, extendPacket0 0x20a00968208a4a9f⟩,
      ⟨0, 4, extendPacket0 0x49d002a000004b7⟩,
      ⟨0, 5, extendPacket0 0x7d5⟩,
      ⟨1, 2, extendPacket0 0x208a412600000000⟩,
      ⟨1, 3, extendPacket0 0x431001b320790968⟩,
      ⟨1, 4, extendPacket0 0x7ff01b300000000⟩,
      ⟨2, 3, extendPacket0 0x424444080000⟩,
      ⟨2, 4, extendPacket0 0x450034817af0000⟩,
      ⟨3, 4, extendPacket0 0x3480199108901a7⟩,
      ⟨3, 5, extendPacket0 0x2c5⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x27006700270008, extendPacket0 0x7002b00070004, extendPacket0 0x4803004b48036600⟩,
      ⟨extendPacket0 0x2a000a001b0022, extendPacket0 0x90035000b000a, extendPacket0 0x1806006648036600⟩,
      ⟨extendPacket0 0xd002500270008, extendPacket0 0xe003a00070004, extendPacket0 0x5005002d00000000⟩], [
      ⟨0, 1, extendPacket0 0x49d7052e20a04740⟩,
      ⟨0, 2, extendPacket0 0x98f002a00f34e02⟩,
      ⟨0, 3, extendPacket0 0x190601b320534e02⟩,
      ⟨0, 4, extendPacket0 0x4b7208a0000⟩,
      ⟨1, 2, extendPacket0 0x23c2474009422845⟩,
      ⟨1, 3, extendPacket0 0x70960504293b29c8⟩,
      ⟨1, 4, extendPacket0 0x40bf20a00000⟩,
      ⟨1, 5, extendPacket0 0x2d100000000⟩,
      ⟨2, 3, extendPacket0 0xcd034844220000⟩,
      ⟨2, 4, extendPacket0 0x130c064c04b70000⟩,
      ⟨2, 5, extendPacket0 0x34800000000⟩,
      ⟨3, 4, extendPacket0 0x49d00000000⟩,
      ⟨3, 5, extendPacket0 0x34800000000⟩,
      ⟨4, 5, extendPacket0 0x2d100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4605


namespace Levine.ChartWalshPrice.SignedPivot4_4605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4605 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4605 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4605

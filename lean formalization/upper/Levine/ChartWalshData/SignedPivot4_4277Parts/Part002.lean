import Levine.ChartWalshData.SignedPivot4_4277Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4277


namespace Levine.ChartWalshPrice.SignedPivot4_4277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4277 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4277


namespace Levine.ChartWalshPrice.SignedPivot4_4277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4277 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xdc003c], 7, ![
    ⟨extendPacket0 0xb100b1, extendPacket0 0x4010401⟩,
    ⟨extendPacket0 0xc20042, extendPacket0 0x34026402⟩,
    ⟨extendPacket0 0xd400d4, extendPacket0 0x2a082a08⟩,
    ⟨extendPacket0 0xe000e8, extendPacket0 0x53242ca4⟩,
    ⟨extendPacket0 0x2000a8, extendPacket0 0x1402ec0⟩,
    ⟨extendPacket0 0x700070, extendPacket0 0x3300330⟩,
    ⟨extendPacket0 0x880080, extendPacket0 0x2f805000⟩], [
    ⟨16, [
      ⟨extendPacket0 0x730027, extendPacket0 0x30007, extendPacket0 0x30034209⟩,
      ⟨extendPacket0 0x16001b, extendPacket0 0x6000b, extendPacket0 0x140a08a2⟩,
      ⟨extendPacket0 0x22008d, extendPacket0 0xa000d, extendPacket0 0x2222002d⟩,
      ⟨extendPacket0 0x850019, extendPacket0 0xd0011, extendPacket0 0x5052a80⟩,
      ⟨extendPacket0 0x870002, extendPacket0 0x17001a, extendPacket0 0x3486006⟩,
      ⟨extendPacket0 0x20027, extendPacket0 0x1a0007, extendPacket0 0x660000⟩], [
      ⟨0, 1, extendPacket0 0x340f740b⟩,
      ⟨0, 2, extendPacket0 0x61f0000⟩,
      ⟨0, 3, extendPacket0 0x5570447⟩,
      ⟨0, 4, extendPacket0 0x1d40000⟩,
      ⟨1, 2, extendPacket0 0x4837a58⟩,
      ⟨1, 3, extendPacket0 0x1d454b5⟩,
      ⟨1, 4, extendPacket0 0x208a5002⟩,
      ⟨2, 3, extendPacket0 0x33c42a6e⟩,
      ⟨2, 4, extendPacket0 0x215e0a14⟩,
      ⟨3, 4, extendPacket0 0x37c029c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x700083, extendPacket0 0x200023, extendPacket0 0x3300033⟩,
      ⟨extendPacket0 0xb20015, extendPacket0 0x220025, extendPacket0 0x12122828⟩,
      ⟨extendPacket0 0x150029, extendPacket0 0x250029, extendPacket0 0x5282805⟩,
      ⟨extendPacket0 0x21000e, extendPacket0 0x29002e, extendPacket0 0x1414001e⟩,
      ⟨extendPacket0 0x860083, extendPacket0 0x2e0023, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x308c0447⟩,
      ⟨0, 2, extendPacket0 0x208a084c⟩,
      ⟨0, 3, extendPacket0 0x1d40c3f⟩,
      ⟨0, 5, extendPacket0 0x340034⟩,
      ⟨1, 2, extendPacket0 0x61f0c0b⟩,
      ⟨1, 3, extendPacket0 0x340f0c3f⟩,
      ⟨2, 3, extendPacket0 0x215e2e1d⟩,
      ⟨2, 5, extendPacket0 0x340034⟩,
      ⟨3, 5, extendPacket0 0x258⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb3008f, extendPacket0 0x1b0017, extendPacket0 0x6060004b⟩,
      ⟨extendPacket0 0x1400b3, extendPacket0 0x1c001b, extendPacket0 0x60600066⟩,
      ⟨extendPacket0 0xb30025, extendPacket0 0x1b001d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x2409⟩,
      ⟨0, 2, extendPacket0 0x22162802⟩,
      ⟨0, 3, extendPacket0 0x43780c0b⟩,
      ⟨0, 4, extendPacket0 0x1d40000⟩,
      ⟨1, 2, extendPacket0 0x32100c0b⟩,
      ⟨1, 3, extendPacket0 0x43780c3f⟩,
      ⟨1, 4, extendPacket0 0x1d40000⟩,
      ⟨2, 3, extendPacket0 0x51e206ef⟩,
      ⟨2, 4, extendPacket0 0x1d400c4⟩,
      ⟨3, 4, extendPacket0 0x258⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4277


namespace Levine.ChartWalshPrice.SignedPivot4_4277

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4277 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4277 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4277

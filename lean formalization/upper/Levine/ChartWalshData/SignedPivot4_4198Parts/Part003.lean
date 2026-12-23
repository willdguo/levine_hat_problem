import Levine.ChartWalshData.SignedPivot4_4198Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4198 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4198 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4198 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4198 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xbe0032003600ba], 7, ![
    ⟨extendPacket0 0x31003100310031, extendPacket0 0x5401540154015401⟩,
    ⟨extendPacket0 0xaa00b400a200bc, extendPacket0 0x2882490857023688⟩,
    ⟨extendPacket0 0xb40008000800aa, extendPacket0 0x49087f807f802882⟩,
    ⟨extendPacket0 0x6800a200400068, extendPacket0 0x7c84570202447c84⟩,
    ⟨extendPacket0 0x28004000940028, extendPacket0 0x7ec0024448487ec0⟩,
    ⟨extendPacket0 0x70007000700070, extendPacket0 0x310031003100310⟩,
    ⟨extendPacket0 0xe000c000c000e0, extendPacket0 0x3320326032603320⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2f009300080027, extendPacket0 0x7000900040007, extendPacket0 0x348003034c800a0a⟩,
      ⟨extendPacket0 0x6800f400940019, extendPacket0 0x8001200100011, extendPacket0 0x4c80034848482a80⟩,
      ⟨extendPacket0 0x2800fc0007000f, extendPacket0 0x10001600130017, extendPacket0 0x2a8004c809093480⟩,
      ⟨extendPacket0 0xf4006f00490066, extendPacket0 0x1c001f00250026, extendPacket0 0x4b0010890891140a⟩,
      ⟨extendPacket0 0x18006600010027, extendPacket0 0x28002a00290007, extendPacket0 0x1980140a05500000⟩], [
      ⟨0, 1, extendPacket0 0x34800519063500ce⟩,
      ⟨0, 2, extendPacket0 0x14205787408b00ce⟩,
      ⟨0, 3, extendPacket0 0x1420459202da0000⟩,
      ⟨0, 4, extendPacket0 0x54ab408b1420⟩,
      ⟨0, 5, extendPacket0 0x5028502804831420⟩,
      ⟨1, 2, extendPacket0 0x20a0472405112a50⟩,
      ⟨1, 3, extendPacket0 0x480305110000⟩,
      ⟨1, 4, extendPacket0 0x20a0408b0bac02b6⟩,
      ⟨1, 5, extendPacket0 0x888408b000000ce⟩,
      ⟨2, 3, extendPacket0 0x9b00ba4091a0000⟩,
      ⟨2, 4, extendPacket0 0x41b3034800000888⟩,
      ⟨2, 5, extendPacket0 0x43050000019200ce⟩,
      ⟨3, 4, extendPacket0 0xa520000⟩,
      ⟨3, 5, extendPacket0 0x348048301920000⟩,
      ⟨4, 5, extendPacket0 0x8e40000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x590027000f0094, extendPacket0 0x9000b00170012, extendPacket0 0x28050a0a004b4848⟩,
      ⟨extendPacket0 0x6f001e000900fc, extendPacket0 0x1f000e002d001a, extendPacket0 0x3480208a00553048⟩,
      ⟨extendPacket0 0xf5002f000600fd, extendPacket0 0x25000f003a0023, extendPacket0 0x1e003480001e6180⟩,
      ⟨extendPacket0 0x2900f5000f0018, extendPacket0 0x29002300170028, extendPacket0 0x2851e0000001980⟩], [
      ⟨0, 1, extendPacket0 0x1420019a43af20a0⟩,
      ⟨0, 2, extendPacket0 0x348000000000⟩,
      ⟨0, 3, extendPacket0 0x142015ba06350000⟩,
      ⟨0, 4, extendPacket0 0x14200000408b5028⟩,
      ⟨0, 5, extendPacket0 0x546d142005115028⟩,
      ⟨0, 6, extendPacket0 0x1510⟩,
      ⟨1, 2, extendPacket0 0x20a0032c091a0000⟩,
      ⟨1, 3, extendPacket0 0x4ef2828⟩,
      ⟨1, 4, extendPacket0 0x20a00000499120a0⟩,
      ⟨1, 5, extendPacket0 0xba4019220a0⟩,
      ⟨1, 6, extendPacket0 0x1510⟩,
      ⟨2, 3, extendPacket0 0x9b00a3e006c0888⟩,
      ⟨2, 4, extendPacket0 0x2b60000006c0888⟩,
      ⟨2, 5, extendPacket0 0x4803032c05110888⟩,
      ⟨3, 4, extendPacket0 0x6c0278⟩,
      ⟨3, 5, extendPacket0 0x38e000000000348⟩,
      ⟨4, 5, extendPacket0 0x1fe0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6e0067000e0016, extendPacket0 0x26001b003e0006, extendPacket0 0x208a480360061e00⟩,
      ⟨extendPacket0 0x6004900f10068, extendPacket0 0x2e002500410008, extendPacket0 0x1e089166003480⟩,
      ⟨extendPacket0 0x69006e00220028, extendPacket0 0x31002e004a0010, extendPacket0 0x20c1409206062a80⟩,
      ⟨extendPacket0 0x10067000e0016, extendPacket0 0x39001b003e0006, extendPacket0 0x55000000000000⟩], [
      ⟨0, 1, extendPacket0 0x20a0411103241420⟩,
      ⟨0, 2, extendPacket0 0x4530408b653a1420⟩,
      ⟨0, 3, extendPacket0 0x404d408b50281420⟩,
      ⟨0, 4, extendPacket0 0x408b00000000⟩,
      ⟨0, 5, extendPacket0 0x138411144080000⟩,
      ⟨0, 6, extendPacket0 0x44080000⟩,
      ⟨1, 2, extendPacket0 0x29100ba424230af0⟩,
      ⟨1, 3, extendPacket0 0xc64ab5051120a0⟩,
      ⟨1, 4, extendPacket0 0x2828091243c32216⟩,
      ⟨1, 5, extendPacket0 0x138091204830000⟩,
      ⟨1, 6, extendPacket0 0x7cb0000⟩,
      ⟨2, 3, extendPacket0 0x44ce019a215e0000⟩,
      ⟨2, 4, extendPacket0 0xb06000021320888⟩,
      ⟨2, 5, extendPacket0 0x270000028280000⟩,
      ⟨2, 6, extendPacket0 0x215e0000⟩,
      ⟨3, 4, extendPacket0 0xc6019a02b60000⟩,
      ⟨3, 5, extendPacket0 0x19a006c0000⟩,
      ⟨3, 6, extendPacket0 0x12150000⟩,
      ⟨4, 5, extendPacket0 0x138000008e40000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e000800f90059, extendPacket0 0x6000400450009, extendPacket0 0x208a1e0019802805⟩,
      ⟨extendPacket0 0x190016006a0067, extendPacket0 0x11000a0046001f, extendPacket0 0x20c11e0008a24803⟩,
      ⟨extendPacket0 0x700080013000e, extendPacket0 0x170004004b002e, extendPacket0 0x4b000011226006⟩], [
      ⟨0, 1, extendPacket0 0x68a31420169660e5⟩,
      ⟨0, 2, extendPacket0 0xc0b14201ca80483⟩,
      ⟨0, 3, extendPacket0 0x142002da00ce⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨0, 6, extendPacket0 0x6c0000⟩,
      ⟨1, 2, extendPacket0 0x6865091207a72a50⟩,
      ⟨1, 3, extendPacket0 0xba402da4045⟩,
      ⟨1, 4, extendPacket0 0x28ee000008e40000⟩,
      ⟨1, 5, extendPacket0 0x2423⟩,
      ⟨2, 3, extendPacket0 0x483032c0348044d⟩,
      ⟨2, 4, extendPacket0 0x84e000000000a3e⟩,
      ⟨2, 5, extendPacket0 0xce⟩,
      ⟨2, 6, extendPacket0 0x6c0000⟩,
      ⟨3, 5, extendPacket0 0xce⟩,
      ⟨3, 6, extendPacket0 0x10a30000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198

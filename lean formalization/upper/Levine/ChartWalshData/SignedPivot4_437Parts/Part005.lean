import Levine.ChartWalshData.SignedPivot4_437Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 437 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 437 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x570086, 0x900d8], 6, ![
    ⟨extendPacket0 0xb20071, extendPacket0 0x1c025421⟩,
    ⟨extendPacket0 0x9900b2, extendPacket0 0x50811c02⟩,
    ⟨extendPacket0 0x500018, extendPacket0 0x1447f84⟩,
    ⟨extendPacket0 0x800020, extendPacket0 0x7a500030⟩,
    ⟨extendPacket0 0x640048, extendPacket0 0x79087ec0⟩,
    ⟨extendPacket0 0xa0008c, extendPacket0 0x7a607da8⟩], [
    ⟨16, [
      ⟨extendPacket0 0x190051, extendPacket0 0xa0009, extendPacket0 0x22114411⟩,
      ⟨extendPacket0 0x490038, extendPacket0 0xe000c, extendPacket0 0x2853480⟩,
      ⟨extendPacket0 0x1f0039, extendPacket0 0x170011, extendPacket0 0x300320c1⟩,
      ⟨extendPacket0 0x60001, extendPacket0 0x1d001d, extendPacket0 0x1e5050⟩,
      ⟨extendPacket0 0x2d0051, extendPacket0 0x1e0009, extendPacket0 0x10890000⟩], [
      ⟨0, 1, extendPacket0 0x48030000⟩,
      ⟨0, 2, extendPacket0 0x190d6038⟩,
      ⟨0, 3, extendPacket0 0x683b044f⟩,
      ⟨0, 4, extendPacket0 0x190d5481⟩,
      ⟨1, 2, extendPacket0 0x104f0000⟩,
      ⟨1, 3, extendPacket0 0x18750000⟩,
      ⟨1, 4, extendPacket0 0x10ba0000⟩,
      ⟨2, 3, extendPacket0 0x2a32243a⟩,
      ⟨2, 4, extendPacket0 0x7425c3⟩,
      ⟨3, 4, extendPacket0 0x287600f5⟩,
      ⟨4, 5, extendPacket0 0x135⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b0018, extendPacket0 0x30004, extendPacket0 0x4830780⟩,
      ⟨extendPacket0 0x320049, extendPacket0 0x9000d, extendPacket0 0x24420285⟩,
      ⟨extendPacket0 0x4f0021, extendPacket0 0x130015, extendPacket0 0x10890505⟩,
      ⟨extendPacket0 0x340018, extendPacket0 0x140004, extendPacket0 0x30480000⟩], [
      ⟨0, 1, extendPacket0 0x5c3a0000⟩,
      ⟨0, 2, extendPacket0 0x19790348⟩,
      ⟨0, 3, extendPacket0 0x6403044f⟩,
      ⟨0, 4, extendPacket0 0x10c0483⟩,
      ⟨1, 2, extendPacket0 0x1780000⟩,
      ⟨1, 3, extendPacket0 0x84e0000⟩,
      ⟨1, 4, extendPacket0 0x18d0000⟩,
      ⟨2, 3, extendPacket0 0x214006c7⟩,
      ⟨2, 4, extendPacket0 0x83a010c⟩,
      ⟨3, 4, extendPacket0 0x21400000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1200c3, extendPacket0 0x210003, extendPacket0 0x42424803⟩,
      ⟨extendPacket0 0x390048, extendPacket0 0x220010, extendPacket0 0xa414c80⟩,
      ⟨extendPacket0 0x26004f, extendPacket0 0x350023, extendPacket0 0x18060483⟩,
      ⟨extendPacket0 0xd00c3, extendPacket0 0x360003, extendPacket0 0x50050000⟩], [
      ⟨0, 1, extendPacket0 0x58380c38⟩,
      ⟨0, 2, extendPacket0 0x9360000⟩,
      ⟨0, 3, extendPacket0 0x2440000⟩,
      ⟨0, 4, extendPacket0 0x9364402⟩,
      ⟨0, 5, extendPacket0 0x483⟩,
      ⟨1, 2, extendPacket0 0x41354081⟩,
      ⟨1, 3, extendPacket0 0x2440000⟩,
      ⟨1, 4, extendPacket0 0x41350c01⟩,
      ⟨1, 5, extendPacket0 0x476⟩,
      ⟨2, 4, extendPacket0 0x483⟩,
      ⟨2, 5, extendPacket0 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb00e3, extendPacket0 0x2b000b, extendPacket0 0x48304803⟩,
      ⟨extendPacket0 0x440019, extendPacket0 0x380019, extendPacket0 0x48300891⟩,
      ⟨extendPacket0 0xb001e, extendPacket0 0x2b002a, extendPacket0 0x4092⟩], [
      ⟨0, 1, extendPacket0 0x58384803⟩,
      ⟨0, 2, extendPacket0 0x882⟩,
      ⟨0, 3, extendPacket0 0x740476⟩,
      ⟨0, 4, extendPacket0 0x18010039⟩,
      ⟨0, 5, extendPacket0 0x744074⟩,
      ⟨1, 2, extendPacket0 0x4081⟩,
      ⟨1, 3, extendPacket0 0x740039⟩,
      ⟨1, 4, extendPacket0 0x50020c01⟩,
      ⟨1, 5, extendPacket0 0x740476⟩,
      ⟨2, 3, extendPacket0 0x483⟩,
      ⟨2, 4, extendPacket0 0x483⟩,
      ⟨2, 5, extendPacket0 0x483⟩,
      ⟨3, 4, extendPacket0 0x740039⟩,
      ⟨3, 5, extendPacket0 0xf5⟩,
      ⟨4, 5, extendPacket0 0x740000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x14003e, extendPacket0 0x3c0022, extendPacket0 0x3048208a⟩,
      ⟨extendPacket0 0x3f0026, extendPacket0 0x3f0026, extendPacket0 0x3048140a⟩,
      ⟨extendPacket0 0x14001f, extendPacket0 0x3c0037, extendPacket0 0x3480⟩], [
      ⟨0, 1, extendPacket0 0x58384c4c⟩,
      ⟨0, 2, extendPacket0 0x1782cb8⟩,
      ⟨0, 3, extendPacket0 0x60010000⟩,
      ⟨0, 4, extendPacket0 0x10c1400⟩,
      ⟨1, 2, extendPacket0 0x1784402⟩,
      ⟨1, 3, extendPacket0 0x28020000⟩,
      ⟨1, 4, extendPacket0 0x10c0000⟩,
      ⟨2, 4, extendPacket0 0x2080⟩,
      ⟨2, 5, extendPacket0 0x39⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 437 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 437 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_437


namespace Levine.ChartWalshPrice.SignedPivot4_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 437 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_437

import Levine.ChartWalshData.SignedPivot4_4678Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4678 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4678 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 4678 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x5d00f7], 7, ![
    ⟨extendPacket4 0xca0011, extendPacket4 0x29825541⟩,
    ⟨extendPacket4 0x3100e2, extendPacket4 0x54015742⟩,
    ⟨extendPacket4 0xdc0008, extendPacket4 0x37887f80⟩,
    ⟨extendPacket4 0x480060, extendPacket4 0x6b841544⟩,
    ⟨extendPacket4 0x2000d4, extendPacket4 0x1404808⟩,
    ⟨extendPacket4 0x500050, extendPacket4 0x14101410⟩,
    ⟨extendPacket4 0xa000a0, extendPacket4 0x25202520⟩], [
    ⟨16, [
      ⟨extendPacket4 0x460011, extendPacket4 0x250001, extendPacket4 0xa0a4141⟩,
      ⟨extendPacket4 0x180060, extendPacket4 0x280008, extendPacket4 0x4b001144⟩,
      ⟨extendPacket4 0x410021, extendPacket4 0x320029, extendPacket4 0x41415005⟩,
      ⟨extendPacket4 0x90011, extendPacket4 0x3a0001, extendPacket4 0x550000⟩,
      ⟨extendPacket4 0x2e0011, extendPacket4 0x3d0001, extendPacket4 0x1e0000⟩], [
      ⟨0, 1, extendPacket4 0x1e00000⟩,
      ⟨0, 2, extendPacket4 0x6352140⟩,
      ⟨0, 3, extendPacket4 0x8060047⟩,
      ⟨0, 4, extendPacket4 0x8e0000⟩,
      ⟨0, 5, extendPacket4 0x439554b⟩,
      ⟨0, 6, extendPacket4 0x3480⟩,
      ⟨1, 2, extendPacket4 0x44b20000⟩,
      ⟨1, 3, extendPacket4 0x40054209⟩,
      ⟨1, 4, extendPacket4 0x443c0000⟩,
      ⟨1, 5, extendPacket4 0x443c0000⟩,
      ⟨2, 3, extendPacket4 0x4a0f0362⟩,
      ⟨2, 4, extendPacket4 0x4390000⟩,
      ⟨2, 5, extendPacket4 0x4b70000⟩,
      ⟨3, 4, extendPacket4 0x1e00000⟩,
      ⟨3, 5, extendPacket4 0x408b0047⟩,
      ⟨5, 6, extendPacket4 0x1587⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x160027, extendPacket4 0x50013, extendPacket4 0x140a0a0a⟩,
      ⟨extendPacket4 0x110029, extendPacket4 0x12002d, extendPacket4 0x14410a14⟩,
      ⟨extendPacket4 0x70006, extendPacket4 0x17003a, extendPacket4 0x4b001e⟩], [
      ⟨0, 1, extendPacket4 0x10970672⟩,
      ⟨0, 2, extendPacket4 0xd51661e⟩,
      ⟨0, 3, extendPacket4 0x40cc⟩,
      ⟨0, 4, extendPacket4 0x16e443c⟩,
      ⟨0, 5, extendPacket4 0x4f0⟩,
      ⟨0, 6, extendPacket4 0x3480⟩,
      ⟨1, 2, extendPacket4 0x54ab0a4d⟩,
      ⟨1, 3, extendPacket4 0x424e⟩,
      ⟨1, 4, extendPacket4 0x142002c5⟩,
      ⟨1, 5, extendPacket4 0x672⟩,
      ⟨2, 3, extendPacket4 0x48030047⟩,
      ⟨2, 4, extendPacket4 0x16e4803⟩,
      ⟨2, 5, extendPacket4 0x510⟩,
      ⟨3, 4, extendPacket4 0x8cf⟩,
      ⟨4, 5, extendPacket4 0xc3f⟩,
      ⟨5, 6, extendPacket4 0x1587⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x270019, extendPacket4 0x70005, extendPacket4 0xa0a20c1⟩,
      ⟨extendPacket4 0x29002f, extendPacket4 0x2a0017, extendPacket4 0xa14208a⟩,
      ⟨extendPacket4 0xe001f, extendPacket4 0x2d003f, extendPacket4 0x1e004b⟩], [
      ⟨0, 1, extendPacket4 0x8e02c5⟩,
      ⟨0, 2, extendPacket4 0x6350362⟩,
      ⟨0, 3, extendPacket4 0x806416b⟩,
      ⟨0, 4, extendPacket4 0x47⟩,
      ⟨0, 5, extendPacket4 0xc3f01a7⟩,
      ⟨1, 2, extendPacket4 0x443c20a0⟩,
      ⟨1, 3, extendPacket4 0x8e408b⟩,
      ⟨1, 5, extendPacket4 0x443c0047⟩,
      ⟨2, 3, extendPacket4 0x4a0f0968⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩,
      ⟨2, 5, extendPacket4 0x6bb092f⟩,
      ⟨3, 4, extendPacket4 0x888⟩,
      ⟨3, 5, extendPacket4 0x408b0000⟩,
      ⟨4, 5, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1f0008, extendPacket4 0x3f0004, extendPacket4 0x30036180⟩,
      ⟨extendPacket4 0x13000e, extendPacket4 0x4b003e, extendPacket4 0x30036180⟩], [
      ⟨0, 1, extendPacket4 0x1e0412c⟩,
      ⟨0, 2, extendPacket4 0x24170968⟩,
      ⟨0, 4, extendPacket4 0x202e49a4⟩,
      ⟨0, 5, extendPacket4 0x21ce412c⟩,
      ⟨0, 6, extendPacket4 0x24170000⟩,
      ⟨1, 2, extendPacket4 0x109720a0⟩,
      ⟨1, 3, extendPacket4 0x4209⟩,
      ⟨1, 4, extendPacket4 0x10190000⟩,
      ⟨1, 5, extendPacket4 0x54250000⟩,
      ⟨1, 6, extendPacket4 0x5570000⟩,
      ⟨2, 3, extendPacket4 0x23c2⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩,
      ⟨2, 5, extendPacket4 0x20a0⟩,
      ⟨3, 5, extendPacket4 0x408b0000⟩,
      ⟨5, 6, extendPacket4 0x154e0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678

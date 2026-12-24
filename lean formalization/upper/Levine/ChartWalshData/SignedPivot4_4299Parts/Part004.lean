import Levine.ChartWalshData.SignedPivot4_4299Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4299 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4299 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xf20034], 7, ![
    ⟨extendPacket0 0x310031, extendPacket0 0x54015401⟩,
    ⟨extendPacket0 0x540082, extendPacket0 0x7c287422⟩,
    ⟨extendPacket0 0xc800c8, extendPacket0 0x69806980⟩,
    ⟨extendPacket0 0x820040, extendPacket0 0x74220444⟩,
    ⟨extendPacket0 0x600054, extendPacket0 0x5047c28⟩,
    ⟨extendPacket0 0x500070, extendPacket0 0x4500510⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x16001600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x650071, extendPacket0 0x30009, extendPacket0 0x28285005⟩,
      ⟨extendPacket0 0xc80014, extendPacket0 0x40018, extendPacket0 0x61804848⟩,
      ⟨extendPacket0 0x1e0041, extendPacket0 0xe0021, extendPacket0 0x208a1111⟩,
      ⟨extendPacket0 0x2f0001, extendPacket0 0xf0029, extendPacket0 0x30030055⟩,
      ⟨extendPacket0 0x510015, extendPacket0 0x110031, extendPacket0 0x50050909⟩,
      ⟨extendPacket0 0x50071, extendPacket0 0x130009, extendPacket0 0x9240000⟩], [
      ⟨0, 1, extendPacket0 0x549f4694⟩,
      ⟨0, 2, extendPacket0 0x120b4e1c⟩,
      ⟨0, 3, extendPacket0 0x120b1450⟩,
      ⟨0, 4, extendPacket0 0x551b408b⟩,
      ⟨0, 5, extendPacket0 0x120b⟩,
      ⟨1, 2, extendPacket0 0x679a6634⟩,
      ⟨1, 3, extendPacket0 0x8880000⟩,
      ⟨1, 4, extendPacket0 0x6352695⟩,
      ⟨1, 5, extendPacket0 0x20a0⟩,
      ⟨2, 3, extendPacket0 0x8880918⟩,
      ⟨2, 4, extendPacket0 0xf132130⟩,
      ⟨2, 5, extendPacket0 0x2802⟩,
      ⟨3, 4, extendPacket0 0x65b⟩,
      ⟨3, 5, extendPacket0 0x1d4⟩,
      ⟨4, 5, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b000a, extendPacket0 0x1d000e, extendPacket0 0x480308a2⟩,
      ⟨extendPacket0 0x610065, extendPacket0 0x210011, extendPacket0 0x50502828⟩,
      ⟨extendPacket0 0x1001e, extendPacket0 0x310016, extendPacket0 0x55208a⟩,
      ⟨extendPacket0 0x2e000a, extendPacket0 0x3e000e, extendPacket0 0x60060000⟩,
      ⟨extendPacket0 0x8000a, extendPacket0 0x44000e, extendPacket0 0x78000000⟩], [
      ⟨0, 1, extendPacket0 0x46940000⟩,
      ⟨0, 2, extendPacket0 0x5c172802⟩,
      ⟨0, 3, extendPacket0 0x61f0000⟩,
      ⟨0, 4, extendPacket0 0x1414002a⟩,
      ⟨0, 5, extendPacket0 0x120b0000⟩,
      ⟨0, 6, extendPacket0 0x14140000⟩,
      ⟨1, 2, extendPacket0 0x21242828⟩,
      ⟨1, 3, extendPacket0 0xe97002a⟩,
      ⟨1, 4, extendPacket0 0x2986002a⟩,
      ⟨1, 5, extendPacket0 0x20a00000⟩,
      ⟨1, 6, extendPacket0 0x60010000⟩,
      ⟨2, 3, extendPacket0 0x21240888⟩,
      ⟨2, 4, extendPacket0 0x61f0888⟩,
      ⟨2, 6, extendPacket0 0x90c0000⟩,
      ⟨3, 4, extendPacket0 0x1840000⟩,
      ⟨3, 5, extendPacket0 0x2a0000⟩,
      ⟨4, 5, extendPacket0 0x500000⟩,
      ⟨4, 6, extendPacket0 0x15900000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xfc0025, extendPacket0 0x160019, extendPacket0 0x10a42409⟩,
      ⟨extendPacket0 0x2a002e, extendPacket0 0x1c003e, extendPacket0 0x1806208a⟩,
      ⟨extendPacket0 0x4001f, extendPacket0 0x22003f, extendPacket0 0x18600483⟩,
      ⟨extendPacket0 0x1a0025, extendPacket0 0x2c0019, extendPacket0 0x10c20000⟩], [
      ⟨0, 1, extendPacket0 0x26bf⟩,
      ⟨0, 2, extendPacket0 0x1414078f⟩,
      ⟨0, 4, extendPacket0 0x2a⟩,
      ⟨0, 5, extendPacket0 0x78f⟩,
      ⟨1, 2, extendPacket0 0x29862828⟩,
      ⟨1, 3, extendPacket0 0x26950000⟩,
      ⟨1, 4, extendPacket0 0x1840888⟩,
      ⟨1, 5, extendPacket0 0x66520a0⟩,
      ⟨2, 3, extendPacket0 0x29ac0000⟩,
      ⟨2, 4, extendPacket0 0x888002a⟩,
      ⟨2, 5, extendPacket0 0xec70000⟩,
      ⟨3, 4, extendPacket0 0x1ae0000⟩,
      ⟨3, 5, extendPacket0 0x64f0000⟩,
      ⟨4, 5, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b00c8, extendPacket0 0x2d0004, extendPacket0 0x4836180⟩,
      ⟨extendPacket0 0x1f0024, extendPacket0 0x3f0030, extendPacket0 0x4837800⟩,
      ⟨extendPacket0 0x2b0008, extendPacket0 0x2d0044, extendPacket0 0x1980⟩], [
      ⟨0, 1, extendPacket0 0xe970000⟩,
      ⟨0, 2, extendPacket0 0x90c5310⟩,
      ⟨0, 4, extendPacket0 0x79b5280⟩,
      ⟨0, 5, extendPacket0 0x4704⟩,
      ⟨0, 6, extendPacket0 0x1414⟩,
      ⟨1, 2, extendPacket0 0x20a00000⟩,
      ⟨1, 3, extendPacket0 0x28020000⟩,
      ⟨1, 4, extendPacket0 0x8a20000⟩,
      ⟨2, 3, extendPacket0 0x28280000⟩,
      ⟨2, 4, extendPacket0 0x8882802⟩,
      ⟨2, 5, extendPacket0 0x2802⟩,
      ⟨2, 6, extendPacket0 0x888⟩,
      ⟨3, 4, extendPacket0 0x2a0000⟩,
      ⟨5, 6, extendPacket0 0x1584⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16002f, extendPacket0 0x4a0017, extendPacket0 0xa0a0483⟩,
      ⟨extendPacket0 0x27000b, extendPacket0 0x4b0027, extendPacket0 0xa0a0483⟩], [
      ⟨0, 1, extendPacket0 0x2a20a0⟩,
      ⟨0, 2, extendPacket0 0x90c211a⟩,
      ⟨0, 3, extendPacket0 0x2a0000⟩,
      ⟨0, 4, extendPacket0 0x15900635⟩,
      ⟨0, 5, extendPacket0 0x78f⟩,
      ⟨0, 6, extendPacket0 0x46940000⟩,
      ⟨1, 2, extendPacket0 0x2828⟩,
      ⟨1, 4, extendPacket0 0x2802⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨1, 6, extendPacket0 0x48030000⟩,
      ⟨2, 4, extendPacket0 0x20a0⟩,
      ⟨2, 5, extendPacket0 0x208a⟩,
      ⟨2, 6, extendPacket0 0x90c0000⟩,
      ⟨4, 6, extendPacket0 0x15900000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5c0016, extendPacket0 0x460052, extendPacket0 0x2a80a0a⟩,
      ⟨extendPacket0 0xd0027, extendPacket0 0x570053, extendPacket0 0x2a80a0a⟩], [
      ⟨0, 1, extendPacket0 0x46be002a⟩,
      ⟨0, 2, extendPacket0 0x46940918⟩,
      ⟨0, 4, extendPacket0 0x2a⟩,
      ⟨0, 5, extendPacket0 0x1584⟩,
      ⟨0, 6, extendPacket0 0x46944694⟩,
      ⟨1, 2, extendPacket0 0x47100000⟩,
      ⟨1, 4, extendPacket0 0xf390000⟩,
      ⟨1, 6, extendPacket0 0x48036001⟩,
      ⟨2, 4, extendPacket0 0x8880000⟩,
      ⟨2, 6, extendPacket0 0x90c211a⟩,
      ⟨4, 6, extendPacket0 0x79b0000⟩,
      ⟨5, 6, extendPacket0 0x1584⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x42005c, extendPacket0 0x480054, extendPacket0 0x222202a8⟩,
      ⟨extendPacket0 0x13002d, extendPacket0 0x59005d, extendPacket0 0x222202a8⟩], [
      ⟨0, 1, extendPacket0 0x6e960000⟩,
      ⟨0, 2, extendPacket0 0x4e1c0190⟩,
      ⟨0, 3, extendPacket0 0x2a0000⟩,
      ⟨0, 4, extendPacket0 0x2a⟩,
      ⟨0, 5, extendPacket0 0x1584⟩,
      ⟨0, 6, extendPacket0 0x46944694⟩,
      ⟨1, 2, extendPacket0 0x47100000⟩,
      ⟨1, 3, extendPacket0 0x3281⟩,
      ⟨1, 4, extendPacket0 0x27110000⟩,
      ⟨1, 6, extendPacket0 0x48036001⟩,
      ⟨2, 3, extendPacket0 0x208a⟩,
      ⟨2, 6, extendPacket0 0x90c211a⟩,
      ⟨3, 4, extendPacket0 0x2a002a⟩,
      ⟨3, 6, extendPacket0 0x120b⟩,
      ⟨4, 6, extendPacket0 0x79b0000⟩,
      ⟨5, 6, extendPacket0 0x1584⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4299 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4299 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4299 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299

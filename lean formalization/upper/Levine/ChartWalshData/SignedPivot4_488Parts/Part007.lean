import Levine.ChartWalshData.SignedPivot4_488Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 488 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 488 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 488 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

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

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x9c0055], 7, ![
    ⟨extendPacket4 0x9100f2, extendPacket4 0x44017402⟩,
    ⟨extendPacket4 0xf20091, extendPacket4 0x74024401⟩,
    ⟨extendPacket4 0x6c0008, extendPacket4 0x4c87f80⟩,
    ⟨extendPacket4 0x580050, extendPacket4 0x7c840304⟩,
    ⟨extendPacket4 0x880080, extendPacket4 0x6ed01150⟩,
    ⟨extendPacket4 0x400064, extendPacket4 0x3007b48⟩,
    ⟨extendPacket4 0xa800a0, extendPacket4 0x6ee01160⟩], [
    ⟨16, [
      ⟨extendPacket4 0x3b0063, extendPacket4 0xb0003, extendPacket4 0x4833003⟩,
      ⟨extendPacket4 0x4f0033, extendPacket4 0x27000b, extendPacket4 0x10890303⟩,
      ⟨extendPacket4 0x3a0058, extendPacket4 0x32000c, extendPacket4 0x9423480⟩,
      ⟨extendPacket4 0x560022, extendPacket4 0x360019, extendPacket4 0xc120606⟩,
      ⟨extendPacket4 0x90002a, extendPacket4 0x38001d, extendPacket4 0x11440186⟩,
      ⟨extendPacket4 0xe0063, extendPacket4 0x3e0003, extendPacket4 0x1e0000⟩], [
      ⟨0, 1, extendPacket4 0x10063030⟩,
      ⟨0, 2, extendPacket4 0x408b34b3⟩,
      ⟨0, 3, extendPacket4 0x483208a⟩,
      ⟨0, 5, extendPacket4 0x43f0000⟩,
      ⟨1, 2, extendPacket4 0x44b40330⟩,
      ⟨1, 3, extendPacket4 0x14850483⟩,
      ⟨1, 4, extendPacket4 0x134e0000⟩,
      ⟨1, 5, extendPacket4 0x70f0000⟩,
      ⟨2, 3, extendPacket4 0x14fd053f⟩,
      ⟨2, 4, extendPacket4 0xc0b0483⟩,
      ⟨2, 5, extendPacket4 0x4830000⟩,
      ⟨3, 4, extendPacket4 0x330138a⟩,
      ⟨3, 5, extendPacket4 0x3300000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6c0007, extendPacket4 0x40023, extendPacket4 0x4c84209⟩,
      ⟨extendPacket4 0xf000f, extendPacket4 0x70027, extendPacket4 0x10891089⟩,
      ⟨extendPacket4 0x580016, extendPacket4 0x80031, extendPacket4 0x4c801212⟩,
      ⟨extendPacket4 0x19001e, extendPacket4 0x110035, extendPacket4 0x8914092⟩,
      ⟨extendPacket4 0x410007, extendPacket4 0x190023, extendPacket4 0x50500000⟩], [
      ⟨0, 1, extendPacket4 0x14394408⟩,
      ⟨0, 2, extendPacket4 0x43f550e⟩,
      ⟨0, 3, extendPacket4 0x18320000⟩,
      ⟨0, 4, extendPacket4 0x404f518d⟩,
      ⟨1, 2, extendPacket4 0x14fd16b5⟩,
      ⟨1, 3, extendPacket4 0x14390000⟩,
      ⟨1, 4, extendPacket4 0x14410000⟩,
      ⟨2, 4, extendPacket4 0x44702f4⟩,
      ⟨2, 5, extendPacket4 0x78⟩,
      ⟨3, 4, extendPacket4 0x8f00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x340008, extendPacket4 0xc0004, extendPacket4 0x48481980⟩,
      ⟨extendPacket4 0x2d0011, extendPacket4 0x1d0012, extendPacket4 0x408c1111⟩,
      ⟨extendPacket4 0x590019, extendPacket4 0x310016, extendPacket4 0x8910891⟩,
      ⟨extendPacket4 0x10008, extendPacket4 0x390004, extendPacket4 0x550000⟩], [
      ⟨0, 1, extendPacket4 0x4408⟩,
      ⟨0, 2, extendPacket4 0x781439⟩,
      ⟨0, 3, extendPacket4 0xc0b0000⟩,
      ⟨0, 4, extendPacket4 0x44081441⟩,
      ⟨0, 5, extendPacket4 0x4470⟩,
      ⟨1, 2, extendPacket4 0x1cb1⟩,
      ⟨1, 4, extendPacket4 0x1c4⟩,
      ⟨1, 5, extendPacket4 0x4470⟩,
      ⟨2, 3, extendPacket4 0x4470000⟩,
      ⟨2, 4, extendPacket4 0xccf0db7⟩,
      ⟨2, 5, extendPacket4 0xc40000⟩,
      ⟨3, 4, extendPacket4 0x8f00000⟩,
      ⟨3, 5, extendPacket4 0x8340000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16003b, extendPacket4 0x16000f, extendPacket4 0x6184c80⟩,
      ⟨extendPacket4 0x220041, extendPacket4 0x1a001a, extendPacket4 0x6064411⟩,
      ⟨extendPacket4 0x4e0049, extendPacket4 0x1e001e, extendPacket4 0x1e0891⟩], [
      ⟨0, 1, extendPacket4 0x4408⟩,
      ⟨0, 2, extendPacket4 0x58b9⟩,
      ⟨0, 4, extendPacket4 0x5049⟩,
      ⟨0, 5, extendPacket4 0x4470⟩,
      ⟨1, 2, extendPacket4 0x1006053f⟩,
      ⟨1, 4, extendPacket4 0x1c4⟩,
      ⟨1, 5, extendPacket4 0x4470⟩,
      ⟨2, 3, extendPacket4 0x1c0d0000⟩,
      ⟨2, 4, extendPacket4 0xb041cb1⟩,
      ⟨3, 4, extendPacket4 0x3300000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488

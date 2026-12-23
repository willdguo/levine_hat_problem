import Levine.ChartWalshData.SignedPivot3_340Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 340 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x330032], 6, ![
    ⟨extendPacket2 0x510071, extendPacket2 0x42414221⟩,
    ⟨extendPacket2 0x40004, extendPacket2 0x78787878⟩,
    ⟨extendPacket2 0x480048, extendPacket2 0x68806880⟩,
    ⟨extendPacket2 0x120012, extendPacket2 0x66726672⟩,
    ⟨extendPacket2 0x300030, extendPacket2 0x740074⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x17001700⟩], [
    ⟨16, [
      ⟨extendPacket2 0x40004, extendPacket2 0x20002, extendPacket2 0x60604830⟩,
      ⟨extendPacket2 0x190012, extendPacket2 0x50008, extendPacket2 0x20c14422⟩,
      ⟨extendPacket2 0x1d002b, extendPacket2 0x7000d, extendPacket2 0x40a10c12⟩], [
      ⟨0, 1, extendPacket2 0x28630332⟩,
      ⟨0, 2, extendPacket2 0x484c482c⟩,
      ⟨0, 3, extendPacket2 0x45a6⟩,
      ⟨1, 2, extendPacket2 0x20a44832⟩,
      ⟨1, 3, extendPacket2 0xb95⟩,
      ⟨2, 3, extendPacket2 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x160016, extendPacket2 0xa000a, extendPacket2 0x140a140a⟩,
      ⟨extendPacket2 0xf002f, extendPacket2 0xf000f, extendPacket2 0x4830483⟩,
      ⟨extendPacket2 0x2d000d, extendPacket2 0x170017, extendPacket2 0x10891089⟩], [
      ⟨0, 1, extendPacket2 0x125a123a⟩,
      ⟨0, 3, extendPacket2 0x5530533⟩,
      ⟨0, 4, extendPacket2 0x408b408b⟩,
      ⟨1, 2, extendPacket2 0x11081108⟩,
      ⟨1, 3, extendPacket2 0x1acc1aac⟩,
      ⟨1, 4, extendPacket2 0x590b590b⟩,
      ⟨2, 3, extendPacket2 0xd8a0d8a⟩,
      ⟨2, 4, extendPacket2 0x8880888⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x29000c, extendPacket2 0x150026, extendPacket2 0x2a8002d0⟩,
      ⟨extendPacket2 0x150023, extendPacket2 0x230029, extendPacket2 0x2d001212⟩,
      ⟨extendPacket2 0x8001a, extendPacket2 0x24002c, extendPacket2 0x78010c2⟩], [
      ⟨0, 1, extendPacket2 0x8965924⟩,
      ⟨0, 2, extendPacket2 0xbc44b00⟩,
      ⟨0, 3, extendPacket2 0x51c0332⟩,
      ⟨0, 4, extendPacket2 0x43880000⟩,
      ⟨0, 5, extendPacket2 0x34c0000⟩,
      ⟨1, 2, extendPacket2 0x28535183⟩,
      ⟨1, 3, extendPacket2 0x6010bf4⟩,
      ⟨1, 4, extendPacket2 0x60010000⟩,
      ⟨1, 5, extendPacket2 0x23c60000⟩,
      ⟨2, 3, extendPacket2 0x51c0896⟩,
      ⟨2, 4, extendPacket2 0x8880000⟩,
      ⟨2, 5, extendPacket2 0xb8b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110022, extendPacket2 0x210018, extendPacket2 0x14410606⟩,
      ⟨extendPacket2 0xc0026, extendPacket2 0x26001a, extendPacket2 0x5500606⟩,
      ⟨extendPacket2 0x30022, extendPacket2 0x290018, extendPacket2 0x11110000⟩], [
      ⟨0, 1, extendPacket2 0x3520332⟩,
      ⟨0, 2, extendPacket2 0x34c0000⟩,
      ⟨0, 3, extendPacket2 0x6010000⟩,
      ⟨0, 4, extendPacket2 0x40ba⟩,
      ⟨0, 5, extendPacket2 0x34c0000⟩,
      ⟨1, 3, extendPacket2 0x14140502⟩,
      ⟨1, 4, extendPacket2 0x40a4⟩,
      ⟨1, 5, extendPacket2 0x3520000⟩,
      ⟨2, 3, extendPacket2 0x51c0000⟩,
      ⟨2, 5, extendPacket2 0x3030000⟩,
      ⟨3, 5, extendPacket2 0x31d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x12001b, extendPacket2 0x8001d, extendPacket2 0x44220483⟩,
      ⟨extendPacket2 0xb001f, extendPacket2 0xd001f, extendPacket2 0x44220483⟩], [
      ⟨0, 1, extendPacket2 0x8a64803⟩,
      ⟨0, 2, extendPacket2 0x484c482c⟩,
      ⟨0, 3, extendPacket2 0x5020000⟩,
      ⟨1, 2, extendPacket2 0x6140a4⟩,
      ⟨1, 3, extendPacket2 0x502⟩,
      ⟨2, 3, extendPacket2 0x5020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x220009, extendPacket2 0x180015, extendPacket2 0x6062a80⟩,
      ⟨extendPacket2 0x260008, extendPacket2 0x1a0024, extendPacket2 0x6062a80⟩], [
      ⟨0, 1, extendPacket2 0x3522094⟩,
      ⟨0, 2, extendPacket2 0x888⟩,
      ⟨0, 3, extendPacket2 0x51c⟩,
      ⟨0, 4, extendPacket2 0x40da4388⟩,
      ⟨0, 5, extendPacket2 0x62e⟩,
      ⟨1, 3, extendPacket2 0x5020000⟩,
      ⟨1, 4, extendPacket2 0x40c46001⟩,
      ⟨1, 5, extendPacket2 0x20a5⟩,
      ⟨2, 4, extendPacket2 0x888⟩,
      ⟨2, 5, extendPacket2 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 340 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 340 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340

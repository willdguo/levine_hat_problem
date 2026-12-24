import Levine.ChartWalshData.SignedPivot4_4699Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4699 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4699 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4699 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x3100310031003100f7001600b100e1, 0x4e004e004e004e00b900c800de008e], 6, ![
    ⟨extendPacket1 0xc200c200c200c200e200a900ea00c2, extendPacket1 0x364236423642364237026f9148823642⟩,
    ⟨extendPacket1 0xf400f400f400f40011007a00d400d4, extendPacket1 0x290829082908290855410c9228482848⟩,
    ⟨extendPacket1 0x1100110011001100a00088001900a8, extendPacket1 0x554155415541554145443b842ac13ac4⟩,
    ⟨extendPacket1 0x8000800080008000d4002000a80031, extendPacket1 0x4404440444044404284801403ac45401⟩,
    ⟨extendPacket1 0x480048004800480068004800480060, extendPacket1 0x6ba06ba06ba06ba06ae06ba06ba01560⟩,
    ⟨extendPacket1 0xb000b000b000b0009000f4009000b8, extendPacket1 0x45504550455045504410290844103ad0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110011001100110011007a00190016, extendPacket1 0x40004000400040002000200040003, extendPacket1 0x144114411441144114410c120a410a0a⟩,
      ⟨extendPacket1 0x4200420042004200a000210027000a, extendPacket1 0x90009000900090004000500070015, extendPacket1 0x600660066006600644444411480308a2⟩,
      ⟨extendPacket1 0x91009100910091002700480042001c, extendPacket1 0xc000c000c000c000b001000090016, extendPacket1 0x114411441144114448034b00424202a8⟩,
      ⟨extendPacket1 0x48004800480048002a001300190016, extendPacket1 0x100010001000100015001700040003, extendPacket1 0x61806180618061801806030300000000⟩,
      ⟨extendPacket1 0x1b001b001b001b0011007a00190016, extendPacket1 0x1d001d001d001d0002000200040003, extendPacket1 0x4830483048304830000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x214021402140214077430f7748f7007e⟩,
      ⟨0, 2, extendPacket1 0x601f601f601f601f157e476a42170282⟩,
      ⟨0, 3, extendPacket1 0x346d346d346d346d0107000040320000⟩,
      ⟨0, 4, extendPacket1 0x58e058e058e058e1003481d00002276⟩,
      ⟨1, 2, extendPacket1 0x21402140214021404132001300a70888⟩,
      ⟨1, 3, extendPacket1 0x6837000000000000⟩,
      ⟨1, 4, extendPacket1 0x2113211321132113034800130000287c⟩,
      ⟨2, 3, extendPacket1 0x40354035403540350942000002680000⟩,
      ⟨2, 4, extendPacket1 0x40954095409540950107000000000000⟩,
      ⟨3, 4, extendPacket1 0x1990199019901990845000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699

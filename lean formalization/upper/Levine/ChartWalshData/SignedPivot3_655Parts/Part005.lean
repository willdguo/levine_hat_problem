import Levine.ChartWalshData.SignedPivot3_655Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x77001700130076, 0x39003b0055005b], 5, ![
    ⟨extendPacket1 0x42001100110031, extendPacket1 0x6002554155415421⟩,
    ⟨extendPacket1 0x11003a00080042, extendPacket1 0x554118927f806002⟩,
    ⟨extendPacket1 0x68006800160068, extendPacket1 0x788478841e0a7884⟩,
    ⟨extendPacket1 0x74002800200074, extendPacket1 0x7f687ee001607f68⟩,
    ⟨extendPacket1 0x58005c00440050, extendPacket1 0x79f001887e1c0670⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11001100080007, extendPacket1 0x200010002000b, extendPacket1 0x144141410780004b⟩,
      ⟨extendPacket1 0x2a001200070009, extendPacket1 0x5000a00050015, extendPacket1 0x1806606003030055⟩,
      ⟨extendPacket1 0x1c0003000f000e, extendPacket1 0xc000b0007001e, extendPacket1 0x4c800330483001e⟩,
      ⟨extendPacket1 0xd000e00080007, extendPacket1 0xe00160002000b, extendPacket1 0x2d211200000000⟩,
      ⟨extendPacket1 0x1a001100080007, extendPacket1 0x1100010002000b, extendPacket1 0x8a2000000000000⟩], [
      ⟨0, 1, extendPacket1 0x50df01a1400f⟩,
      ⟨0, 2, extendPacket1 0x5096000007a05837⟩,
      ⟨0, 3, extendPacket1 0x506300001859⟩,
      ⟨0, 4, extendPacket1 0x4027118000004057⟩,
      ⟨1, 2, extendPacket1 0x5c1700120286400f⟩,
      ⟨1, 3, extendPacket1 0xc2d109b00000061⟩,
      ⟨1, 4, extendPacket1 0x4046119200004036⟩,
      ⟨2, 3, extendPacket1 0xf5208a0000106c⟩,
      ⟨2, 4, extendPacket1 0x888218300000000⟩,
      ⟨3, 4, extendPacket1 0x61000000000058⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb001f0011001b, extendPacket1 0x13001700010007, extendPacket1 0x4803300314414803⟩,
      ⟨extendPacket1 0x53002b00190073, extendPacket1 0x3000300030003, extendPacket1 0x300348030a413003⟩,
      ⟨extendPacket1 0x68006800280068, extendPacket1 0x40004000a0004, extendPacket1 0x7800780052807800⟩,
      ⟨extendPacket1 0xb001f0027001b, extendPacket1 0x130017000d0007, extendPacket1 0x48030000⟩,
      ⟨extendPacket1 0xb001f002f001b, extendPacket1 0x130017000f0007, extendPacket1 0x4830000⟩], [
      ⟨0, 1, extendPacket1 0x605849a454e4700c⟩,
      ⟨0, 2, extendPacket1 0x7800718146841801⟩,
      ⟨0, 3, extendPacket1 0x61000014000000⟩,
      ⟨0, 4, extendPacket1 0x4027102700000000⟩,
      ⟨1, 2, extendPacket1 0x388b08862802⟩,
      ⟨1, 3, extendPacket1 0x82400000a000000⟩,
      ⟨1, 4, extendPacket1 0x102501a700000000⟩,
      ⟨2, 4, extendPacket1 0x1801218300000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 655 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 655 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 655 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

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

end Levine.ChartWalshPrice.SignedPivot3_655

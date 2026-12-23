import Levine.ChartWalshData.SignedPivot3_558Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x14001400110036, 0xa000a000a000a], 5, ![
    ⟨extendPacket2 0x21002100440065, extendPacket2 0x541154115a580e49⟩,
    ⟨extendPacket2 0x6a006a006a006a, extendPacket2 0x3a823a823a823a82⟩,
    ⟨extendPacket2 0x20002000110054, extendPacket2 0x144014455415a4c⟩,
    ⟨extendPacket2 0x74007400200030, extendPacket2 0x5b085b0801440150⟩,
    ⟨extendPacket2 0x40004000400040, extendPacket2 0x2220222022202220⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2100210011000f, extendPacket2 0x1000100040003, extendPacket2 0x44114411550010c2⟩,
      ⟨extendPacket2 0x10001000e002a, extendPacket2 0x50005000b0012, extendPacket2 0x50055005018608a2⟩,
      ⟨extendPacket2 0x1f001f00310014, extendPacket2 0xf000f000c0014, extendPacket2 0x483048350051860⟩,
      ⟨extendPacket2 0x2a002a001f000f, extendPacket2 0x120012000f0003, extendPacket2 0x8a208a204830000⟩,
      ⟨extendPacket2 0xb000b0011000f, extendPacket2 0x13001300040003, extendPacket2 0x33003300000000⟩,
      ⟨extendPacket2 0xa000a0011000f, extendPacket2 0x16001600040003, extendPacket2 0x1806180600000000⟩], [
      ⟨0, 1, extendPacket2 0x54905490000018d6⟩,
      ⟨0, 2, extendPacket2 0x4504450404010852⟩,
      ⟨0, 3, extendPacket2 0x727072751070000⟩,
      ⟨0, 4, extendPacket2 0x23b023b00000058⟩,
      ⟨1, 2, extendPacket2 0x984098405cb1221⟩,
      ⟨1, 3, extendPacket2 0x41874187004d0000⟩,
      ⟨1, 4, extendPacket2 0x18831883000012a3⟩,
      ⟨2, 3, extendPacket2 0x5040000⟩,
      ⟨2, 4, extendPacket2 0x10c010c0000022a⟩,
      ⟨3, 4, extendPacket2 0x906090600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 558 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 558 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 558 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558

import Levine.ChartWalshData.SignedPivot3_993Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 4 0

def packet2 : Section.Packet :=
  ⟨4, masks 7 4 [0x11001100110011001100110011007200520021001400730043001100110011, 0x1a001a001a001a001a001a001a004800480058004800340014004400340052], 5, ![
    ⟨extendPacket2 0x2400240024002400240024002400310059004a004900410041006600420024, extendPacket2 0x7d387d387d387d387d387d387d38500132a5018232b14d314d31033a7e027d38⟩,
    ⟨extendPacket2 0x4a004a004a004a004a004a004a005c005c0054004a00080008000800080008, extendPacket2 0x1820182018201820182018201821f881f88600801827f807f807f807f807f80⟩,
    ⟨extendPacket2 0x39003900390039003900390039004a004a0048006800420034003100310051, extendPacket2 0x2f812f812f812f812f812f812f810182018267e462a47e027d2c500150014d25⟩,
    ⟨extendPacket2 0x20002000200020002000200020006800200039002000300020002000240020, extendPacket2 0x54005400540054005400540054062a405402f8105400554054005407d380540⟩,
    ⟨extendPacket2 0x60006000600060006000600060005800780050005c00540042004400400042, extendPacket2 0x1d241d241d241d241d241d241d2467f062b018701f8860087e02601c18647e02⟩], [
    ⟨16, [
      ⟨extendPacket2 0x4000400040004000400040004000500050002000300080008000800020008, extendPacket2 0x9000900090009000900090009000b00030005000300020002000200110002, extendPacket2 0x78007800780078007800780078002d002d0066111133003300330000663300⟩,
      ⟨extendPacket2 0xe000e000e000e000e000e000e0004000100040001000300030013000a0013, extendPacket2 0x13001300130013001300130013001200190012000d00050011001500130014, extendPacket2 0x1e001e001e001e001e001e001e007800550078111133003300330000663300⟩,
      ⟨extendPacket2 0xa000a000a000a000a000a000a000100040006000300080008000800020008, extendPacket2 0x1a001a001a001a001a001a001a0019001a0017000300020002000200110002, extendPacket2 0x6600660066006600660066006600550078001e000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x51a051a051a051a051a051a051a408b00af208a13f5350a3502334505023660⟩,
      ⟨0, 2, extendPacket2 0x3c82059001107800000028c00003000⟩,
      ⟨0, 3, extendPacket2 0x95a095a095a095a095a095a095a00aa01e50000109700000000000007800000⟩,
      ⟨0, 4, extendPacket2 0x203d203d203d203d203d203d203d1059103d00b301e000000780034000003780⟩,
      ⟨1, 2, extendPacket2 0x780206d01e0360d0000714200000362⟩,
      ⟨1, 3, extendPacket2 0x4ce04ce04ce04ce04ce04ce04ce410f014a6086058d00000000000006240000⟩,
      ⟨1, 4, extendPacket2 0x1e001e001e001e001e001e001e0105910380000064500003645600100440649⟩,
      ⟨2, 3, extendPacket2 0x88e088e088e088e088e088e088e000005996810000000000000000000000000⟩,
      ⟨2, 4, extendPacket2 0x208a208a208a208a208a208a208a0000000008f610a300000000500a00000000⟩,
      ⟨3, 4, extendPacket2 0x14f014f014f014f014f014f014f017e00000000000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 993 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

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

end Levine.ChartWalshPrice.SignedPivot3_993

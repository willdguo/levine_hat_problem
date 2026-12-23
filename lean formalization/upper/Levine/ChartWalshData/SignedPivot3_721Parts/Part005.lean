import Levine.ChartWalshData.SignedPivot3_721Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x56000600050003, 0x90059005b0058], 5, ![
    ⟨extendPacket1 0x62005600650073, extendPacket1 0x6d02140a26493843⟩,
    ⟨extendPacket1 0x59001100620074, extendPacket1 0x20c155416d027308⟩,
    ⟨extendPacket1 0x20002000200020, extendPacket1 0x164016401640164⟩,
    ⟨extendPacket1 0x34007000700070, extendPacket1 0x79080b700b700b70⟩,
    ⟨extendPacket1 0x70004800480048, extendPacket1 0xb70758075807580⟩], [
    ⟨16, [
      ⟨extendPacket1 0x59000f00070007, extendPacket1 0x2001300030003, extendPacket1 0x20c10483004b004b⟩,
      ⟨extendPacket1 0x42001800450003, extendPacket1 0x5001c00050009, extendPacket1 0x660780002d0033⟩,
      ⟨extendPacket1 0x12004e00420004, extendPacket1 0x11001d0006000a, extendPacket1 0x2222018600660078⟩,
      ⟨extendPacket1 0x9000900070007, extendPacket1 0x16001e00030003, extendPacket1 0x285028500000000⟩], [
      ⟨0, 1, extendPacket1 0x21400543019f019f⟩,
      ⟨0, 2, extendPacket1 0x203f04d6057d01a8⟩,
      ⟨0, 3, extendPacket1 0x483000010df⟩,
      ⟨0, 4, extendPacket1 0x222f000000000000⟩,
      ⟨1, 2, extendPacket1 0x21f5019504b70000⟩,
      ⟨1, 3, extendPacket1 0x385000010bd⟩,
      ⟨1, 4, extendPacket1 0x2a5000000000000⟩,
      ⟨2, 4, extendPacket1 0x22401a100000000⟩,
      ⟨3, 4, extendPacket1 0x1a100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1b00060015004f, extendPacket1 0x7000d00090013, extendPacket1 0xc210606240904c8⟩,
      ⟨extendPacket1 0x4b00410012001c, extendPacket1 0x13000e000a0016, extendPacket1 0x330505244204c8⟩,
      ⟨extendPacket1 0x500017004f004f, extendPacket1 0x14000f00130013, extendPacket1 0xa140303004b0000⟩,
      ⟨extendPacket1 0x600060015004f, extendPacket1 0x1d000d00090013, extendPacket1 0x606000000000000⟩], [
      ⟨0, 1, extendPacket1 0xd060543259f019c⟩,
      ⟨0, 2, extendPacket1 0x82e005501a21140⟩,
      ⟨0, 3, extendPacket1 0x402000004eb0000⟩,
      ⟨0, 4, extendPacket1 0xe3c000000090480⟩,
      ⟨1, 2, extendPacket1 0x14b003400001089⟩,
      ⟨1, 3, extendPacket1 0x22404830000⟩,
      ⟨1, 4, extendPacket1 0x55000008120000⟩,
      ⟨2, 3, extendPacket1 0x34000000000000⟩,
      ⟨2, 4, extendPacket1 0x87b000000610480⟩,
      ⟨3, 4, extendPacket1 0x224000008260000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 721 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 721 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 721 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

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

end Levine.ChartWalshPrice.SignedPivot3_721

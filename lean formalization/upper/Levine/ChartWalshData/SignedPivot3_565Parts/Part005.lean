import Levine.ChartWalshData.SignedPivot3_565Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x36005e00230078], 6, ![
    ⟨extendPacket2 0x65001900210019, extendPacket2 0x8492ac154112ac1⟩,
    ⟨extendPacket2 0x62006200440062, extendPacket2 0x430243025c584302⟩,
    ⟨extendPacket2 0x8007c0008007c, extendPacket2 0x7f8022887f802288⟩,
    ⟨extendPacket2 0x54002000100028, extendPacket2 0x5c4c014400147ec4⟩,
    ⟨extendPacket2 0x30003800620030, extendPacket2 0x1507ed043020150⟩,
    ⟨extendPacket2 0x40004800400048, extendPacket2 0x24205ba024205ba0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31004200210019, extendPacket2 0x9000a00010001, extendPacket2 0x50054242441120c1⟩,
      ⟨extendPacket2 0x900450018001e, extendPacket2 0x1d000d000c0006, extendPacket2 0x89109094c80208a⟩,
      ⟨extendPacket2 0xe0018001f0007, extendPacket2 0x1e0018001f0007, extendPacket2 0x1e4b001089004b⟩,
      ⟨extendPacket2 0x2a000100040019, extendPacket2 0x26001900220001, extendPacket2 0x8a2005518180000⟩,
      ⟨extendPacket2 0x14000600210019, extendPacket2 0x28001e00010001, extendPacket2 0x5028001e00000000⟩], [
      ⟨0, 1, extendPacket2 0x499c00ec001d2277⟩,
      ⟨0, 2, extendPacket2 0x1cfd08dd54ab228f⟩,
      ⟨0, 3, extendPacket2 0x4a4012654ab0000⟩,
      ⟨0, 4, extendPacket2 0x91708dd143d0000⟩,
      ⟨0, 5, extendPacket2 0x10940000⟩,
      ⟨1, 2, extendPacket2 0x45b0019f088842a4⟩,
      ⟨1, 3, extendPacket2 0x4086005508880000⟩,
      ⟨1, 4, extendPacket2 0x192437a001d0000⟩,
      ⟨1, 5, extendPacket2 0x4422000008880000⟩,
      ⟨2, 3, extendPacket2 0x4ca7005500004073⟩,
      ⟨2, 4, extendPacket2 0x1c700b904a90000⟩,
      ⟨2, 5, extendPacket2 0x1ca5000000000000⟩,
      ⟨3, 4, extendPacket2 0xd000000000000⟩,
      ⟨3, 5, extendPacket2 0x4a9000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x15001900140031, extendPacket2 0x310001002a0009, extendPacket2 0x52820c148485005⟩,
      ⟨extendPacket2 0x12001e001c001f, extendPacket2 0x320006002e001f, extendPacket2 0x4422208a04c83003⟩,
      ⟨extendPacket2 0x1d0007000b0002, extendPacket2 0x3500070035002a, extendPacket2 0x5028004b4c806006⟩,
      ⟨extendPacket2 0x1a001900140031, extendPacket2 0x360001002a0009, extendPacket2 0x1122000000000000⟩], [
      ⟨0, 1, extendPacket2 0x499c22774422022f⟩,
      ⟨0, 2, extendPacket2 0x1420229b499c2277⟩,
      ⟨0, 3, extendPacket2 0x44224026⟩,
      ⟨0, 4, extendPacket2 0x4114228f⟩,
      ⟨0, 5, extendPacket2 0x2058⟩,
      ⟨1, 2, extendPacket2 0x1d3703a408dd0282⟩,
      ⟨1, 3, extendPacket2 0x411900000c211024⟩,
      ⟨1, 4, extendPacket2 0x895022f⟩,
      ⟨1, 5, extendPacket2 0x408b⟩,
      ⟨2, 3, extendPacket2 0x4119017304a91071⟩,
      ⟨2, 4, extendPacket2 0x4a90000⟩,
      ⟨3, 4, extendPacket2 0x1089⟩,
      ⟨3, 5, extendPacket2 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf001f0008001b, extendPacket2 0x7001f0004002b, extendPacket2 0x4b10c24b000483⟩,
      ⟨extendPacket2 0x1002a0007001c, extendPacket2 0x1900220013002c, extendPacket2 0x5508a24b000780⟩,
      ⟨extendPacket2 0x6000a00080003, extendPacket2 0x1a002a00040033, extendPacket2 0x1e186000000303⟩], [
      ⟨0, 1, extendPacket2 0x94f437a442203b0⟩,
      ⟨0, 2, extendPacket2 0x91702824e280282⟩,
      ⟨0, 3, extendPacket2 0x8dd0a0a0000062b⟩,
      ⟨0, 4, extendPacket2 0x8dd526c4114022f⟩,
      ⟨0, 5, extendPacket2 0x34800000000⟩,
      ⟨1, 2, extendPacket2 0x91702820f214114⟩,
      ⟨1, 3, extendPacket2 0x19f023b00000563⟩,
      ⟨1, 4, extendPacket2 0x192026e08950167⟩,
      ⟨1, 5, extendPacket2 0x28200000000⟩,
      ⟨2, 3, extendPacket2 0x91a000000004422⟩,
      ⟨2, 4, extendPacket2 0x942106503000000⟩,
      ⟨3, 5, extendPacket2 0xb900000000⟩,
      ⟨4, 5, extendPacket2 0x108900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x130014000f0018, extendPacket2 0x2b002c00170018, extendPacket2 0x3035028004b1e00⟩,
      ⟨extendPacket2 0x1c000d00170006, extendPacket2 0x2c002d001b001e, extendPacket2 0x7805028004b1e00⟩,
      ⟨extendPacket2 0x1b0014000f0018, extendPacket2 0x2f002c00170018, extendPacket2 0x483000000000000⟩], [
      ⟨0, 1, extendPacket2 0xb9803a400000888⟩,
      ⟨0, 2, extendPacket2 0x4a9026e41090870⟩,
      ⟨0, 3, extendPacket2 0x4a90000⟩,
      ⟨0, 4, extendPacket2 0x500245a00000⟩,
      ⟨0, 5, extendPacket2 0x12600000000⟩,
      ⟨1, 2, extendPacket2 0x4fb703a4004842a4⟩,
      ⟨1, 3, extendPacket2 0x4119000000481420⟩,
      ⟨2, 3, extendPacket2 0x41190173052b5453⟩,
      ⟨2, 4, extendPacket2 0x44220000⟩,
      ⟨3, 4, extendPacket2 0x1820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x70012000c0001, extendPacket2 0x3003200260019, extendPacket2 0x4b00066003300505⟩,
      ⟨extendPacket2 0x8000c00030005, extendPacket2 0x400340031002d, extendPacket2 0x4b00066003300505⟩], [
      ⟨0, 1, extendPacket2 0x4a8c000004b40348⟩,
      ⟨0, 2, extendPacket2 0x91a000027140055⟩,
      ⟨0, 4, extendPacket2 0x4b4022f⟩,
      ⟨0, 5, extendPacket2 0x20a0031d⟩,
      ⟨1, 2, extendPacket2 0x31003a403004114⟩,
      ⟨1, 3, extendPacket2 0x4119000000000000⟩,
      ⟨1, 4, extendPacket2 0x44500000348⟩,
      ⟨1, 5, extendPacket2 0xb90c21031d⟩,
      ⟨2, 3, extendPacket2 0x4119000000004477⟩,
      ⟨2, 4, extendPacket2 0x44503000000⟩,
      ⟨2, 5, extendPacket2 0x1260c210000⟩,
      ⟨3, 4, extendPacket2 0x404⟩,
      ⟨3, 5, extendPacket2 0x404⟩,
      ⟨4, 5, extendPacket2 0x4a90000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 565 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 565 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 565 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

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

end Levine.ChartWalshPrice.SignedPivot3_565

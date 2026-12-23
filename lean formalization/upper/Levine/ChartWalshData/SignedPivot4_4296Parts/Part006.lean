import Levine.ChartWalshData.SignedPivot4_4296Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4296 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4296 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4296 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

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

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x7700b1], 7, ![
    ⟨extendPacket3 0x1100a2, extendPacket3 0x55417742⟩,
    ⟨extendPacket3 0xa20094, extendPacket3 0x77426808⟩,
    ⟨extendPacket3 0x80008, extendPacket3 0x7f807f80⟩,
    ⟨extendPacket3 0x600011, extendPacket3 0x5045541⟩,
    ⟨extendPacket3 0x940040, extendPacket3 0x68080444⟩,
    ⟨extendPacket3 0x500070, extendPacket3 0x4500510⟩,
    ⟨extendPacket3 0xe000e0, extendPacket3 0x15601560⟩], [
    ⟨16, [
      ⟨extendPacket3 0x110011, extendPacket3 0x10008, extendPacket3 0x41414141⟩,
      ⟨extendPacket3 0x80019, extendPacket3 0x4000c, extendPacket3 0x78000a41⟩,
      ⟨extendPacket3 0x7100c5, extendPacket3 0x9001a, extendPacket3 0x50050909⟩,
      ⟨extendPacket3 0xc200cd, extendPacket3 0xa001e, extendPacket3 0x60064209⟩,
      ⟨extendPacket3 0xca0011, extendPacket3 0xe0008, extendPacket3 0x9420000⟩], [
      ⟨0, 1, extendPacket3 0x40f84a81⟩,
      ⟨0, 2, extendPacket3 0x55384864⟩,
      ⟨0, 3, extendPacket3 0x14670000⟩,
      ⟨0, 4, extendPacket3 0x6330⟩,
      ⟨1, 2, extendPacket3 0x2802093b⟩,
      ⟨1, 3, extendPacket3 0x23dc0000⟩,
      ⟨1, 4, extendPacket3 0x2802⟩,
      ⟨2, 3, extendPacket3 0xa0a0000⟩,
      ⟨2, 5, extendPacket3 0x5630000⟩,
      ⟨3, 5, extendPacket3 0x5630000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4100c3, extendPacket3 0x210029, extendPacket3 0x11112211⟩,
      ⟨extendPacket3 0xcc00cb, extendPacket3 0x34002d, extendPacket3 0x1984803⟩,
      ⟨extendPacket3 0x60006, extendPacket3 0x3a0033, extendPacket3 0x18060a14⟩,
      ⟨extendPacket3 0x17000e, extendPacket3 0x3b0037, extendPacket3 0x48036006⟩,
      ⟨extendPacket3 0xe00c3, extendPacket3 0x3e0029, extendPacket3 0x408c0000⟩], [
      ⟨0, 1, extendPacket3 0x10a34b32⟩,
      ⟨0, 2, extendPacket3 0x48700c58⟩,
      ⟨0, 3, extendPacket3 0x15b343ba⟩,
      ⟨0, 4, extendPacket3 0x117743ba⟩,
      ⟨0, 5, extendPacket3 0x5100504⟩,
      ⟨1, 2, extendPacket3 0x8882802⟩,
      ⟨1, 3, extendPacket3 0x2f12802⟩,
      ⟨1, 4, extendPacket3 0x8882802⟩,
      ⟨1, 5, extendPacket3 0x1b3⟩,
      ⟨2, 3, extendPacket3 0xbad0067⟩,
      ⟨2, 4, extendPacket3 0x504⟩,
      ⟨2, 5, extendPacket3 0x730000⟩,
      ⟨3, 4, extendPacket3 0x8880000⟩,
      ⟨3, 5, extendPacket3 0x56301d4⟩,
      ⟨4, 5, extendPacket3 0x7304d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xfc0051, extendPacket3 0x1c0018, extendPacket3 0x120c5005⟩,
      ⟨extendPacket3 0x210061, extendPacket3 0x290028, extendPacket3 0x50055050⟩,
      ⟨extendPacket3 0x290017, extendPacket3 0x2d003b, extendPacket3 0x22110a41⟩,
      ⟨extendPacket3 0xc40029, extendPacket3 0x30003c, extendPacket3 0x60180a14⟩], [
      ⟨0, 1, extendPacket3 0x220862e4⟩,
      ⟨0, 2, extendPacket3 0x1d3b2b54⟩,
      ⟨0, 3, extendPacket3 0x412c6001⟩,
      ⟨0, 4, extendPacket3 0x58a054f8⟩,
      ⟨0, 5, extendPacket3 0x141457c9⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 3, extendPacket3 0x20f96001⟩,
      ⟨1, 4, extendPacket3 0x2f10000⟩,
      ⟨1, 5, extendPacket3 0x3250000⟩,
      ⟨2, 3, extendPacket3 0x92f0000⟩,
      ⟨2, 4, extendPacket3 0x212d0067⟩,
      ⟨2, 5, extendPacket3 0xc3f0331⟩,
      ⟨3, 4, extendPacket3 0x92f0000⟩,
      ⟨3, 5, extendPacket3 0x1d40067⟩,
      ⟨4, 5, extendPacket3 0x8fb04b7⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x190008, extendPacket3 0x50004, extendPacket3 0x2a807800⟩,
      ⟨extendPacket3 0x270027, extendPacket3 0x13000b, extendPacket3 0xa0a4803⟩,
      ⟨extendPacket3 0x2f002f, extendPacket3 0x17000f, extendPacket3 0x208a3003⟩], [
      ⟨0, 1, extendPacket3 0x58a0⟩,
      ⟨0, 2, extendPacket3 0x6066⟩,
      ⟨0, 3, extendPacket3 0x5028⟩,
      ⟨1, 2, extendPacket3 0x2822802⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x2a800000⟩,
      ⟨2, 3, extendPacket3 0x67⟩,
      ⟨2, 4, extendPacket3 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f001f, extendPacket3 0x3f003f, extendPacket3 0x4b004b⟩,
      ⟨extendPacket3 0xc700c7, extendPacket3 0x53004b, extendPacket3 0x4b004b⟩], [
      ⟨0, 1, extendPacket3 0x29b1⟩,
      ⟨0, 2, extendPacket3 0x5632d06⟩,
      ⟨0, 3, extendPacket3 0x730000⟩,
      ⟨0, 4, extendPacket3 0x1d4245a⟩,
      ⟨0, 5, extendPacket3 0x563208a⟩,
      ⟨0, 6, extendPacket3 0x415f6357⟩,
      ⟨1, 2, extendPacket3 0x28022139⟩,
      ⟨1, 3, extendPacket3 0x2820000⟩,
      ⟨1, 4, extendPacket3 0x2871208a⟩,
      ⟨1, 5, extendPacket3 0x1a7208a⟩,
      ⟨1, 6, extendPacket3 0x408b208a⟩,
      ⟨2, 3, extendPacket3 0xa0a0067⟩,
      ⟨2, 4, extendPacket3 0x212d0563⟩,
      ⟨2, 5, extendPacket3 0xc4c0000⟩,
      ⟨2, 6, extendPacket3 0x95c0356⟩,
      ⟨3, 4, extendPacket3 0x88801b3⟩,
      ⟨3, 5, extendPacket3 0x67⟩,
      ⟨3, 6, extendPacket3 0x408b⟩,
      ⟨4, 5, extendPacket3 0x8880000⟩,
      ⟨4, 6, extendPacket3 0x8880000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296

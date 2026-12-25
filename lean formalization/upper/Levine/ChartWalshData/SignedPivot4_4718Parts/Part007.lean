import Levine.ChartWalshData.SignedPivot4_4718Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4718 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4718 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4718 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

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

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xcc00cc009200c2], 7, ![
    ⟨extendPacket2 0x31003100b10031, extendPacket2 0x5401540110055401⟩,
    ⟨extendPacket2 0xe200e200b400f4, extendPacket2 0x352235223d282b28⟩,
    ⟨extendPacket2 0xb400b400480008, extendPacket2 0x3d283d2869807f80⟩,
    ⟨extendPacket2 0xc000c000e200c0, extendPacket2 0x5204520435225204⟩,
    ⟨extendPacket2 0x20002000200020, extendPacket2 0x140014001400140⟩,
    ⟨extendPacket2 0x480048004000a2, extendPacket2 0x6980698016002322⟩,
    ⟨extendPacket2 0xd000d0009000d0, extendPacket2 0x5210521044105210⟩], [
    ⟨16, [
      ⟨extendPacket2 0x76007600130028, extendPacket2 0x16001600290014, extendPacket2 0x942094221212a80⟩,
      ⟨extendPacket2 0x9b009b00240019, extendPacket2 0x23002300420015, extendPacket2 0x8a208a2282820c1⟩,
      ⟨extendPacket2 0x21002100b000a2, extendPacket2 0x49004900500020, extendPacket2 0x5005500505502222⟩,
      ⟨extendPacket2 0x46004600040076, extendPacket2 0x4e004e00520032, extendPacket2 0x1e001e00780942⟩,
      ⟨extendPacket2 0x120012001a0024, extendPacket2 0x520052005c0042, extendPacket2 0x4422442208a22828⟩,
      ⟨extendPacket2 0x10001001f0015, extendPacket2 0x590059005f0043, extendPacket2 0x550055004830909⟩,
      ⟨extendPacket2 0x1d001d00130028, extendPacket2 0x65006500290014, extendPacket2 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket2 0x449e449e32813a09⟩,
      ⟨0, 2, extendPacket2 0x18bd18bd13c11095⟩,
      ⟨0, 3, extendPacket2 0x56955695002a168a⟩,
      ⟨0, 4, extendPacket2 0x51405140120b054b⟩,
      ⟨0, 5, extendPacket2 0x101f101f14110000⟩,
      ⟨0, 6, extendPacket2 0x2140214120b0481⟩,
      ⟨1, 2, extendPacket2 0x88808881cb30942⟩,
      ⟨1, 3, extendPacket2 0x23e023e2fd213c1⟩,
      ⟨1, 4, extendPacket2 0x1e001e01b490354⟩,
      ⟨1, 5, extendPacket2 0x8a208a234b12ab6⟩,
      ⟨1, 6, extendPacket2 0x3f403f4277020a0⟩,
      ⟨2, 3, extendPacket2 0x23e023e00001740⟩,
      ⟨2, 4, extendPacket2 0x94209420000054b⟩,
      ⟨2, 5, extendPacket2 0x8880888415a0000⟩,
      ⟨2, 6, extendPacket2 0x21402140000054b⟩,
      ⟨3, 4, extendPacket2 0x13c113c100000000⟩,
      ⟨4, 5, extendPacket2 0x1ca⟩,
      ⟨4, 6, extendPacket2 0x3de03de00000000⟩,
      ⟨5, 6, extendPacket2 0x1ca01ca54810000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110011001e009b, extendPacket2 0x110011000e0025, extendPacket2 0x41414141208a08a2⟩,
      ⟨extendPacket2 0x2000200910082, extendPacket2 0x1a001a00110030, extendPacket2 0x66006611442222⟩,
      ⟨extendPacket2 0x4800480025001d, extendPacket2 0x20002000130047, extendPacket2 0x618061800c0c5280⟩,
      ⟨extendPacket2 0x1e001e00760018, extendPacket2 0x260026001a004c, extendPacket2 0x208a208a09427800⟩,
      ⟨extendPacket2 0xd000d0008009b, extendPacket2 0x2d002d00240025, extendPacket2 0x2d002d34800000⟩], [
      ⟨0, 1, extendPacket2 0x1e001e01c9c4e02⟩,
      ⟨0, 2, extendPacket2 0x101f101f00000000⟩,
      ⟨0, 3, extendPacket2 0x101f101f00005000⟩,
      ⟨0, 4, extendPacket2 0x554b554b01ca0000⟩,
      ⟨0, 5, extendPacket2 0x554b554b0000002a⟩,
      ⟨1, 2, extendPacket2 0x216a216a15db2695⟩,
      ⟨1, 3, extendPacket2 0x415f415f29c82802⟩,
      ⟨1, 4, extendPacket2 0x5eb05eb15db2214⟩,
      ⟨1, 5, extendPacket2 0x449e449e35512214⟩,
      ⟨1, 6, extendPacket2 0x3bc3⟩,
      ⟨2, 3, extendPacket2 0x101f101f01ca0000⟩,
      ⟨2, 5, extendPacket2 0x1e001e001ca08a2⟩,
      ⟨2, 6, extendPacket2 0x1ca⟩,
      ⟨3, 4, extendPacket2 0x11d511d501ca0000⟩,
      ⟨3, 5, extendPacket2 0x101f101f00000000⟩,
      ⟨4, 5, extendPacket2 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x22002200bc002c, extendPacket2 0xa000a00260046, extendPacket2 0x2222222202a80618⟩,
      ⟨extendPacket2 0x13001300a20021, extendPacket2 0xb000b00280049, extendPacket2 0x2222222222221414⟩,
      ⟨extendPacket2 0x22002200160029, extendPacket2 0xa000a002a004d, extendPacket2 0xa0a0a14⟩,
      ⟨extendPacket2 0x22002200280004, extendPacket2 0xa000a00340052, extendPacket2 0x2a801818⟩], [
      ⟨0, 1, extendPacket2 0x702a702a00000a16⟩,
      ⟨0, 2, extendPacket2 0x1414⟩,
      ⟨0, 3, extendPacket2 0x1600160000000000⟩,
      ⟨0, 4, extendPacket2 0x1414⟩,
      ⟨1, 2, extendPacket2 0x29c80c09⟩,
      ⟨1, 3, extendPacket2 0x54815481216a1a83⟩,
      ⟨1, 4, extendPacket2 0x26900888⟩,
      ⟨2, 3, extendPacket2 0x9681414⟩,
      ⟨2, 4, extendPacket2 0x888061f⟩,
      ⟨4, 5, extendPacket2 0x61a0000⟩,
      ⟨4, 6, extendPacket2 0x29e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1c001c00050008, extendPacket2 0x3c003c00030004, extendPacket2 0x2a802a82d002a80⟩,
      ⟨extendPacket2 0x2d002d00480014, extendPacket2 0x3d003d0004001a, extendPacket2 0x2a802a861802828⟩,
      ⟨extendPacket2 0x1c001c001b001c, extendPacket2 0x3c003c000d001e, extendPacket2 0x4c8002a8⟩], [
      ⟨0, 1, extendPacket2 0x5140514021401414⟩,
      ⟨0, 2, extendPacket2 0x2a002a40900000⟩,
      ⟨0, 3, extendPacket2 0x1600160000000000⟩,
      ⟨0, 5, extendPacket2 0x1ca01ca00000000⟩,
      ⟨1, 2, extendPacket2 0x2e322ca9⟩,
      ⟨1, 3, extendPacket2 0x5481548107d03bc3⟩,
      ⟨1, 4, extendPacket2 0x2802⟩,
      ⟨2, 3, extendPacket2 0x49f801ca⟩,
      ⟨2, 4, extendPacket2 0x29e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f002f000d0005, extendPacket2 0x2700270027000b, extendPacket2 0x300330035005002d⟩,
      ⟨extendPacket2 0x300030021000d, extendPacket2 0x4300430041000f, extendPacket2 0x300330035005002d⟩], [
      ⟨0, 1, extendPacket2 0x50a050a000050354⟩,
      ⟨0, 2, extendPacket2 0x103510350005115f⟩,
      ⟨0, 3, extendPacket2 0x160016000000168a⟩,
      ⟨0, 5, extendPacket2 0x101f101f00050000⟩,
      ⟨0, 6, extendPacket2 0x120b120b00050000⟩,
      ⟨1, 2, extendPacket2 0x280228021411002a⟩,
      ⟨1, 3, extendPacket2 0x5481548100000000⟩,
      ⟨1, 5, extendPacket2 0x2802280214110000⟩,
      ⟨1, 6, extendPacket2 0x208a208a47400000⟩,
      ⟨2, 3, extendPacket2 0x1414⟩,
      ⟨2, 6, extendPacket2 0x47400000⟩,
      ⟨5, 6, extendPacket2 0x54810000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf000f002d0025, extendPacket2 0x3700370037001b, extendPacket2 0x300330035005002d⟩,
      ⟨extendPacket2 0x2300230001002d, extendPacket2 0x5300530051001f, extendPacket2 0x300330035005002d⟩], [
      ⟨0, 1, extendPacket2 0x50a050a000050354⟩,
      ⟨0, 2, extendPacket2 0x103510350005115f⟩,
      ⟨0, 3, extendPacket2 0x160016000000168a⟩,
      ⟨0, 5, extendPacket2 0x101f101f00050000⟩,
      ⟨0, 6, extendPacket2 0x120b120b00050000⟩,
      ⟨1, 2, extendPacket2 0x280228021411002a⟩,
      ⟨1, 3, extendPacket2 0x5481548100000000⟩,
      ⟨1, 5, extendPacket2 0x2802280214110000⟩,
      ⟨1, 6, extendPacket2 0x208a208a47400000⟩,
      ⟨2, 3, extendPacket2 0x1414⟩,
      ⟨2, 6, extendPacket2 0x47400000⟩,
      ⟨5, 6, extendPacket2 0x54810000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718

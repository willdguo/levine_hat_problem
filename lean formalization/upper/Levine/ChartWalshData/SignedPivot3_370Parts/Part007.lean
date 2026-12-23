import Levine.ChartWalshData.SignedPivot3_370Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x32003200630014], 6, ![
    ⟨extendPacket4 0x71007100510061, extendPacket4 0x5005500550615011⟩,
    ⟨extendPacket4 0x34003400740022, extendPacket4 0x780878087d286602⟩,
    ⟨extendPacket4 0x8000800080008, extendPacket4 0x7f807f807f807f80⟩,
    ⟨extendPacket4 0x22002200600060, extendPacket4 0x6602660205440544⟩,
    ⟨extendPacket4 0x70007000220034, extendPacket4 0x550055066027808⟩,
    ⟨extendPacket4 0x40004000700040, extendPacket4 0x520052005500520⟩], [
    ⟨16, [
      ⟨extendPacket4 0x71007100080008, extendPacket4 0x1000100040004, extendPacket4 0x5005500507802a80⟩,
      ⟨extendPacket4 0x22002200130016, extendPacket4 0x8000800190012, extendPacket4 0x6600660003030a0a⟩,
      ⟨extendPacket4 0x2a002a001b001e, extendPacket4 0xc000c001d0016, extendPacket4 0x198019800483208a⟩,
      ⟨extendPacket4 0x70007000080008, extendPacket4 0x10001000040004, extendPacket4 0x550055000000000⟩,
      ⟨extendPacket4 0x1000100080008, extendPacket4 0x11001100040004, extendPacket4 0x55005500000000⟩,
      ⟨extendPacket4 0x12001200080008, extendPacket4 0x38003800040004, extendPacket4 0x2222222200000000⟩,
      ⟨extendPacket4 0x1a001a00080008, extendPacket4 0x3c003c00040004, extendPacket4 0x8a208a200000000⟩], [
      ⟨0, 1, extendPacket4 0x5002500205020000⟩,
      ⟨0, 2, extendPacket4 0x2ab0000⟩,
      ⟨0, 4, extendPacket4 0x55005500000000⟩,
      ⟨1, 2, extendPacket4 0x3003300303370282⟩,
      ⟨1, 3, extendPacket4 0x7800780005020000⟩,
      ⟨1, 4, extendPacket4 0x2802280207802a80⟩,
      ⟨1, 5, extendPacket4 0x2802280200000000⟩,
      ⟨2, 3, extendPacket4 0x2802280202820000⟩,
      ⟨2, 4, extendPacket4 0x780078002820888⟩,
      ⟨2, 5, extendPacket4 0x4b204b200000000⟩,
      ⟨3, 5, extendPacket4 0x780078000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8000800070017, extendPacket4 0x400040013001b, extendPacket4 0x2a802a80004b004b⟩,
      ⟨extendPacket4 0x160016000f001f, extendPacket4 0xa000a0017001f, extendPacket4 0xa0a0a0a004b004b⟩,
      ⟨extendPacket4 0x1e001e00070017, extendPacket4 0xe000e0013001b, extendPacket4 0x208a208a00000000⟩], [
      ⟨0, 1, extendPacket4 0x5280⟩,
      ⟨0, 2, extendPacket4 0x55120b⟩,
      ⟨0, 4, extendPacket4 0x5002⟩,
      ⟨1, 2, extendPacket4 0x8880888061c1d03⟩,
      ⟨1, 3, extendPacket4 0x2a802a8000000780⟩,
      ⟨1, 4, extendPacket4 0x7804a81⟩,
      ⟨2, 3, extendPacket4 0x282028200000660⟩,
      ⟨2, 4, extendPacket4 0x502120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3c003c00030003, extendPacket4 0x6000600310023, extendPacket4 0x780078000330033⟩,
      ⟨extendPacket4 0x130013000b000b, extendPacket4 0x29002900350027, extendPacket4 0x303030300330033⟩,
      ⟨extendPacket4 0x1b001b00030003, extendPacket4 0x2d002d00310023, extendPacket4 0x483048300000000⟩], [
      ⟨0, 1, extendPacket4 0x5002500200000000⟩,
      ⟨0, 2, extendPacket4 0x158b158b00550011⟩,
      ⟨0, 3, extendPacket4 0x5280528000000000⟩,
      ⟨1, 2, extendPacket4 0x3783378306350502⟩,
      ⟨1, 3, extendPacket4 0x7800780000000000⟩,
      ⟨1, 4, extendPacket4 0x7800000⟩,
      ⟨1, 5, extendPacket4 0x780⟩,
      ⟨2, 3, extendPacket4 0x2f822f8200000000⟩,
      ⟨2, 4, extendPacket4 0x5020000⟩,
      ⟨2, 5, extendPacket4 0x780078000550624⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x17001700170002, extendPacket4 0x1b001b003b002a, extendPacket4 0x4b004b004b0066⟩,
      ⟨extendPacket4 0x1f001f001f000a, extendPacket4 0x1f001f003f002e, extendPacket4 0x4b004b004b0066⟩], [
      ⟨0, 1, extendPacket4 0x5002500200000000⟩,
      ⟨0, 2, extendPacket4 0x120b120b00550000⟩,
      ⟨0, 3, extendPacket4 0x5280528000000000⟩,
      ⟨1, 2, extendPacket4 0x120b120b061c0502⟩,
      ⟨1, 3, extendPacket4 0x5280528000000000⟩,
      ⟨1, 4, extendPacket4 0x7800000⟩,
      ⟨1, 5, extendPacket4 0x780⟩,
      ⟨2, 3, extendPacket4 0x502050200000044⟩,
      ⟨2, 4, extendPacket4 0x660066005020000⟩,
      ⟨2, 5, extendPacket4 0x624⟩,
      ⟨3, 4, extendPacket4 0x780078000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x45004500450022, extendPacket4 0x30003000b0002, extendPacket4 0x2805280528056600⟩,
      ⟨extendPacket4 0x900090022002a, extendPacket4 0x15001500100006, extendPacket4 0x285028566001980⟩,
      ⟨extendPacket4 0x67006700700001, extendPacket4 0xb000b00200009, extendPacket4 0xa0a0a0a05500505⟩,
      ⟨extendPacket4 0x6f006f00040009, extendPacket4 0xf000f0022000d, extendPacket4 0x208a208a50500285⟩,
      ⟨extendPacket4 0x45004500250043, extendPacket4 0x3000300030003, extendPacket4 0x9093003⟩,
      ⟨extendPacket4 0x4500450067004b, extendPacket4 0x30003001b0007, extendPacket4 0xa0a4803⟩,
      ⟨extendPacket4 0x450045004a0022, extendPacket4 0x30003001c0002, extendPacket4 0x18060000⟩], [
      ⟨0, 1, extendPacket4 0x500057800242c⟩,
      ⟨0, 2, extendPacket4 0x5000512225bac⟩,
      ⟨0, 3, extendPacket4 0x11150000⟩,
      ⟨0, 4, extendPacket4 0x50005507e0000⟩,
      ⟨0, 5, extendPacket4 0x50020000⟩,
      ⟨1, 2, extendPacket4 0x208a208a0f210282⟩,
      ⟨1, 3, extendPacket4 0x2a802a80299e0780⟩,
      ⟨1, 4, extendPacket4 0x213f0000⟩,
      ⟨1, 5, extendPacket4 0x5570000⟩,
      ⟨2, 3, extendPacket4 0x2820282031e01a4⟩,
      ⟨2, 4, extendPacket4 0x282028205020000⟩,
      ⟨3, 4, extendPacket4 0x550000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4c004c007c0015, extendPacket4 0x16001600060031, extendPacket4 0x2d002d002a82121⟩,
      ⟨extendPacket4 0x7c007c00140014, extendPacket4 0x260026000a0038, extendPacket4 0x2a802a860606060⟩,
      ⟨extendPacket4 0x40004001c0042, extendPacket4 0x320032000e000a, extendPacket4 0x1860186004c84242⟩,
      ⟨extendPacket4 0x44004400420023, extendPacket4 0x1200120018000b, extendPacket4 0x1818181860060303⟩,
      ⟨extendPacket4 0x4c004c00360015, extendPacket4 0x160016001a0031, extendPacket4 0x6060000⟩], [
      ⟨0, 1, extendPacket4 0x41426283⟩,
      ⟨0, 2, extendPacket4 0x362092c⟩,
      ⟨0, 3, extendPacket4 0x408b⟩,
      ⟨0, 4, extendPacket4 0x42204803⟩,
      ⟨0, 5, extendPacket4 0x412f⟩,
      ⟨1, 2, extendPacket4 0x2208220800000000⟩,
      ⟨1, 3, extendPacket4 0x2a802a80007c61e1⟩,
      ⟨1, 4, extendPacket4 0x888088820a30000⟩,
      ⟨1, 5, extendPacket4 0x1089108900000000⟩,
      ⟨2, 3, extendPacket4 0x2d002d0002820000⟩,
      ⟨2, 4, extendPacket4 0xdda0dda061c0000⟩,
      ⟨2, 5, extendPacket4 0xbba0bba00000000⟩,
      ⟨3, 4, extendPacket4 0x7800780000001e0⟩,
      ⟨3, 5, extendPacket4 0x1e0⟩,
      ⟨4, 5, extendPacket4 0x1e001e000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 370 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 370 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370

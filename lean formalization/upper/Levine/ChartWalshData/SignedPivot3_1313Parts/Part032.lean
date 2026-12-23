import Levine.ChartWalshData.SignedPivot3_1313Parts.Part031

namespace Levine.ChartWalshPrice.SignedPivot3_1313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x3c003c002a0016], 6, ![
    ⟨extendPacket4 0x19001900110061, extendPacket4 0x2a812a8155010451⟩,
    ⟨extendPacket4 0x2a002a003c0052, extendPacket4 0x18c218c206883612⟩,
    ⟨extendPacket4 0x3c003c00220008, extendPacket4 0x688068867427f80⟩,
    ⟨extendPacket4 0x68006800680060, extendPacket4 0x2e842e842e845104⟩,
    ⟨extendPacket4 0x70007000780034, extendPacket4 0x515051502ed07908⟩,
    ⟨extendPacket4 0x40004000400040, extendPacket4 0x5020502050205020⟩], [
    ⟨16, [
      ⟨extendPacket4 0xf000f00010008, extendPacket4 0x7000700190004, extendPacket4 0x483048305055500⟩,
      ⟨extendPacket4 0x4d004d00050001, extendPacket4 0xd000d002b0009, extendPacket4 0x285028505055500⟩,
      ⟨extendPacket4 0x2000200010008, extendPacket4 0x2a002a00190004, extendPacket4 0x606060600000000⟩], [
      ⟨0, 1, extendPacket4 0x8f008f0483122c⟩,
      ⟨0, 2, extendPacket4 0xe060e0600004732⟩,
      ⟨0, 3, extendPacket4 0x8f008f05800490⟩,
      ⟨0, 4, extendPacket4 0x1030000⟩,
      ⟨0, 5, extendPacket4 0x282028201030000⟩,
      ⟨1, 2, extendPacket4 0x282028221151131⟩,
      ⟨1, 3, extendPacket4 0x8f008f24951131⟩,
      ⟨1, 4, extendPacket4 0x4830000⟩,
      ⟨1, 5, extendPacket4 0x8f008f04830000⟩,
      ⟨2, 3, extendPacket4 0xc840c8401514120⟩,
      ⟨2, 5, extendPacket4 0x483048300000000⟩,
      ⟨3, 4, extendPacket4 0xce0000⟩,
      ⟨3, 5, extendPacket4 0x8f008f009c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x10001000e0009, extendPacket4 0x190019001e000d, extendPacket4 0x55005501860a41⟩,
      ⟨extendPacket4 0xd000d000a0007, extendPacket4 0x2d002d002c0013, extendPacket4 0x2d002d01860a41⟩,
      ⟨extendPacket4 0xc000c000e0009, extendPacket4 0x340034001e000d, extendPacket4 0x78007800000000⟩], [
      ⟨0, 1, extendPacket4 0x12b012b005800041⟩,
      ⟨0, 2, extendPacket4 0x8f008f00000041⟩,
      ⟨0, 3, extendPacket4 0x5800041⟩,
      ⟨0, 4, extendPacket4 0xdd00dd00000041⟩,
      ⟨0, 5, extendPacket4 0x10bd10bd00000000⟩,
      ⟨1, 2, extendPacket4 0x20161b28⟩,
      ⟨1, 3, extendPacket4 0x12b012b024950000⟩,
      ⟨1, 4, extendPacket4 0x508d508d000013a0⟩,
      ⟨1, 5, extendPacket4 0x5050505000000000⟩,
      ⟨2, 3, extendPacket4 0x8f008f01510a0a⟩,
      ⟨2, 4, extendPacket4 0xdd00dd01031826⟩,
      ⟨2, 5, extendPacket4 0x1030000⟩,
      ⟨3, 4, extendPacket4 0xdd00dd00ce0000⟩,
      ⟨3, 5, extendPacket4 0x10bd10bd009c0000⟩,
      ⟨4, 5, extendPacket4 0x1032103200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1900190011000e, extendPacket4 0x100010001001e, extendPacket4 0x2a802a8055006006⟩,
      ⟨extendPacket4 0x2a002a00440033, extendPacket4 0x2000200120003, extendPacket4 0x10c210c228503003⟩,
      ⟨extendPacket4 0x7000700004003b, extendPacket4 0x10001000320007, extendPacket4 0x5050505060604803⟩,
      ⟨extendPacket4 0xe000e000b003a, extendPacket4 0x1e001e0035000e, extendPacket4 0x6018601804b01806⟩,
      ⟨extendPacket4 0x1600160079000e, extendPacket4 0x600060009001e, extendPacket4 0xa0a0a0a19800000⟩], [
      ⟨0, 1, extendPacket4 0x2a802a8052803024⟩,
      ⟨0, 2, extendPacket4 0x2a802a8016204837⟩,
      ⟨0, 3, extendPacket4 0x208a208a19aa0000⟩,
      ⟨0, 4, extendPacket4 0x208a208a443c0000⟩,
      ⟨0, 5, extendPacket4 0x41200000⟩,
      ⟨1, 2, extendPacket4 0x807080720443037⟩,
      ⟨1, 3, extendPacket4 0x280231a8⟩,
      ⟨1, 4, extendPacket4 0x5050505000522106⟩,
      ⟨1, 5, extendPacket4 0x14a20000⟩,
      ⟨2, 3, extendPacket4 0x888088800004120⟩,
      ⟨2, 4, extendPacket4 0x40bf40bf009c4120⟩,
      ⟨2, 5, extendPacket4 0x31340000⟩,
      ⟨3, 4, extendPacket4 0x4030403008880904⟩,
      ⟨4, 5, extendPacket4 0x520000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x250025002d0021, extendPacket4 0x5000500030021, extendPacket4 0x2409240910894411⟩,
      ⟨extendPacket4 0x3000300330012, extendPacket4 0x33003300050022, extendPacket4 0x3003300330034422⟩,
      ⟨extendPacket4 0x42004200680029, extendPacket4 0xa000a00080025, extendPacket4 0x244224422a800891⟩,
      ⟨extendPacket4 0x5b005b0067001a, extendPacket4 0xb000b000f0026, extendPacket4 0x10c210c20a0a08a2⟩,
      ⟨extendPacket4 0x7e007e002d0021, extendPacket4 0xe000e00030021, extendPacket4 0x208a208a00000000⟩], [
      ⟨0, 1, extendPacket4 0x22d522d510210000⟩,
      ⟨0, 2, extendPacket4 0xc0b0c0b32294ca7⟩,
      ⟨0, 3, extendPacket4 0x8880000⟩,
      ⟨0, 4, extendPacket4 0x2005200500000000⟩,
      ⟨0, 5, extendPacket4 0x2005200500000000⟩,
      ⟨1, 2, extendPacket4 0x68e068e021e1cb6⟩,
      ⟨1, 3, extendPacket4 0x1032103208880000⟩,
      ⟨1, 4, extendPacket4 0x5002500200000000⟩,
      ⟨1, 5, extendPacket4 0x5002500200005280⟩,
      ⟨2, 3, extendPacket4 0xc0b0c0b28020000⟩,
      ⟨2, 5, extendPacket4 0x122c⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x6800680045000f, extendPacket4 0x80008000b0017, extendPacket4 0x2a802a80210c3480⟩,
      ⟨extendPacket4 0x670067004a0006, extendPacket4 0xf000f000c001a, extendPacket4 0xa0a0a0a01861e00⟩,
      ⟨extendPacket4 0x43004300780069, extendPacket4 0x13001300100005, extendPacket4 0x211221122a802a80⟩,
      ⟨extendPacket4 0x4c004c0066000f, extendPacket4 0x14001400160017, extendPacket4 0x19801980a0a0000⟩], [
      ⟨0, 1, extendPacket4 0x2a802a80079e122c⟩,
      ⟨0, 2, extendPacket4 0xa0a0a0a27140c18⟩,
      ⟨0, 3, extendPacket4 0x208a208a009c0490⟩,
      ⟨0, 4, extendPacket4 0x219a219a00000000⟩,
      ⟨1, 2, extendPacket4 0xa0a0a0a06cf0b95⟩,
      ⟨1, 3, extendPacket4 0x2820282289e1131⟩,
      ⟨1, 4, extendPacket4 0x19f019f00ce3024⟩,
      ⟨2, 3, extendPacket4 0x8880888289e0a0a⟩,
      ⟨2, 4, extendPacket4 0x19f019f208a1aa4⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x240024004b0068, extendPacket4 0x1c001c0015000c, extendPacket4 0x7800780008912a80⟩,
      ⟨extendPacket4 0x59005900770066, extendPacket4 0x21002100170012, extendPacket4 0x5280528018180a0a⟩,
      ⟨extendPacket4 0x7c007c001f006e, extendPacket4 0x240024001f0016, extendPacket4 0x2a802a81089208a⟩,
      ⟨extendPacket4 0x650065004b0068, extendPacket4 0x2500250015000c, extendPacket4 0x2828282800000000⟩], [
      ⟨0, 1, extendPacket4 0x2d002d001030000⟩,
      ⟨0, 2, extendPacket4 0xa0a0a0a00000000⟩,
      ⟨0, 3, extendPacket4 0x2802280210210000⟩,
      ⟨0, 4, extendPacket4 0x6860686000000000⟩,
      ⟨0, 5, extendPacket4 0x3830383000000000⟩,
      ⟨1, 2, extendPacket4 0x1ae51ae501510b86⟩,
      ⟨1, 3, extendPacket4 0x1060106008882208⟩,
      ⟨1, 4, extendPacket4 0x522384⟩,
      ⟨2, 3, extendPacket4 0x888⟩,
      ⟨2, 4, extendPacket4 0x4062406200000888⟩,
      ⟨3, 4, extendPacket4 0x4062406200000000⟩,
      ⟨4, 5, extendPacket4 0x5002500200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x690069000f0034, extendPacket4 0x11001100070010, extendPacket4 0x2a802a8024427800⟩,
      ⟨extendPacket4 0x66006600220035, extendPacket4 0x16001600040019, extendPacket4 0xa0a0a0a24422805⟩,
      ⟨extendPacket4 0x7f007f000f003d, extendPacket4 0x1700170007001d, extendPacket4 0x208a208a00005005⟩], [
      ⟨0, 1, extendPacket4 0x2802280207023024⟩,
      ⟨0, 2, extendPacket4 0x22082208225a4837⟩,
      ⟨1, 2, extendPacket4 0xa850a8521471131⟩,
      ⟨1, 3, extendPacket4 0x31a8⟩,
      ⟨2, 3, extendPacket4 0x4824⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x330033001e0067, extendPacket4 0x300030006001b, extendPacket4 0x30033003410a0a0a⟩,
      ⟨extendPacket4 0x1800180076006f, extendPacket4 0x180018000e001f, extendPacket4 0x33003300410a208a⟩,
      ⟨extendPacket4 0x170017001e0048, extendPacket4 0x1f001f00060024, extendPacket4 0x303030300002a80⟩], [
      ⟨0, 1, extendPacket4 0x3268326805802208⟩,
      ⟨0, 2, extendPacket4 0x601060100000888⟩,
      ⟨0, 3, extendPacket4 0x2409240944a00000⟩,
      ⟨0, 4, extendPacket4 0x2147214700000000⟩,
      ⟨1, 2, extendPacket4 0x52005221150b86⟩,
      ⟨1, 3, extendPacket4 0x1032103224092208⟩,
      ⟨1, 4, extendPacket4 0x1122112200002384⟩,
      ⟨1, 5, extendPacket4 0x2208⟩,
      ⟨2, 3, extendPacket4 0x1030888⟩,
      ⟨2, 4, extendPacket4 0x142014200000888⟩,
      ⟨2, 5, extendPacket4 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1313

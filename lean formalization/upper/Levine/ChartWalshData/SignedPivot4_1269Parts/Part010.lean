import Levine.ChartWalshData.SignedPivot4_1269Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1269 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1269 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1269 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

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

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x6d006d00aa00a6], 7, ![
    ⟨extendPacket5 0xf200f2003900b1, extendPacket5 0x420242022a817711⟩,
    ⟨extendPacket5 0x310031006c0072, extendPacket5 0x5501550101886012⟩,
    ⟨extendPacket5 0x6c006c00fa0008, extendPacket5 0x18801883d827f80⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x4000400040004⟩,
    ⟨extendPacket5 0x80008000880064, extendPacket5 0x221022105d907e08⟩,
    ⟨extendPacket5 0x48004800400040, extendPacket5 0x79a079a006200620⟩,
    ⟨extendPacket5 0xa800a800a000a0, extendPacket5 0x5dc05dc022402240⟩], [
    ⟨16, [
      ⟨extendPacket5 0x31003100290022, extendPacket5 0x200020009002a, extendPacket5 0x550055002a806006⟩,
      ⟨extendPacket5 0x1e001e0011002a, extendPacket5 0x1500150051002e, extendPacket5 0x208a208a11111806⟩,
      ⟨extendPacket5 0x2f002f001a0024, extendPacket5 0x17001700640030, extendPacket5 0x483048310c27800⟩,
      ⟨extendPacket5 0x24002400230001, extendPacket5 0x24002400650049, extendPacket5 0x7800780003030055⟩,
      ⟨extendPacket5 0x15001500040009, extendPacket5 0x2600260072004d, extendPacket5 0x909090928500055⟩], [
      ⟨0, 1, extendPacket5 0x454b454b22227220⟩,
      ⟨0, 2, extendPacket5 0x169016914bb3051⟩,
      ⟨0, 3, extendPacket5 0x2aaa7148⟩,
      ⟨0, 4, extendPacket5 0x2a317220⟩,
      ⟨0, 5, extendPacket5 0x624162412e030000⟩,
      ⟨0, 6, extendPacket5 0x2aaa23b0⟩,
      ⟨1, 2, extendPacket5 0x44ca44ca0da02843⟩,
      ⟨1, 4, extendPacket5 0x441044105b30000⟩,
      ⟨1, 5, extendPacket5 0x1801180101810000⟩,
      ⟨1, 6, extendPacket5 0x2612231⟩,
      ⟨2, 3, extendPacket5 0x909⟩,
      ⟨2, 4, extendPacket5 0xe800e810890a61⟩,
      ⟨2, 5, extendPacket5 0x1108110810890000⟩,
      ⟨2, 6, extendPacket5 0x2610368⟩,
      ⟨4, 5, extendPacket5 0x22ca22ca009b0000⟩,
      ⟨4, 6, extendPacket5 0x2610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x210021001e0011, extendPacket5 0xa000a00160041, extendPacket5 0x5005500501980550⟩,
      ⟨extendPacket5 0x2a002a00270019, extendPacket5 0x39003900170045, extendPacket5 0x10a410a4030302d0⟩,
      ⟨extendPacket5 0x90009002c0017, extendPacket5 0x5a005a0022005b, extendPacket5 0x285028502a80303⟩,
      ⟨extendPacket5 0x120012000b001f, extendPacket5 0x6100610035005f, extendPacket5 0x4242424200330483⟩,
      ⟨extendPacket5 0x20002001e0011, extendPacket5 0x69006900160041, extendPacket5 0x66006600000000⟩], [
      ⟨0, 1, extendPacket5 0x1108110802610528⟩,
      ⟨0, 2, extendPacket5 0x181018100002471⟩,
      ⟨0, 3, extendPacket5 0x212021200000640⟩,
      ⟨0, 4, extendPacket5 0x62416241011a0640⟩,
      ⟨0, 5, extendPacket5 0x6241624102610000⟩,
      ⟨0, 6, extendPacket5 0x23b0⟩,
      ⟨1, 2, extendPacket5 0x9b20cb⟩,
      ⟨1, 3, extendPacket5 0x410a410a00000000⟩,
      ⟨1, 4, extendPacket5 0x73497349009b0000⟩,
      ⟨1, 5, extendPacket5 0x3410341002fa0000⟩,
      ⟨1, 6, extendPacket5 0x408b408b00002231⟩,
      ⟨2, 3, extendPacket5 0x181018100000181⟩,
      ⟨2, 4, extendPacket5 0x181018100000181⟩,
      ⟨2, 5, extendPacket5 0x2fa0000⟩,
      ⟨2, 6, extendPacket5 0x368⟩,
      ⟨3, 6, extendPacket5 0xe800e800000000⟩,
      ⟨4, 5, extendPacket5 0xe800e802fa0000⟩,
      ⟨5, 6, extendPacket5 0x4a904a900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xe000e00390083, extendPacket5 0x1d001d00010023, extendPacket5 0x211221122a801122⟩,
      ⟨extendPacket5 0x5000500050023, extendPacket5 0x2e002e002b0063, extendPacket5 0x212121210c213003⟩,
      ⟨extendPacket5 0xb000b0022002b, extendPacket5 0x330033003c0067, extendPacket5 0x33003322220c21⟩,
      ⟨extendPacket5 0xe000e000f0025, extendPacket5 0x1d001d00470079, extendPacket5 0x4832d00⟩], [
      ⟨0, 1, extendPacket5 0x4063406303e00640⟩,
      ⟨0, 2, extendPacket5 0x393039323a30c21⟩,
      ⟨0, 3, extendPacket5 0x21202122a312462⟩,
      ⟨0, 4, extendPacket5 0x2f82⟩,
      ⟨0, 5, extendPacket5 0x60bb60bb2a31214a⟩,
      ⟨0, 6, extendPacket5 0x9b332a⟩,
      ⟨1, 2, extendPacket5 0x1061106108130909⟩,
      ⟨1, 3, extendPacket5 0x169016900000000⟩,
      ⟨1, 4, extendPacket5 0x2159215900000000⟩,
      ⟨1, 5, extendPacket5 0x410a410a02610000⟩,
      ⟨1, 6, extendPacket5 0x2222⟩,
      ⟨2, 3, extendPacket5 0x181018104320909⟩,
      ⟨2, 4, extendPacket5 0x212021220430a61⟩,
      ⟨2, 5, extendPacket5 0x1061106104320368⟩,
      ⟨2, 6, extendPacket5 0x4320000⟩,
      ⟨3, 4, extendPacket5 0x212021200000000⟩,
      ⟨3, 5, extendPacket5 0xe800e800000000⟩,
      ⟨4, 5, extendPacket5 0x2030203002610000⟩,
      ⟨5, 6, extendPacket5 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1b001b00f50008, extendPacket5 0x3b003b00430004, extendPacket5 0x483048309095280⟩,
      ⟨extendPacket5 0x7000700260016, extendPacket5 0x470047004e0012, extendPacket5 0x30303030a0a1212⟩,
      ⟨extendPacket5 0x280028001f001e, extendPacket5 0x500050004f0016, extendPacket5 0x780078004834092⟩,
      ⟨extendPacket5 0x1b001b00280008, extendPacket5 0x3b003b00500004, extendPacket5 0x7800000⟩], [
      ⟨0, 1, extendPacket5 0x528052802fa7220⟩,
      ⟨0, 2, extendPacket5 0x21202120edb3a30⟩,
      ⟨0, 3, extendPacket5 0x406340630ae90000⟩,
      ⟨0, 4, extendPacket5 0x2222222203e05be2⟩,
      ⟨0, 5, extendPacket5 0x6053605300000000⟩,
      ⟨0, 6, extendPacket5 0x408b408b00000000⟩,
      ⟨1, 2, extendPacket5 0x181018104a920cb⟩,
      ⟨1, 3, extendPacket5 0x454b454b009b0000⟩,
      ⟨1, 4, extendPacket5 0x234b234b01810000⟩,
      ⟨1, 5, extendPacket5 0x6593659300000000⟩,
      ⟨1, 6, extendPacket5 0x45a345a300000000⟩,
      ⟨2, 3, extendPacket5 0x181018104a90000⟩,
      ⟨2, 4, extendPacket5 0x4a90181⟩,
      ⟨2, 5, extendPacket5 0x181018100000000⟩,
      ⟨2, 6, extendPacket5 0x181018100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x260026000e0018, extendPacket5 0x4d004d001e000c, extendPacket5 0xa0a0a0a21120780⟩,
      ⟨extendPacket5 0x17001700150006, extendPacket5 0x4f004f0023001a, extendPacket5 0x4b004b21210618⟩,
      ⟨extendPacket5 0x190019001b000e, extendPacket5 0x520052003d001e, extendPacket5 0xa410a4100330198⟩], [
      ⟨0, 1, extendPacket5 0x37b037b02610640⟩,
      ⟨0, 2, extendPacket5 0x43f043f023a30c32⟩,
      ⟨0, 3, extendPacket5 0x4271427122b90000⟩,
      ⟨0, 4, extendPacket5 0x6241624122b90da0⟩,
      ⟨0, 5, extendPacket5 0x2850285020d80000⟩,
      ⟨0, 6, extendPacket5 0xe800e800000000⟩,
      ⟨1, 2, extendPacket5 0x54ab54ab05b30181⟩,
      ⟨1, 3, extendPacket5 0x4063406301810000⟩,
      ⟨1, 4, extendPacket5 0x4063406305b30000⟩,
      ⟨1, 5, extendPacket5 0x888088803e00000⟩,
      ⟨2, 4, extendPacket5 0x2e9⟩,
      ⟨2, 5, extendPacket5 0x1801180102fa0000⟩,
      ⟨2, 6, extendPacket5 0x441044100000000⟩,
      ⟨3, 5, extendPacket5 0x888088802610000⟩,
      ⟨3, 6, extendPacket5 0xe800e800000000⟩,
      ⟨4, 5, extendPacket5 0x888088802fa0000⟩,
      ⟨4, 6, extendPacket5 0xe800e800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2300230001002c, extendPacket5 0x63006300590034, extendPacket5 0x1221122150500780⟩,
      ⟨extendPacket5 0xc000c000a0007, extendPacket5 0x740074006c0053, extendPacket5 0x2a802a818600303⟩,
      ⟨extendPacket5 0x2d002d0014000f, extendPacket5 0x7e007e007a0057, extendPacket5 0x1089108948300483⟩], [
      ⟨0, 1, extendPacket5 0x106110610a720528⟩,
      ⟨0, 2, extendPacket5 0x427142711ca823a3⟩,
      ⟨0, 4, extendPacket5 0x6241624148980000⟩,
      ⟨0, 5, extendPacket5 0x2030203006c80640⟩,
      ⟨0, 6, extendPacket5 0x2fa2698⟩,
      ⟨1, 2, extendPacket5 0x408b408b000020cb⟩,
      ⟨1, 3, extendPacket5 0x1061106100000000⟩,
      ⟨1, 4, extendPacket5 0x7349734940100000⟩,
      ⟨1, 5, extendPacket5 0x2030203002610000⟩,
      ⟨1, 6, extendPacket5 0x2231⟩,
      ⟨2, 3, extendPacket5 0xe800e800000000⟩,
      ⟨2, 4, extendPacket5 0x181018110890000⟩,
      ⟨2, 5, extendPacket5 0x1061106112e80181⟩,
      ⟨2, 6, extendPacket5 0x6c80181⟩,
      ⟨4, 5, extendPacket5 0xe800e842710000⟩,
      ⟨4, 6, extendPacket5 0x2610000⟩,
      ⟨5, 6, extendPacket5 0x6530000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x600060009600a9, extendPacket5 0x7000700006000d, extendPacket5 0x6600660140a0891⟩,
      ⟨extendPacket5 0x1c001c00af00c3, extendPacket5 0x7c007c00070003, extendPacket5 0x1e001e004830303⟩,
      ⟨extendPacket5 0xc300c30045007a, extendPacket5 0x30003000b0006, extendPacket5 0x303030309091e00⟩,
      ⟨extendPacket5 0xaf00af00ea00a1, extendPacket5 0x70007000c0009, extendPacket5 0x483048319801111⟩,
      ⟨extendPacket5 0x600060009600af, extendPacket5 0x70007000060017, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x528052808881108⟩,
      ⟨0, 2, extendPacket5 0x406340630d3b1260⟩,
      ⟨0, 3, extendPacket5 0x9b1108⟩,
      ⟨0, 4, extendPacket5 0x6241624100000db3⟩,
      ⟨0, 5, extendPacket5 0x6241624100000000⟩,
      ⟨0, 6, extendPacket5 0x4299429900000000⟩,
      ⟨1, 2, extendPacket5 0x518351831108089b⟩,
      ⟨1, 3, extendPacket5 0x9b0000⟩,
      ⟨1, 4, extendPacket5 0x6600660000000013⟩,
      ⟨1, 5, extendPacket5 0x6412641200000000⟩,
      ⟨1, 6, extendPacket5 0x4422442200000000⟩,
      ⟨2, 3, extendPacket5 0x181018110890888⟩,
      ⟨2, 4, extendPacket5 0x181018100000181⟩,
      ⟨2, 5, extendPacket5 0x11e011e000000000⟩,
      ⟨2, 6, extendPacket5 0x5c005c000000000⟩,
      ⟨3, 5, extendPacket5 0xe800e800000000⟩,
      ⟨3, 6, extendPacket5 0xe800e800000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x5d005d002d00b9, extendPacket5 0x60006007b0005, extendPacket5 0x1089108910890891⟩,
      ⟨extendPacket5 0x4300430055002d, extendPacket5 0x1300130003007d, extendPacket5 0x1111111109095280⟩,
      ⟨extendPacket5 0xec00ec00fa00cb, extendPacket5 0x14001400040007, extendPacket5 0x198019819804803⟩,
      ⟨extendPacket5 0x5d005d002d006a, extendPacket5 0x60006007b000e, extendPacket5 0x1212⟩], [
      ⟨0, 1, extendPacket5 0x1061106109927233⟩,
      ⟨0, 2, extendPacket5 0x43f043f019802850⟩,
      ⟨0, 3, extendPacket5 0x9b410a⟩,
      ⟨0, 4, extendPacket5 0x2030203001815be2⟩,
      ⟨0, 5, extendPacket5 0x20d820d8009b7148⟩,
      ⟨0, 6, extendPacket5 0x9b552a⟩,
      ⟨1, 2, extendPacket5 0x516b516b15a12850⟩,
      ⟨1, 3, extendPacket5 0x9b0013⟩,
      ⟨1, 4, extendPacket5 0x3051305104a90000⟩,
      ⟨1, 5, extendPacket5 0x20d820d8009b0000⟩,
      ⟨1, 6, extendPacket5 0x9b0000⟩,
      ⟨2, 3, extendPacket5 0x10890181⟩,
      ⟨2, 4, extendPacket5 0x2fa02fa10890181⟩,
      ⟨2, 5, extendPacket5 0x10890181⟩,
      ⟨2, 6, extendPacket5 0x10890181⟩,
      ⟨5, 6, extendPacket5 0x268b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269

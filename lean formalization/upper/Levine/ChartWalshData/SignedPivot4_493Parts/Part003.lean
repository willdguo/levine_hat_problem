import Levine.ChartWalshData.SignedPivot4_493Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 493 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 493 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 493 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 493 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x11001100110096003300a500a50033, 0xb400b400b400b900dc00b9007900a5], 6, ![
    ⟨extendPacket0 0xe200e200e2007200d900fa00fa00d1, extendPacket0 0x60066006600665422c811f821f825301⟩,
    ⟨extendPacket0 0x80008000800d900cc00d900d90008, extendPacket0 0x7f807f807f802c8101a82c812c817f80⟩,
    ⟨extendPacket0 0xd100d100d100900092001800180012, extendPacket0 0x530153015301054463227f847f846662⟩,
    ⟨extendPacket0 0x240024002400400070002c002c00f0, extendPacket0 0x7848784878480310032407c807c80664⟩,
    ⟨extendPacket0 0x400040004000680048004000480040, extendPacket0 0x310031003107ca07c9003107c900310⟩,
    ⟨extendPacket0 0xe000e000e000a4008800e000e000c4, extendPacket0 0x660066006607d087ac0066006607e28⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe200e200e2003b00210063003b0012, extendPacket0 0x10001000100070029001300070004, extendPacket0 0x6006600660064c804141300304832222⟩,
      ⟨extendPacket0 0xe000e000e000320034001a002c001a, extendPacket0 0x20002000200009002a002100080006, extendPacket0 0x6600660066042424848186004c808a2⟩,
      ⟨extendPacket0 0x200020002001a00190039000f0029, extendPacket0 0x2100210021001100310022000b000b, extendPacket0 0x224422442244094208910a41004b2a80⟩,
      ⟨extendPacket0 0xa000a000a0028000c0002003b0012, extendPacket0 0x230023002300180032002500070004, extendPacket0 0x11221122112207800198222200000000⟩,
      ⟨extendPacket0 0x3100310031003b00210063003b0012, extendPacket0 0x240024002400070029001300070004, extendPacket0 0x55005500550000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x532253225322406c2dc43bab25242c8c⟩,
      ⟨0, 2, extendPacket0 0x60014214223b242a04a0⟩,
      ⟨0, 3, extendPacket0 0x4362085108e00cdf0320⟩,
      ⟨0, 4, extendPacket0 0x5d60851100600000000⟩,
      ⟨0, 5, extendPacket0 0x606f606f606f00000246100600000000⟩,
      ⟨1, 2, extendPacket0 0x4d324d324d322cca6001208a01912ab3⟩,
      ⟨1, 3, extendPacket0 0x117011701170048e03480176087f2993⟩,
      ⟨1, 4, extendPacket0 0x888051f200500000000⟩,
      ⟨1, 5, extendPacket0 0x680068006800000246200500000000⟩,
      ⟨2, 3, extendPacket0 0x1990199019900000000008e000000000⟩,
      ⟨2, 5, extendPacket0 0x6800000000⟩,
      ⟨3, 4, extendPacket0 0x30e0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3b003b003b00e2003b003b001a003b, extendPacket0 0x7000700070005000d00070021000f, extendPacket0 0x4c804c804c8060060483048308a24c80⟩,
      ⟨extendPacket0 0x240024002400090003002c00390015, extendPacket0 0x800080008000e0015000800220021, extendPacket0 0x48484848484820c1030304c82a800c21⟩,
      ⟨extendPacket0 0x2c002c002c00210038000f0002001d, extendPacket0 0xa000a000a00160018000b00250023, extendPacket0 0x4c804c804c844440780004b222240a1⟩,
      ⟨extendPacket0 0x3b003b003b000f003b003b001a003b, extendPacket0 0x7000700070023000d00070021000f, extendPacket0 0x4830000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6db86db86db868cf05c625340ba80611⟩,
      ⟨0, 2, extendPacket0 0x619061906190042f46dc242a223b46b4⟩,
      ⟨0, 3, extendPacket0 0x600160016001206d20530ccf0000411a⟩,
      ⟨0, 4, extendPacket0 0x44054443000000000000⟩,
      ⟨0, 5, extendPacket0 0xc060000000000004134⟩,
      ⟨1, 2, extendPacket0 0x2ca22ca22ca200e701200191208a0e99⟩,
      ⟨1, 3, extendPacket0 0x2cca2cca2cca00a10120086f09860db9⟩,
      ⟨1, 4, extendPacket0 0x4e6000000000000⟩,
      ⟨1, 5, extendPacket0 0xa10000000000000d97⟩,
      ⟨2, 3, extendPacket0 0x223b000008e00000⟩,
      ⟨2, 4, extendPacket0 0x46002e000000000000⟩,
      ⟨2, 5, extendPacket0 0x680000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80008000800130015002300230008, extendPacket0 0x200020002001f0003000300030002, extendPacket0 0x33003300330022112828330033005500⟩,
      ⟨extendPacket0 0x33003300330034002e001800180021, extendPacket0 0x5000500050024000e000400040009, extendPacket0 0x3300330033007800208a330033005500⟩,
      ⟨extendPacket0 0x800080008003d001a002300230008, extendPacket0 0x200020002002a0024000300030002, extendPacket0 0x420908a2000000000000⟩,
      ⟨extendPacket0 0x80008000800060015002300230008, extendPacket0 0x200020002002d0003000300030002, extendPacket0 0x18180000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x72397239723929bd088833ac33bc530c⟩,
      ⟨0, 2, extendPacket0 0x6190619061906001282c13a913a90780⟩,
      ⟨0, 3, extendPacket0 0x63490000000000005002⟩,
      ⟨0, 4, extendPacket0 0x348d0000000000000000⟩,
      ⟨0, 5, extendPacket0 0x255c0888000000000000⟩,
      ⟨1, 2, extendPacket0 0x532253225322202b002e208a208a0320⟩,
      ⟨1, 3, extendPacket0 0x99600d9000000000531⟩,
      ⟨1, 4, extendPacket0 0x44050000000000000000⟩,
      ⟨1, 5, extendPacket0 0x42f0000000000000000⟩,
      ⟨2, 3, extendPacket0 0x3482053000000000000⟩,
      ⟨2, 5, extendPacket0 0x158002e000000000000⟩,
      ⟨3, 4, extendPacket0 0x12990000000000000000⟩,
      ⟨3, 5, extendPacket0 0x2100000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x170017001700150016003400340033, extendPacket0 0xd000d000d00320016000c000c000d, extendPacket0 0x4b004b004b2828140a484848480303⟩,
      ⟨extendPacket0 0x1f001f001f002e002d001700170007, extendPacket0 0xf000f000f0035001b000f000f0025, extendPacket0 0x4b004b004b208a1089484848480303⟩,
      ⟨extendPacket0 0x17001700170027000f003400340033, extendPacket0 0xd000d000d003b0027000c000c000d, extendPacket0 0x9420483000000000000⟩,
      ⟨extendPacket0 0x1700170017001c0016003400340033, extendPacket0 0xd000d000d003c0016000c000c000d, extendPacket0 0x1e00000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x411a411a411a6ca6246c291c290c0000⟩,
      ⟨0, 2, extendPacket0 0x619061906190244200f7600160010320⟩,
      ⟨0, 3, extendPacket0 0x42f00d90068006802b1⟩,
      ⟨0, 4, extendPacket0 0x1441000000000000⟩,
      ⟨0, 5, extendPacket0 0x1580411000000000191⟩,
      ⟨1, 2, extendPacket0 0x60016001600104c822cc411a411a0919⟩,
      ⟨1, 3, extendPacket0 0x68006800680c0600d900680068211b⟩,
      ⟨1, 4, extendPacket0 0x402a04e6000000000000⟩,
      ⟨1, 5, extendPacket0 0x11e02b1000000000000⟩,
      ⟨2, 3, extendPacket0 0x208a⟩,
      ⟨2, 4, extendPacket0 0xa110a7000000000000⟩,
      ⟨2, 5, extendPacket0 0x158002e000000000a17⟩,
      ⟨3, 4, extendPacket0 0xa11089000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493

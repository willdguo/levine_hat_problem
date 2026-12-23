import Levine.ChartWalshData.SignedPivot3_892Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 7 3 [0x26002600260024004f004300030065], 6, ![
    ⟨extendPacket4 0x510051005100510071007100430072, extendPacket4 0x40414041404140414301430126337032⟩,
    ⟨extendPacket4 0x720072007200120072002400640031, extendPacket4 0x703270327032667270327b386e385601⟩,
    ⟨extendPacket4 0x480048004800480064000800480008, extendPacket4 0x6a806a806a806a806e387f806a807f80⟩,
    ⟨extendPacket4 0x100010001000100010001000100010, extendPacket4 0x140014001400140014001400140014⟩,
    ⟨extendPacket4 0x640064006400640020002000600024, extendPacket4 0x6e386e386e386e380340034016407b38⟩,
    ⟨extendPacket4 0x400040004000400048007200400060, extendPacket4 0x15001500150015006a80703215001640⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1900190019001a0015002c002c0008, extendPacket4 0x50005000500260005000600060004, extendPacket4 0x20c120c120c110c2240904b004b02d00⟩,
      ⟨extendPacket4 0x1f001f001f005000160018001b0015, extendPacket4 0x1f001f001f00280006000c000d0012, extendPacket4 0x4830483048314140a0a078004832d00⟩,
      ⟨extendPacket4 0x110011001100010006000c00070008, extendPacket4 0x21002100210029000e001600330004, extendPacket4 0x414141414141555506060078004b0000⟩,
      ⟨extendPacket4 0x800080008001300190013000c0008, extendPacket4 0x2400240024002b0031002900360004, extendPacket4 0x66006600660030032a80030300780000⟩,
      ⟨extendPacket4 0x700070007001800090007002c0008, extendPacket4 0x3300330033002c0039003300060004, extendPacket4 0x3030303030361800285004b00000000⟩], [
      ⟨0, 1, extendPacket4 0x2094209420942243000001c90f0b2094⟩,
      ⟨0, 2, extendPacket4 0x424242424242424206df0300088b3041⟩,
      ⟨0, 3, extendPacket4 0x408b408b408b001e02d701c907830000⟩,
      ⟨0, 4, extendPacket4 0x516051605160000408b01c902e33041⟩,
      ⟨0, 5, extendPacket4 0x40ca40ca40ca050a0a41030000370000⟩,
      ⟨1, 2, extendPacket4 0x29602960296208a2edd15dd02c91d0a⟩,
      ⟨1, 3, extendPacket4 0x602b602b602b07c3001e01e300000000⟩,
      ⟨1, 4, extendPacket4 0x600108a208951414⟩,
      ⟨1, 5, extendPacket4 0x6517651765170000225d108a00000000⟩,
      ⟨2, 3, extendPacket4 0x208a208a208a028a0416048002c90000⟩,
      ⟨2, 4, extendPacket4 0x296029602960000089609410a410900⟩,
      ⟨2, 5, extendPacket4 0x11000a41115d00000000⟩,
      ⟨3, 4, extendPacket4 0x522052205220000001e000000000000⟩,
      ⟨3, 5, extendPacket4 0x140a02d7002a00000000⟩,
      ⟨4, 5, extendPacket4 0x516051605160000000001d700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x410041004100120003000800480018, extendPacket4 0x9000900090002000300040004000c, extendPacket4 0x5500550055424222224c802a805280⟩,
      ⟨extendPacket4 0x50005000500048004800270003001d, extendPacket4 0x280028002800040020002300210016, extendPacket4 0x1414141414142a802a80480321215280⟩,
      ⟨extendPacket4 0x1000100010019001a001b00170018, extendPacket4 0x290029002900050032002d003b000c, extendPacket4 0x55005500550020c108a2048309090000⟩,
      ⟨extendPacket4 0x5600560056000b00030008001c0018, extendPacket4 0x3200320032000700030004003e000c, extendPacket4 0xa0a0a0a0a0a48030000000002a80000⟩,
      ⟨extendPacket4 0x170017001700120003000800480018, extendPacket4 0x3b003b003b0002000300040004000c, extendPacket4 0x4b4b4b4b4b4b00000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x114311431143224362e2409507a962c8⟩,
      ⟨0, 2, extendPacket4 0xa000a000a004aca0b004c832828121c⟩,
      ⟨0, 3, extendPacket4 0x1e001e001e0000000001c905495040⟩,
      ⟨0, 4, extendPacket4 0x5490549054900000000000007a95040⟩,
      ⟨0, 5, extendPacket4 0x410041004100004942415c22400000⟩,
      ⟨1, 2, extendPacket4 0xa020a41180208883288⟩,
      ⟨1, 3, extendPacket4 0x2a002a002a0000000001e308a10000⟩,
      ⟨1, 4, extendPacket4 0x5481548154810000002a000000000000⟩,
      ⟨1, 5, extendPacket4 0x50805080508000062e218020dc10000⟩,
      ⟨2, 3, extendPacket4 0xa000a000a0000000000048002c902c9⟩,
      ⟨2, 4, extendPacket4 0xb000000088802d7⟩,
      ⟨2, 5, extendPacket4 0x15c302c90000⟩,
      ⟨3, 4, extendPacket4 0x2a002a002a00000000000000000000⟩,
      ⟨3, 5, extendPacket4 0x1e001e001e00000000002a05490000⟩,
      ⟨4, 5, extendPacket4 0x11021102110200000388000007800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x480048004800410005001c000b0005, extendPacket4 0x4000400040009000d001e0005001a, extendPacket4 0x2a802a802a800055002d04c80033002d⟩,
      ⟨extendPacket4 0x160016001600020041000f0004000d, extendPacket4 0x1200120012000a001900370012001e, extendPacket4 0xa0a0a0a0a0a4242005504830078002d⟩,
      ⟨extendPacket4 0x18001800180009000c0017000f0005, extendPacket4 0x2c002c002c000d0034003b0017001a, extendPacket4 0x6180618061800a140078004b004b0000⟩,
      ⟨extendPacket4 0x1e001e001e001b0005001c000b0005, extendPacket4 0x3600360036000f000d001e0005001a, extendPacket4 0x410a410a410a48030000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x434268088808bf3288⟩,
      ⟨0, 2, extendPacket4 0x42010a5f0dc10a681228⟩,
      ⟨0, 3, extendPacket4 0x41ca01c900000000⟩,
      ⟨0, 4, extendPacket4 0x2c9414202e30000⟩,
      ⟨0, 5, extendPacket4 0x4942000000000000⟩,
      ⟨1, 2, extendPacket4 0xa1e0a1e0a1e0a020000001e001d3041⟩,
      ⟨1, 3, extendPacket4 0x40a140a140a1000040a101e300000000⟩,
      ⟨1, 4, extendPacket4 0x54815481548100000034480308950000⟩,
      ⟨1, 5, extendPacket4 0x516051605160000426801c900000000⟩,
      ⟨2, 3, extendPacket4 0x208a208a208a001e001e04800000001e⟩,
      ⟨2, 4, extendPacket4 0xa1e0a1e0a1e000002c909410a41001e⟩,
      ⟨2, 5, extendPacket4 0x208a208a208a0000001e049e00000000⟩,
      ⟨3, 4, extendPacket4 0x522052205220000015f000000000000⟩,
      ⟨3, 5, extendPacket4 0x5080508050800000000002a00000000⟩,
      ⟨4, 5, extendPacket4 0x111c111c111c0000014101c900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x900090009002c000f000300270002, extendPacket4 0xd000d000d00140037002100030029, extendPacket4 0x2850285028504b010c2003348030066⟩,
      ⟨extendPacket4 0xf000f000f0011000a000b0014000a, extendPacket4 0x17001700170021003a0025001a002d, extendPacket4 0x48304830483550010c2003348480066⟩,
      ⟨extendPacket4 0x6000600060003000f0003001f0002, extendPacket4 0x1a001a001a002300370021001f0029, extendPacket4 0x60606060606303000000000004b0000⟩,
      ⟨extendPacket4 0x9000900090008000f000300270002, extendPacket4 0xd000d000d00240037002100030029, extendPacket4 0x61800000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x601f601f601f2234525e49d440880000⟩,
      ⟨0, 2, extendPacket4 0x2202220222024242089609410a5f1236⟩,
      ⟨0, 3, extendPacket4 0x40954095409500000388000000030000⟩,
      ⟨0, 4, extendPacket4 0x45834583458300004242000002d70000⟩,
      ⟨0, 5, extendPacket4 0x50a4aca415c00003288⟩,
      ⟨1, 2, extendPacket4 0x29602960296226910021177001d1202⟩,
      ⟨1, 3, extendPacket4 0x601f601f601f00001002000048000000⟩,
      ⟨1, 4, extendPacket4 0x40954095409507b44095000040950000⟩,
      ⟨1, 5, extendPacket4 0x16b4425c500100001202⟩,
      ⟨2, 3, extendPacket4 0x2094209420940000000000000000001e⟩,
      ⟨2, 4, extendPacket4 0x78007800780029402d700000a410000⟩,
      ⟨2, 5, extendPacket4 0x78002d7114300002243⟩,
      ⟨3, 4, extendPacket4 0x5160516051600000141000000000000⟩,
      ⟨3, 5, extendPacket4 0x2c9000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 892 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 892 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 892 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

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

end Levine.ChartWalshPrice.SignedPivot3_892

import Levine.ChartWalshData.SignedPivot4_5677Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5677 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x880088008b00c600ce00cd00c50043], 7, ![
    ⟨extendPacket1 0x71007100190011001100c200c20071, extendPacket1 0x424142412ac155415541564256424241⟩,
    ⟨extendPacket1 0xaa00aa00bc00a200a20071007100b4, extendPacket1 0x3ec23ec220c841424142424142415f48⟩,
    ⟨extendPacket1 0xbc00bc00c2000800b400b400080008, extendPacket1 0x20c820c856427f805f485f487f807f80⟩,
    ⟨extendPacket1 0x400040004000200020002000200020, extendPacket1 0x14041404140403040304030403040304⟩,
    ⟨extendPacket1 0x500050005000300030003000300030, extendPacket1 0x14101410141003100310031003100310⟩,
    ⟨extendPacket1 0x600060006000b40068006800b400c2, extendPacket1 0x1700170017005f48688068805f485642⟩,
    ⟨extendPacket1 0xe800e800e800e000e000e000e00080, extendPacket1 0x4ca04ca04ca033203320332033202420⟩], [
    ⟨16, [
      ⟨extendPacket1 0xfc00fc00fc00110011002700280028, extendPacket1 0xc000c000a00010001000f000c000c, extendPacket1 0x30483048304855004141484834807800⟩,
      ⟨extendPacket1 0x56005600f500080021004100fa00fd, extendPacket1 0xe000e001300040011001200150017, extendPacket1 0xa0a0a0a1e001980441141412a806180⟩,
      ⟨extendPacket1 0x60006002e002100fb001700180018, extendPacket1 0x1e001e00160011002b001f001c001c, extendPacket1 0x1e001e00208a4411078009091e001980⟩,
      ⟨extendPacket1 0x41004100f1002900fa002700280028, extendPacket1 0x310031004100150032000f000c000c, extendPacket1 0x414141410660089102d0000000000000⟩,
      ⟨extendPacket1 0xfd00fd002a00110011002700280028, extendPacket1 0x350035004400010001000f000c000c, extendPacket1 0x6018601808a200000000000000000000⟩,
      ⟨extendPacket1 0x26002600fc00110011002700280028, extendPacket1 0x360036000a00010001000f000c000c, extendPacket1 0xc120c12000000000000000000000000⟩,
      ⟨extendPacket1 0x17001700fc00110011002700280028, extendPacket1 0x3f003f000a00010001000f000c000c, extendPacket1 0x9090909000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x6d956d950bc000000174044100004214⟩,
      ⟨0, 2, extendPacket1 0x43c343c33c081a9d0ab442b4299420a0⟩,
      ⟨0, 3, extendPacket1 0x303030320a00000070a438807894388⟩,
      ⟨0, 4, extendPacket1 0x67e067e2b82438846f540c0142040c0⟩,
      ⟨0, 5, extendPacket1 0xcca000000000000⟩,
      ⟨0, 6, extendPacket1 0xef600000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x59f000006350441000020a0⟩,
      ⟨1, 3, extendPacket1 0x28822882004b00000348004b00000303⟩,
      ⟨1, 4, extendPacket1 0x393e393e004b00000174000000001ce3⟩,
      ⟨1, 5, extendPacket1 0x25772577000000000000000000000000⟩,
      ⟨1, 6, extendPacket1 0x54015401000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x4b004b142000000bc003032ca220a0⟩,
      ⟨2, 4, extendPacket1 0x146b0dbe0bc0088820a0240a⟩,
      ⟨2, 5, extendPacket1 0x3030303000000000000000000000000⟩,
      ⟨2, 6, extendPacket1 0x11bf00000000000000000000⟩,
      ⟨3, 5, extendPacket1 0x3030303000000000888000000000000⟩,
      ⟨3, 6, extendPacket1 0x148a148a148900000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x9b7000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x160016001900190016000700080008, extendPacket1 0x60006000100050006000700040004, extendPacket1 0x1e001e000a412a800a0a414155001e00⟩,
      ⟨extendPacket1 0x210021008200280007005100f200f5, extendPacket1 0x110011000c000c0007000a00110013, extendPacket1 0x44114411424278000a0a414155001e00⟩,
      ⟨extendPacket1 0xfa00fa001e00010016000700080008, extendPacket1 0x120012002600190006000700040004, extendPacket1 0x2d002d0410a50050000000000000000⟩,
      ⟨extendPacket1 0x510051000700090016000700080008, extendPacket1 0x2900290027001d0006000700040004, extendPacket1 0x41414141090902850000000000000000⟩,
      ⟨extendPacket1 0xfb00fb001900190016000700080008, extendPacket1 0x2b002b000100050006000700040004, extendPacket1 0x19801980000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x59f459f40b6900000536044100001d34⟩,
      ⟨0, 2, extendPacket1 0xebd7b09088842b456140000⟩,
      ⟨0, 3, extendPacket1 0x40214021034800000348438800000000⟩,
      ⟨0, 4, extendPacket1 0x465f465f000057a80000000057a80348⟩,
      ⟨0, 5, extendPacket1 0x402140210d1700000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x1f011f0143c300000635044100001e37⟩,
      ⟨1, 3, extendPacket1 0x1c491c49000000000348004b00000000⟩,
      ⟨1, 4, extendPacket1 0x59c059c000000000000000000001ce3⟩,
      ⟨1, 5, extendPacket1 0x19d519d5000000000000000000000000⟩,
      ⟨1, 6, extendPacket1 0x54015401000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x40222a940000030300000000⟩,
      ⟨2, 4, extendPacket1 0x78a0000000003030000⟩,
      ⟨2, 5, extendPacket1 0x402200000000000000000000⟩,
      ⟨3, 6, extendPacket1 0x148a148a000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x27002700850082008500f500510051, extendPacket1 0xf000f002b000a000d0016000a0009, extendPacket1 0x484848480909424209091e0041414141⟩,
      ⟨extendPacket1 0x11001100170018001700fb00070007, extendPacket1 0x210021003f001c001f002b00230023, extendPacket1 0x4141414109094b0009091e0041414141⟩,
      ⟨extendPacket1 0x7000700850007008500f500510051, extendPacket1 0x270027002b0023000d0016000a0009, extendPacket1 0x9090909000009420000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x46f546f5000045f60409000004c146f5⟩,
      ⟨0, 2, extendPacket1 0x43c343c30ebd4b000000569400000348⟩,
      ⟨0, 3, extendPacket1 0x406a406a0000078a03481768438843c3⟩,
      ⟨0, 4, extendPacket1 0xb6944020303176800000000⟩,
      ⟨0, 5, extendPacket1 0x46144614067e000000005e1c423446f5⟩,
      ⟨1, 2, extendPacket1 0xa90c010ebd000005360000⟩,
      ⟨1, 3, extendPacket1 0x86908690000004b03480000004b0303⟩,
      ⟨1, 4, extendPacket1 0x4b00000000000000000000⟩,
      ⟨1, 5, extendPacket1 0xb210b21000002f70000000001f70000⟩,
      ⟨2, 3, extendPacket1 0x4b004b00000c01000008c303030000⟩,
      ⟨2, 4, extendPacket1 0xf02088808c300000000⟩,
      ⟨2, 5, extendPacket1 0x3480348034809370000480303030348⟩,
      ⟨4, 5, extendPacket1 0x30300000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677


namespace Levine.ChartWalshPrice.SignedPivot4_5677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5677 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5677 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5677

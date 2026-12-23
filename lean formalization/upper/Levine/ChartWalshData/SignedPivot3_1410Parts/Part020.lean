import Levine.ChartWalshData.SignedPivot3_1410Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x1e001e00220058], 6, ![
    ⟨extendPacket1 0x19001900110019, extendPacket1 0x2a812a8155012a81⟩,
    ⟨extendPacket1 0x72007200440072, extendPacket1 0x600260027d686002⟩,
    ⟨extendPacket1 0x6c006c0008006c, extendPacket1 0x1c801c87f8001c8⟩,
    ⟨extendPacket1 0x58005800500050, extendPacket1 0x7ac47ac405440544⟩,
    ⟨extendPacket1 0x20002000720020, extendPacket1 0x320032060020320⟩,
    ⟨extendPacket1 0x40004000400048, extendPacket1 0x510051005107a90⟩], [
    ⟨16, [
      ⟨extendPacket1 0x7000700110019, extendPacket1 0x7000700010001, extendPacket1 0x4242424255002a80⟩,
      ⟨extendPacket1 0x41004100080007, extendPacket1 0x9000900040007, extendPacket1 0x5005500507804848⟩,
      ⟨extendPacket1 0x4c004c004c004c, extendPacket1 0x14001400060014, extendPacket1 0x2a802a802a802a8⟩,
      ⟨extendPacket1 0xa000a00410002, extendPacket1 0x1a001a0009001a, extendPacket1 0x66006650056060⟩,
      ⟨extendPacket1 0xd000d00050019, extendPacket1 0x1d001d000b0001, extendPacket1 0x10891089002d0000⟩], [
      ⟨0, 1, extendPacket1 0x42ae42ae01f96810⟩,
      ⟨0, 2, extendPacket1 0x1f901f905002bca⟩,
      ⟨0, 3, extendPacket1 0x40064006415a0000⟩,
      ⟨0, 4, extendPacket1 0x2397239700000384⟩,
      ⟨1, 2, extendPacket1 0x41b341b302a8612d⟩,
      ⟨1, 3, extendPacket1 0x40064006113c6001⟩,
      ⟨1, 4, extendPacket1 0x213f213f0000612d⟩,
      ⟨2, 3, extendPacket1 0x13d813d800000160⟩,
      ⟨2, 4, extendPacket1 0x2e402e40000012c⟩,
      ⟨3, 4, extendPacket1 0x113c113c00000160⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x10001000d0005, extendPacket1 0x290029000f001d, extendPacket1 0x5050505002d2121⟩,
      ⟨extendPacket1 0x6000600040023, extendPacket1 0x2e002e00220023, extendPacket1 0x1e001e00783003⟩,
      ⟨extendPacket1 0xb000b00090001, extendPacket1 0x330033002d0029, extendPacket1 0x483048300551111⟩,
      ⟨extendPacket1 0xc000c000d0003, extendPacket1 0x340034000f0033, extendPacket1 0x198019800000033⟩], [
      ⟨0, 1, extendPacket1 0x2007200701f96098⟩,
      ⟨0, 2, extendPacket1 0x21b221b200002013⟩,
      ⟨0, 3, extendPacket1 0x2007200700002222⟩,
      ⟨0, 4, extendPacket1 0x2007200700000000⟩,
      ⟨0, 5, extendPacket1 0x19d6001⟩,
      ⟨1, 2, extendPacket1 0x208a208a002801b5⟩,
      ⟨1, 3, extendPacket1 0x2007200708ec0000⟩,
      ⟨1, 4, extendPacket1 0x200720070000213f⟩,
      ⟨1, 5, extendPacket1 0x4100410093d1010⟩,
      ⟨2, 3, extendPacket1 0x31d031d09590000⟩,
      ⟨2, 4, extendPacket1 0x31d031d000001b5⟩,
      ⟨2, 5, extendPacket1 0x9150000⟩,
      ⟨3, 4, extendPacket1 0x231⟩,
      ⟨3, 5, extendPacket1 0x4100410019d1010⟩,
      ⟨4, 5, extendPacket1 0x4100410000001b5⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x19001900190070, extendPacket1 0x1000100050018, extendPacket1 0x2a802a802a800660⟩,
      ⟨extendPacket1 0x750075003e0006, extendPacket1 0x500050016002e, extendPacket1 0xa410a4142420c12⟩,
      ⟨extendPacket1 0x2a002a00220004, extendPacket1 0xa000a00180034, extendPacket1 0x10c210c260064830⟩,
      ⟨extendPacket1 0x3300330066006b, extendPacket1 0xb000b001a0003, extendPacket1 0x3003300318064803⟩,
      ⟨extendPacket1 0x190019002a0075, extendPacket1 0x10001001c0005, extendPacket1 0x10c20a41⟩], [
      ⟨0, 1, extendPacket1 0x2007200719d0408b⟩,
      ⟨0, 2, extendPacket1 0xae10ae152820971⟩,
      ⟨0, 3, extendPacket1 0x30033003415a2802⟩,
      ⟨0, 4, extendPacket1 0x619c2b86⟩,
      ⟨1, 2, extendPacket1 0xc100c12b5340c7⟩,
      ⟨1, 3, extendPacket1 0x8c4245b⟩,
      ⟨1, 4, extendPacket1 0x69146001⟩,
      ⟨1, 5, extendPacket1 0x4012⟩,
      ⟨2, 3, extendPacket1 0xc100c101d104d1⟩,
      ⟨2, 4, extendPacket1 0x2800231⟩,
      ⟨2, 5, extendPacket1 0x160⟩,
      ⟨3, 4, extendPacket1 0x208a0679⟩,
      ⟨3, 5, extendPacket1 0x4d1⟩,
      ⟨4, 5, extendPacket1 0x1b5⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x6b006b00550057, extendPacket1 0x300030003000f, extendPacket1 0x4803480328280a0a⟩,
      ⟨extendPacket1 0x4600460014004b, extendPacket1 0xe000e000a0013, extendPacket1 0xa0a0a0a50284803⟩,
      ⟨extendPacket1 0x3e003e0063003e, extendPacket1 0x16001600110016, extendPacket1 0x4242424230034242⟩,
      ⟨extendPacket1 0x270027006b0027, extendPacket1 0x17001700150017, extendPacket1 0x4b004b4803004b⟩], [
      ⟨0, 1, extendPacket1 0x608c608c78284012⟩,
      ⟨0, 2, extendPacket1 0xbd90bd948030971⟩,
      ⟨0, 3, extendPacket1 0x2aaa2aaa50022aaa⟩,
      ⟨0, 4, extendPacket1 0x2397239770882b86⟩,
      ⟨1, 2, extendPacket1 0x40c740c728024012⟩,
      ⟨1, 3, extendPacket1 0x204b204b00282013⟩,
      ⟨1, 4, extendPacket1 0x6001600109152013⟩,
      ⟨2, 3, extendPacket1 0x2a802a800000099⟩,
      ⟨2, 4, extendPacket1 0x8d008d21170099⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x390039001c003b, extendPacket1 0x110011000e000b, extendPacket1 0x2121212105280303⟩,
      ⟨extendPacket1 0x55005500360039, extendPacket1 0x15001500120011, extendPacket1 0x2828282818602121⟩,
      ⟨extendPacket1 0x780078007a0052, extendPacket1 0x18001800140012, extendPacket1 0x924092419802222⟩,
      ⟨extendPacket1 0x7f007f002f003b, extendPacket1 0x1f001f0017000b, extendPacket1 0x2d002d04c80000⟩], [
      ⟨0, 1, extendPacket1 0x8d008d199c2013⟩,
      ⟨0, 2, extendPacket1 0x2a272a27199c0000⟩,
      ⟨0, 3, extendPacket1 0x805080514582013⟩,
      ⟨0, 4, extendPacket1 0x1380138050022bb⟩,
      ⟨1, 2, extendPacket1 0x1f901f908a00000⟩,
      ⟨1, 3, extendPacket1 0x4c004c18292013⟩,
      ⟨1, 4, extendPacket1 0x13801380028213f⟩,
      ⟨2, 3, extendPacket1 0x31d031d09590000⟩,
      ⟨2, 4, extendPacket1 0xd5⟩,
      ⟨3, 4, extendPacket1 0x351⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1e001e000c0049, extendPacket1 0x6000600260009, extendPacket1 0x6180618002d02805⟩,
      ⟨extendPacket1 0x58005800010025, extendPacket1 0x800080029000d, extendPacket1 0x2a802a8000552805⟩,
      ⟨extendPacket1 0x34003400490049, extendPacket1 0xc000c000d0009, extendPacket1 0x4b004b0002850000⟩], [
      ⟨0, 1, extendPacket1 0x8c40000⟩,
      ⟨0, 2, extendPacket1 0x280228020b952a33⟩,
      ⟨0, 3, extendPacket1 0x2a8⟩,
      ⟨0, 5, extendPacket1 0x19d0000⟩,
      ⟨1, 2, extendPacket1 0x1b501b502800000⟩,
      ⟨1, 3, extendPacket1 0x6001600101d10000⟩,
      ⟨1, 5, extendPacket1 0x9150000⟩,
      ⟨2, 3, extendPacket1 0x390039002cc01b5⟩,
      ⟨2, 4, extendPacket1 0x351⟩,
      ⟨2, 5, extendPacket1 0xb950000⟩,
      ⟨3, 4, extendPacket1 0x351⟩,
      ⟨3, 5, extendPacket1 0x19d0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2d002d00230022, extendPacket1 0xd000d0031000a, extendPacket1 0x1089108930036006⟩,
      ⟨extendPacket1 0x4b004b0044004e, extendPacket1 0x1300130002000e, extendPacket1 0x40a140a178006006⟩,
      ⟨extendPacket1 0x14001400270022, extendPacket1 0x1c001c0013000a, extendPacket1 0x5028502848030000⟩], [
      ⟨0, 1, extendPacket1 0x6001600118010000⟩,
      ⟨0, 2, extendPacket1 0x213f213f00002222⟩,
      ⟨0, 3, extendPacket1 0x30033003000002a8⟩,
      ⟨0, 4, extendPacket1 0x1b501b570880000⟩,
      ⟨0, 5, extendPacket1 0x10890000⟩,
      ⟨1, 2, extendPacket1 0x61b461b400004012⟩,
      ⟨1, 3, extendPacket1 0x6001600100000000⟩,
      ⟨1, 4, extendPacket1 0x138013828020000⟩,
      ⟨2, 3, extendPacket1 0x3900390000001b5⟩,
      ⟨2, 4, extendPacket1 0x269026900000351⟩,
      ⟨3, 4, extendPacket1 0x1170117000000351⟩,
      ⟨4, 5, extendPacket1 0x208a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410

import Levine.ChartWalshData.SignedPivot4_704Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_704

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x35003500f100f3], 7, ![
    ⟨extendPacket2 0xb200b200920071, extendPacket2 0xc120c120c425421⟩,
    ⟨extendPacket2 0xd100d100a400a4, extendPacket2 0x3e513e5112081208⟩,
    ⟨extendPacket2 0xc800c800c800c8, extendPacket2 0x1480148014801480⟩,
    ⟨extendPacket2 0x30003000710012, extendPacket2 0x54005454216662⟩,
    ⟨extendPacket2 0xa400a400900090, extendPacket2 0x120812086a246a24⟩,
    ⟨extendPacket2 0x80008000a000a0, extendPacket2 0x6a206a206a706a70⟩,
    ⟨extendPacket2 0xc000c000c000c0, extendPacket2 0x6b006b006b006b00⟩], [
    ⟨16, [
      ⟨extendPacket2 0xc700c7004700c7, extendPacket2 0x130013000b000b, extendPacket2 0x4b004b004b004b⟩,
      ⟨extendPacket2 0x26002600b90026, extendPacket2 0x190019000c001a, extendPacket2 0x120c120c40a11806⟩,
      ⟨extendPacket2 0x480048002b0004, extendPacket2 0x240024000d0022, extendPacket2 0x5280528004831818⟩,
      ⟨extendPacket2 0x2b002b00020041, extendPacket2 0x27002700110031, extendPacket2 0x40a140a160600055⟩,
      ⟨extendPacket2 0x20002004500c7, extendPacket2 0x290029001a000b, extendPacket2 0x66006624090000⟩], [
      ⟨0, 1, extendPacket2 0x1e521e5210db0329⟩,
      ⟨0, 2, extendPacket2 0x4940494199f0000⟩,
      ⟨0, 3, extendPacket2 0x52005245c40037⟩,
      ⟨0, 4, extendPacket2 0x483048325f01397⟩,
      ⟨0, 5, extendPacket2 0x4803480300000037⟩,
      ⟨1, 2, extendPacket2 0x7bd07bd17160000⟩,
      ⟨1, 3, extendPacket2 0x13f213f213a010ec⟩,
      ⟨1, 4, extendPacket2 0x37b037b31a80037⟩,
      ⟨1, 5, extendPacket2 0x5bf15bf1000010be⟩,
      ⟨2, 3, extendPacket2 0x552a0000⟩,
      ⟨2, 4, extendPacket2 0x172317231e000000⟩,
      ⟨2, 5, extendPacket2 0x329032900000000⟩,
      ⟨3, 4, extendPacket2 0x33e033e67ab0946⟩,
      ⟨3, 5, extendPacket2 0x33e033e00000065⟩,
      ⟨4, 5, extendPacket2 0x914⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa900a9005a001d, extendPacket2 0x2e002e00050007, extendPacket2 0x40a140a110c24209⟩,
      ⟨extendPacket2 0x240024001d0012, extendPacket2 0x300030000e0008, extendPacket2 0x2828282812216600⟩,
      ⟨extendPacket2 0x47004700290045, extendPacket2 0x330033001c0013, extendPacket2 0x420942092a802409⟩,
      ⟨extendPacket2 0xc000c0001f001d, extendPacket2 0x400040001f0007, extendPacket2 0x4b004b0030030000⟩,
      ⟨extendPacket2 0x800080004001d, extendPacket2 0x44004400220007, extendPacket2 0x6180618018600000⟩], [
      ⟨0, 1, extendPacket2 0x1d291d290dc74594⟩,
      ⟨0, 2, extendPacket2 0x141d141d04d14117⟩,
      ⟨0, 3, extendPacket2 0xdc7743c⟩,
      ⟨0, 4, extendPacket2 0xa1d0a1d28021723⟩,
      ⟨0, 5, extendPacket2 0x469d469d09440000⟩,
      ⟨0, 6, extendPacket2 0xe890e8900000000⟩,
      ⟨1, 2, extendPacket2 0x25b525b51716031e⟩,
      ⟨1, 3, extendPacket2 0x483048300003281⟩,
      ⟨1, 4, extendPacket2 0x221f221f32811089⟩,
      ⟨1, 5, extendPacket2 0x2b3c2b3c00000000⟩,
      ⟨1, 6, extendPacket2 0x2208220800000000⟩,
      ⟨2, 3, extendPacket2 0x483048304b60000⟩,
      ⟨2, 4, extendPacket2 0xe890000⟩,
      ⟨2, 5, extendPacket2 0x7aa07aa140a0000⟩,
      ⟨2, 6, extendPacket2 0x7aa07aa00000000⟩,
      ⟨3, 4, extendPacket2 0x4832121⟩,
      ⟨3, 5, extendPacket2 0x4120412004e40000⟩,
      ⟨4, 5, extendPacket2 0x4120412000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1900190019000f, extendPacket2 0x60006002c000f, extendPacket2 0xa410a4108913003⟩,
      ⟨extendPacket2 0x4a004a00a20029, extendPacket2 0xd000d00310015, extendPacket2 0x8c408c40c122805⟩,
      ⟨extendPacket2 0x290029001b004a, extendPacket2 0xe000e003d001c, extendPacket2 0x285028504831806⟩], [
      ⟨0, 1, extendPacket2 0xda00da000001397⟩,
      ⟨0, 2, extendPacket2 0x494049404830000⟩,
      ⟨0, 3, extendPacket2 0xde50de50dc70037⟩,
      ⟨0, 4, extendPacket2 0x9711e37⟩,
      ⟨0, 5, extendPacket2 0x350000⟩,
      ⟨1, 2, extendPacket2 0x494049400000000⟩,
      ⟨1, 3, extendPacket2 0x7ef07ef00002116⟩,
      ⟨2, 4, extendPacket2 0xda00000⟩,
      ⟨2, 5, extendPacket2 0x350000⟩,
      ⟨3, 4, extendPacket2 0x4832cb6⟩,
      ⟨3, 5, extendPacket2 0x520000⟩,
      ⟨4, 5, extendPacket2 0x520000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1600160043000b, extendPacket2 0x1100110029002d, extendPacket2 0x140a140a30030033⟩,
      ⟨extendPacket2 0xf000f002f002d, extendPacket2 0x170017002f0037, extendPacket2 0x300330033003002d⟩,
      ⟨extendPacket2 0x4500450043004e, extendPacket2 0x1a001a0029003e, extendPacket2 0x240924090000001e⟩], [
      ⟨0, 1, extendPacket2 0x268b268b04830329⟩,
      ⟨0, 2, extendPacket2 0x17001709160000⟩,
      ⟨0, 3, extendPacket2 0x10db⟩,
      ⟨0, 4, extendPacket2 0x7bd07bd0000079d⟩,
      ⟨0, 5, extendPacket2 0x52⟩,
      ⟨1, 2, extendPacket2 0x221f221f17160000⟩,
      ⟨1, 3, extendPacket2 0x268b268b003510be⟩,
      ⟨1, 4, extendPacket2 0x109e109e21210000⟩,
      ⟨1, 5, extendPacket2 0x37⟩,
      ⟨2, 3, extendPacket2 0x350000⟩,
      ⟨2, 4, extendPacket2 0x172317232b2b0000⟩,
      ⟨3, 4, extendPacket2 0x3290329000004e6⟩,
      ⟨4, 5, extendPacket2 0x52⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_704

import Levine.ChartWalshData.SignedPivot4_704Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_704

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0xd400d4001e007e], 7, ![
    ⟨extendPacket3 0x71007100390031, extendPacket3 0x542154212a815501⟩,
    ⟨extendPacket3 0x92009200920092, extendPacket3 0xc420c420c420c42⟩,
    ⟨extendPacket3 0xc800c8006c00a4, extendPacket3 0x1480148006881208⟩,
    ⟨extendPacket3 0x90009000d800d0, extendPacket3 0x6a246a2414846b04⟩,
    ⟨extendPacket3 0x200020002000e0, extendPacket3 0x50005000506b50⟩,
    ⟨extendPacket3 0xa400a400800080, extendPacket3 0x120812086a206a20⟩,
    ⟨extendPacket3 0xc000c000c000c8, extendPacket3 0x6b006b006b001480⟩], [
    ⟨16, [
      ⟨extendPacket3 0xb900b900390043, extendPacket3 0x5000500010013, extendPacket3 0x40a140a12a803003⟩,
      ⟨extendPacket3 0x2b002b00550044, extendPacket3 0x7000700050014, extendPacket3 0x483048324093048⟩,
      ⟨extendPacket3 0x2000200c70001, extendPacket3 0xa000a00070019, extendPacket3 0x60606060004b0055⟩,
      ⟨extendPacket3 0x470047004a0006, extendPacket3 0x230023000a001e, extendPacket3 0x4b004b08c4001e⟩,
      ⟨extendPacket3 0x45004500260043, extendPacket3 0x290029000e0013, extendPacket3 0x2409240906060000⟩], [
      ⟨0, 1, extendPacket3 0x487448740edb0923⟩,
      ⟨0, 2, extendPacket3 0x412041202ba61636⟩,
      ⟨0, 3, extendPacket3 0x79ab79ab00003ab7⟩,
      ⟨0, 4, extendPacket3 0x52⟩,
      ⟨0, 5, extendPacket3 0x4a604a600000000⟩,
      ⟨1, 2, extendPacket3 0x483048309fc140a⟩,
      ⟨1, 3, extendPacket3 0x26d926d90df22066⟩,
      ⟨1, 4, extendPacket3 0x115⟩,
      ⟨1, 5, extendPacket3 0x35e035e00000000⟩,
      ⟨2, 3, extendPacket3 0x3a430bd⟩,
      ⟨2, 4, extendPacket3 0x52⟩,
      ⟨3, 5, extendPacket3 0x31a831a800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5a005a001900a2, extendPacket3 0x600060011001a, extendPacket3 0x10c210c22a800c12⟩,
      ⟨extendPacket3 0x9000900c00012, extendPacket3 0x1d001d00400022, extendPacket3 0x5500554b004422⟩,
      ⟨extendPacket3 0x1d001d00180024, extendPacket3 0x25002500480024, extendPacket3 0x1089108961805028⟩,
      ⟨extendPacket3 0x4e004e00190014, extendPacket3 0x3e003e0011003c, extendPacket3 0x1e001e00001818⟩], [
      ⟨0, 1, extendPacket3 0x1d0c1d0c0e044120⟩,
      ⟨0, 2, extendPacket3 0x4a604a6000044b6⟩,
      ⟨0, 3, extendPacket3 0x198f198f25a20000⟩,
      ⟨0, 4, extendPacket3 0x7700772ba60000⟩,
      ⟨0, 5, extendPacket3 0x142f142f488e0000⟩,
      ⟨0, 6, extendPacket3 0x6a860000⟩,
      ⟨1, 2, extendPacket3 0xd850d85000004d1⟩,
      ⟨1, 3, extendPacket3 0x35e035e00000483⟩,
      ⟨1, 4, extendPacket3 0x52005200000596⟩,
      ⟨1, 5, extendPacket3 0x35e035e0e040ce7⟩,
      ⟨2, 3, extendPacket3 0x923092300001089⟩,
      ⟨2, 4, extendPacket3 0x10db⟩,
      ⟨2, 5, extendPacket3 0x483048304830836⟩,
      ⟨3, 4, extendPacket3 0x329032900000000⟩,
      ⟨3, 5, extendPacket3 0x10ac10ac42090000⟩,
      ⟨3, 6, extendPacket3 0x3290000⟩,
      ⟨4, 5, extendPacket3 0x35e035e00000052⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f001f001f0007, extendPacket3 0x2f002f000f0007, extendPacket3 0x30033003208a4209⟩,
      ⟨extendPacket3 0x230023001e0042, extendPacket3 0x4300430056000a, extendPacket3 0x30033003208a6600⟩,
      ⟨extendPacket3 0x1f001f001f0045, extendPacket3 0x2f002f000f000d, extendPacket3 0x2409⟩], [
      ⟨0, 1, extendPacket3 0x1d0c1d0c0a0a1d29⟩,
      ⟨0, 2, extendPacket3 0x142f142f040e44b6⟩,
      ⟨0, 3, extendPacket3 0x1a831a832fa86a0b⟩,
      ⟨0, 4, extendPacket3 0x28020000⟩,
      ⟨0, 5, extendPacket3 0x1723172300000000⟩,
      ⟨0, 6, extendPacket3 0x1089108928020000⟩,
      ⟨1, 2, extendPacket3 0x140a140a00001089⟩,
      ⟨1, 3, extendPacket3 0xa0a0a0a09232121⟩,
      ⟨1, 4, extendPacket3 0x9230000⟩,
      ⟨1, 5, extendPacket3 0x483048300000000⟩,
      ⟨1, 6, extendPacket3 0xa0a0a0a0a0a0000⟩,
      ⟨2, 3, extendPacket3 0x2121212103292208⟩,
      ⟨2, 4, extendPacket3 0x8d0000⟩,
      ⟨2, 6, extendPacket3 0x8d0000⟩,
      ⟨3, 5, extendPacket3 0x2121212100000000⟩,
      ⟨3, 6, extendPacket3 0x2802280200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_704

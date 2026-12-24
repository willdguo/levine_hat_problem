import Levine.ChartWalshData.SignedPivot4_1031Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1031 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1031 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1031 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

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

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x62006200f20062, 0x74001c00450035], 6, ![
    ⟨extendPacket1 0xf5007900510091, extendPacket1 0x492f8150517d61⟩,
    ⟨extendPacket1 0x8008c00080008, extendPacket1 0x7f802fc87f807f80⟩,
    ⟨extendPacket1 0x94001800b200f0, extendPacket1 0x504c7f844e022d64⟩,
    ⟨extendPacket1 0xb200ba003000b2, extendPacket1 0x4e02318200544e02⟩,
    ⟨extendPacket1 0x60006000c40064, extendPacket1 0x550055055487d28⟩,
    ⟨extendPacket1 0xe000e000a00080, extendPacket1 0x2d602d6028602830⟩], [
    ⟨16, [
      ⟨extendPacket1 0xd3004e0061002b, extendPacket1 0xd001e0009000b, extendPacket1 0x606001e50050483⟩,
      ⟨extendPacket1 0x2e006c00db00db, extendPacket1 0xe0022000f000f, extendPacket1 0x18602a801860186⟩,
      ⟨extendPacket1 0x60000d00270005, extendPacket1 0x10002700150015, extendPacket1 0x550002d410a0505⟩,
      ⟨extendPacket1 0x10023002f002b, extendPacket1 0x1500290017000b, extendPacket1 0x55030310890000⟩,
      ⟨extendPacket1 0x9000c0061002b, extendPacket1 0x1700320009000b, extendPacket1 0x285019800000000⟩], [
      ⟨0, 1, extendPacket1 0x16b903bd417b060d⟩,
      ⟨0, 2, extendPacket1 0x1084008f0015158b⟩,
      ⟨0, 3, extendPacket1 0x282013f408b07bd⟩,
      ⟨0, 4, extendPacket1 0x7808a241030547⟩,
      ⟨0, 5, extendPacket1 0x1b000000000⟩,
      ⟨1, 2, extendPacket1 0x470b000050021386⟩,
      ⟨1, 3, extendPacket1 0x578202fa13960000⟩,
      ⟨1, 4, extendPacket1 0x780014713ee0000⟩,
      ⟨1, 5, extendPacket1 0x1c800000000⟩,
      ⟨2, 3, extendPacket1 0x5280008f029702bf⟩,
      ⟨2, 4, extendPacket1 0x7800f702820045⟩,
      ⟨2, 5, extendPacket1 0xf700000000⟩,
      ⟨3, 4, extendPacket1 0xf700000000⟩,
      ⟨3, 5, extendPacket1 0x8f00000000⟩,
      ⟨4, 5, extendPacket1 0x85500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x61001800080008, extendPacket1 0x5000400020002, extendPacket1 0x500561801e003300⟩,
      ⟨extendPacket1 0xdb006100d30023, extendPacket1 0xf0005000d0009, extendPacket1 0x18650051e003300⟩,
      ⟨extendPacket1 0xd2004f00080008, extendPacket1 0x18000b00020002, extendPacket1 0x4b00300300000000⟩,
      ⟨extendPacket1 0x2700db00080008, extendPacket1 0x19000d00020002, extendPacket1 0xa0a018600000000⟩,
      ⟨extendPacket1 0x2f001800080008, extendPacket1 0x1b000400020002, extendPacket1 0x1089000000000000⟩], [
      ⟨0, 1, extendPacket1 0x5a5720575c2a3516⟩,
      ⟨0, 2, extendPacket1 0x10f1619b52800000⟩,
      ⟨0, 3, extendPacket1 0xd231d00003794⟩,
      ⟨0, 4, extendPacket1 0x1c501c800000000⟩,
      ⟨1, 2, extendPacket1 0x528d10f14e210000⟩,
      ⟨1, 3, extendPacket1 0x500202821e23060d⟩,
      ⟨1, 4, extendPacket1 0x43c1000000000000⟩,
      ⟨2, 3, extendPacket1 0x28f100600000000⟩,
      ⟨2, 4, extendPacket1 0x114101c800000000⟩,
      ⟨3, 4, extendPacket1 0x282000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x47002e00460042, extendPacket1 0x9000e001c000c, extendPacket1 0x4b6180001e0066⟩,
      ⟨extendPacket1 0x4f0019004e004a, extendPacket1 0xb0011001e000e, extendPacket1 0x4b20c1001e0066⟩,
      ⟨extendPacket1 0x47000100460042, extendPacket1 0x90015001c000c, extendPacket1 0x414100000000⟩], [
      ⟨0, 1, extendPacket1 0x75211042640648⟩,
      ⟨0, 2, extendPacket1 0x619b52800000⟩,
      ⟨0, 3, extendPacket1 0x211000000780⟩,
      ⟨0, 4, extendPacket1 0x20a000000000⟩,
      ⟨1, 2, extendPacket1 0x420950025002003d⟩,
      ⟨1, 3, extendPacket1 0x5002128400150502⟩,
      ⟨1, 4, extendPacket1 0x6d0000⟩,
      ⟨2, 3, extendPacket1 0x5280420900000000⟩,
      ⟨2, 4, extendPacket1 0x414300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x800da00170047, extendPacket1 0x20018001d0019, extendPacket1 0x1e003480004b004b⟩,
      ⟨extendPacket1 0x26002f001f004f, extendPacket1 0xc001b001f001b, extendPacket1 0x1e001089004b004b⟩,
      ⟨extendPacket1 0x8001500170047, extendPacket1 0x20023001d0019, extendPacket1 0x240900000000⟩], [
      ⟨0, 1, extendPacket1 0x241242090675⟩,
      ⟨0, 2, extendPacket1 0x1b052800000⟩,
      ⟨0, 3, extendPacket1 0x361900000780⟩,
      ⟨0, 4, extendPacket1 0x252d00000000⟩,
      ⟨0, 5, extendPacket1 0x249d00000000⟩,
      ⟨1, 2, extendPacket1 0x5c1210f150020000⟩,
      ⟨1, 3, extendPacket1 0x4e14020d00000502⟩,
      ⟨1, 4, extendPacket1 0x8f006d003d⟩,
      ⟨1, 5, extendPacket1 0x8f00000000⟩,
      ⟨2, 3, extendPacket1 0x5280000000000000⟩,
      ⟨2, 4, extendPacket1 0x1c800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031

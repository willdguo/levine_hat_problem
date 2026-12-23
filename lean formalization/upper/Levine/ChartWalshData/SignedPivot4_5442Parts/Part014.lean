import Levine.ChartWalshData.SignedPivot4_5442Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5442

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5442 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x6f006f0052006e], 7, ![
    ⟨extendPacket0 0xb100b100f100f1, extendPacket0 0xa410a4120412041⟩,
    ⟨extendPacket0 0xc200c200d400c2, extendPacket0 0x122212220c281222⟩,
    ⟨extendPacket0 0xd400d400a800d4, extendPacket0 0xc280c2820800c28⟩,
    ⟨extendPacket0 0x80008000c20080, extendPacket0 0x5e445e4412225e44⟩,
    ⟨extendPacket0 0x90009000800090, extendPacket0 0x5e505e505e445e50⟩,
    ⟨extendPacket0 0xa800a800d000a8, extendPacket0 0x2080208074502080⟩,
    ⟨extendPacket0 0xe000e000a000e0, extendPacket0 0x750075005f007500⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb100b100ac0016, extendPacket0 0x1000100260006, extendPacket0 0xa410a411818140a⟩,
      ⟨extendPacket0 0x16001600a100a5, extendPacket0 0x600060031000d, extendPacket0 0x1e001e0000555028⟩,
      ⟨extendPacket0 0x310031000900a3, extendPacket0 0x9000900350013, extendPacket0 0x5005500528054422⟩,
      ⟨extendPacket0 0x210021001f0016, extendPacket0 0x110011003f0006, extendPacket0 0x4411441130480000⟩,
      ⟨extendPacket0 0xa100a100ac0016, extendPacket0 0x19001900260006, extendPacket0 0x55005500000000⟩], [
      ⟨0, 1, extendPacket0 0x135413542cfe1116⟩,
      ⟨0, 2, extendPacket0 0xd540d540055051c⟩,
      ⟨0, 3, extendPacket0 0x242024231f80000⟩,
      ⟨0, 4, extendPacket0 0x242024200000000⟩,
      ⟨0, 5, extendPacket0 0x51c0000⟩,
      ⟨1, 2, extendPacket0 0x1e001e000000002a⟩,
      ⟨1, 3, extendPacket0 0x13011301051c5241⟩,
      ⟨1, 4, extendPacket0 0x26802680c3a0243⟩,
      ⟨1, 5, extendPacket0 0x5360000⟩,
      ⟨2, 3, extendPacket0 0x416b⟩,
      ⟨2, 4, extendPacket0 0x563056300550563⟩,
      ⟨2, 5, extendPacket0 0x550000⟩,
      ⟨3, 4, extendPacket0 0x4114411414204302⟩,
      ⟨3, 5, extendPacket0 0x32c0000⟩,
      ⟨4, 5, extendPacket0 0x61a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6000600a50006, extendPacket0 0x1e001e0013001e, extendPacket0 0x606060642240a0a⟩,
      ⟨extendPacket0 0xf000f000d001b, extendPacket0 0x2700270017002b, extendPacket0 0x4830483028508a2⟩,
      ⟨extendPacket0 0x90009001b000d, extendPacket0 0x390039001d002d, extendPacket0 0x285028540a102a8⟩], [
      ⟨0, 1, extendPacket0 0xa5f0a5f209123c2⟩,
      ⟨0, 2, extendPacket0 0x550055000029c8⟩,
      ⟨0, 3, extendPacket0 0x217021720910000⟩,
      ⟨0, 4, extendPacket0 0x70b070b00000000⟩,
      ⟨0, 5, extendPacket0 0x242024200000000⟩,
      ⟨1, 2, extendPacket0 0x1e001e002091002a⟩,
      ⟨1, 3, extendPacket0 0x217021706300000⟩,
      ⟨1, 4, extendPacket0 0x242024242120243⟩,
      ⟨1, 5, extendPacket0 0x21aa21aa00002397⟩,
      ⟨1, 6, extendPacket0 0x249c249c00000000⟩,
      ⟨2, 3, extendPacket0 0x55005523bd0000⟩,
      ⟨2, 4, extendPacket0 0x41140849⟩,
      ⟨2, 5, extendPacket0 0x24b624b60000299d⟩,
      ⟨2, 6, extendPacket0 0x3096309600000000⟩,
      ⟨3, 4, extendPacket0 0x44080000⟩,
      ⟨3, 5, extendPacket0 0x21d521d500000000⟩,
      ⟨3, 6, extendPacket0 0x24c924c900000000⟩,
      ⟨4, 5, extendPacket0 0x2180218000000000⟩,
      ⟨4, 6, extendPacket0 0x24c924c900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa700a70016000b, extendPacket0 0x70007000a0033, extendPacket0 0x144114410a0a40a1⟩,
      ⟨extendPacket0 0xa200a20004001d, extendPacket0 0x4a004a00220035, extendPacket0 0x11441144282840a1⟩,
      ⟨extendPacket0 0x500050012000b, extendPacket0 0x4d004d00280033, extendPacket0 0x505050522220000⟩], [
      ⟨0, 1, extendPacket0 0x1921192120c42181⟩,
      ⟨0, 2, extendPacket0 0x774077400002181⟩,
      ⟨0, 3, extendPacket0 0x55005520c40000⟩,
      ⟨0, 6, extendPacket0 0x549054900000000⟩,
      ⟨1, 2, extendPacket0 0x1e001e0000000720⟩,
      ⟨1, 3, extendPacket0 0x113c113c0c3a4408⟩,
      ⟨1, 4, extendPacket0 0x3530000⟩,
      ⟨1, 5, extendPacket0 0x90c2181⟩,
      ⟨1, 6, extendPacket0 0x113c113c00000000⟩,
      ⟨2, 3, extendPacket0 0x536053600004302⟩,
      ⟨2, 5, extendPacket0 0x2181⟩,
      ⟨2, 6, extendPacket0 0x536053600000000⟩,
      ⟨3, 4, extendPacket0 0x5490000⟩,
      ⟨3, 5, extendPacket0 0x3060000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5442

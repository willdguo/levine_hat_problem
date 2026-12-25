import Levine.ChartWalshData.SignedPivot5_811Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot5_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0xd40024], 8, ![
    ⟨extendPacket3 0x1710151, extendPacket3 0x30013011⟩,
    ⟨extendPacket3 0x1920192, extendPacket3 0x8220822⟩,
    ⟨extendPacket3 0x1c801c8, extendPacket3 0x10801080⟩,
    ⟨extendPacket3 0x900010, extendPacket3 0xa440004⟩,
    ⟨extendPacket3 0x2000a4, extendPacket3 0x107228⟩,
    ⟨extendPacket3 0xa40080, extendPacket3 0x72280a40⟩,
    ⟨extendPacket3 0xc000c0, extendPacket3 0xb000b00⟩,
    ⟨extendPacket3 0x1000100, extendPacket3 0x64006400⟩], [
    ⟨16, [
      ⟨extendPacket3 0x5a01e5, extendPacket3 0x60019, extendPacket3 0x8a24209⟩,
      ⟨extendPacket3 0x1e1002d, extendPacket3 0x9001d, extendPacket3 0xa415280⟩,
      ⟨extendPacket3 0x1d50009, extendPacket3 0x21002d, extendPacket3 0x42090891⟩,
      ⟨extendPacket3 0x470024, extendPacket3 0x230030, extendPacket3 0x48032828⟩,
      ⟨extendPacket3 0x1d01cb, extendPacket3 0x250047, extendPacket3 0x40a10033⟩,
      ⟨extendPacket3 0x340013, extendPacket3 0x28004b, extendPacket3 0x48483003⟩], [
      ⟨0, 1, extendPacket3 0x198f2d70⟩,
      ⟨0, 2, extendPacket3 0x10890000⟩,
      ⟨0, 3, extendPacket3 0x19cb3491⟩,
      ⟨0, 4, extendPacket3 0x2409⟩,
      ⟨0, 5, extendPacket3 0x54ab3491⟩,
      ⟨0, 6, extendPacket3 0x2418⟩,
      ⟨1, 2, extendPacket3 0x198f0942⟩,
      ⟨1, 3, extendPacket3 0x942⟩,
      ⟨1, 4, extendPacket3 0x19e1⟩,
      ⟨1, 5, extendPacket3 0x44220000⟩,
      ⟨2, 4, extendPacket3 0x57e3⟩,
      ⟨2, 5, extendPacket3 0x54811089⟩,
      ⟨3, 4, extendPacket3 0x1089⟩,
      ⟨3, 5, extendPacket3 0x57c90000⟩,
      ⟨4, 5, extendPacket3 0x2a⟩,
      ⟨4, 6, extendPacket3 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1020089, extendPacket3 0xa000d, extendPacket3 0x662094⟩,
      ⟨extendPacket3 0x29004a, extendPacket3 0xd000e, extendPacket3 0x2a8010a4⟩,
      ⟨extendPacket3 0x3d01c1, extendPacket3 0x350029, extendPacket3 0x52800055⟩,
      ⟨extendPacket3 0x140102, extendPacket3 0x38002a, extendPacket3 0x18600066⟩,
      ⟨extendPacket3 0x4e0003, extendPacket3 0x3e0043, extendPacket3 0x60063003⟩], [
      ⟨0, 1, extendPacket3 0x3dac2423⟩,
      ⟨0, 2, extendPacket3 0x1098⟩,
      ⟨0, 3, extendPacket3 0x2409⟩,
      ⟨0, 4, extendPacket3 0x34800362⟩,
      ⟨0, 5, extendPacket3 0x70a20359⟩,
      ⟨0, 6, extendPacket3 0x2409⟩,
      ⟨1, 2, extendPacket3 0x2a1089⟩,
      ⟨1, 3, extendPacket3 0x348002a⟩,
      ⟨1, 4, extendPacket3 0x2a13c1⟩,
      ⟨1, 5, extendPacket3 0x57a70362⟩,
      ⟨1, 6, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x198f0000⟩,
      ⟨2, 4, extendPacket3 0x10892423⟩,
      ⟨2, 5, extendPacket3 0x10a30000⟩,
      ⟨3, 4, extendPacket3 0xa4e10a3⟩,
      ⟨3, 5, extendPacket3 0x4e460000⟩,
      ⟨4, 6, extendPacket3 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1c1005a, extendPacket3 0x190006, extendPacket3 0x280508a2⟩,
      ⟨extendPacket3 0x9003d, extendPacket3 0x1d0015, extendPacket3 0x2851221⟩,
      ⟨extendPacket3 0x230043, extendPacket3 0x430023, extendPacket3 0x33001212⟩,
      ⟨extendPacket3 0x1080019, extendPacket3 0x440025, extendPacket3 0x19800891⟩], [
      ⟨0, 1, extendPacket3 0x348019da⟩,
      ⟨0, 2, extendPacket3 0x10891098⟩,
      ⟨0, 3, extendPacket3 0x3e8a0000⟩,
      ⟨0, 4, extendPacket3 0x348010a3⟩,
      ⟨0, 5, extendPacket3 0x1089⟩,
      ⟨0, 6, extendPacket3 0x378c0000⟩,
      ⟨1, 2, extendPacket3 0x10a3⟩,
      ⟨1, 4, extendPacket3 0x19e1⟩,
      ⟨1, 5, extendPacket3 0xa0a⟩,
      ⟨1, 6, extendPacket3 0x30c0000⟩,
      ⟨2, 3, extendPacket3 0x198f0000⟩,
      ⟨2, 4, extendPacket3 0x10890362⟩,
      ⟨2, 5, extendPacket3 0x1089⟩,
      ⟨2, 6, extendPacket3 0x13850000⟩,
      ⟨3, 4, extendPacket3 0xa0a0000⟩,
      ⟨3, 6, extendPacket3 0xa0a0000⟩,
      ⟨4, 5, extendPacket3 0x1a83⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_811

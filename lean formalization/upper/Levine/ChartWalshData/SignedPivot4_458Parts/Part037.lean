import Levine.ChartWalshData.SignedPivot4_458Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0xe100ed00e900a4], 7, ![
    ⟨extendPacket5 0xb200b200b20051, extendPacket5 0x7e027e027e025401⟩,
    ⟨extendPacket5 0xa4005100ec00b2, extendPacket5 0x601854011ec87e02⟩,
    ⟨extendPacket5 0xc8002400510008, extendPacket5 0x6680784854017f80⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x4000400040004⟩,
    ⟨extendPacket5 0x51004800480024, extendPacket5 0x54017ed07ed07848⟩,
    ⟨extendPacket5 0xa000a000a00040, extendPacket5 0x1860186018600150⟩,
    ⟨extendPacket5 0xc000c000c000a0, extendPacket5 0x1900190019001860⟩], [
    ⟨16, [
      ⟨extendPacket5 0xa40024001f0018, extendPacket5 0x20004000f000c, extendPacket5 0x6018484824092d00⟩,
      ⟨extendPacket5 0xc8001900190019, extendPacket5 0x4001200140025, extendPacket5 0x6600285022112850⟩,
      ⟨extendPacket5 0x6006c00060001, extendPacket5 0xb0014001b0029, extendPacket5 0x1e061806180550⟩,
      ⟨extendPacket5 0x6a0012001f0018, extendPacket5 0xd0021000f000c, extendPacket5 0x1806660000000000⟩,
      ⟨extendPacket5 0x410024001f0018, extendPacket5 0x180004000f000c, extendPacket5 0x5005000000000000⟩,
      ⟨extendPacket5 0x3b0024001f0018, extendPacket5 0x1d0004000f000c, extendPacket5 0x4c80000000000000⟩,
      ⟨extendPacket5 0x2d0024001f0018, extendPacket5 0x1e0004000f000c, extendPacket5 0x285000000000000⟩], [
      ⟨0, 1, extendPacket5 0x649a292024713620⟩,
      ⟨0, 2, extendPacket5 0x208a4f2006010312⟩,
      ⟨0, 3, extendPacket5 0x601000024090000⟩,
      ⟨0, 4, extendPacket5 0x1e002f2122701c82⟩,
      ⟨0, 5, extendPacket5 0x660000000000⟩,
      ⟨1, 2, extendPacket5 0x2820000041b0c29⟩,
      ⟨1, 3, extendPacket5 0x18000002622820⟩,
      ⟨1, 4, extendPacket5 0x4830078021a1e00⟩,
      ⟨1, 5, extendPacket5 0x2e21⟩,
      ⟨2, 3, extendPacket5 0x41b0000⟩,
      ⟨2, 4, extendPacket5 0x11230078041b0a50⟩,
      ⟨2, 5, extendPacket5 0x312⟩,
      ⟨3, 4, extendPacket5 0x780000⟩,
      ⟨3, 5, extendPacket5 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x6c003d0009002c, extendPacket5 0x60016001c0014, extendPacket5 0x618108920c104c8⟩,
      ⟨extendPacket5 0xb4003600120009, extendPacket5 0xa00250021002d, extendPacket5 0x6018140a244220c1⟩,
      ⟨extendPacket5 0x12000b000b0035, extendPacket5 0x21003300350031, extendPacket5 0x4242048304832409⟩,
      ⟨extendPacket5 0x39003d0009002c, extendPacket5 0x340016001c0014, extendPacket5 0x20c1000000000000⟩,
      ⟨extendPacket5 0x2f003d0009002c, extendPacket5 0x370016001c0014, extendPacket5 0x483000000000000⟩], [
      ⟨0, 1, extendPacket5 0x648204130bc00000⟩,
      ⟨0, 2, extendPacket5 0x3e8a1c6a26130483⟩,
      ⟨0, 3, extendPacket5 0x6001000024090483⟩,
      ⟨0, 4, extendPacket5 0x332b1c82266b04fb⟩,
      ⟨0, 5, extendPacket5 0x73c037582f510000⟩,
      ⟨1, 2, extendPacket5 0x29a113b02622820⟩,
      ⟨1, 3, extendPacket5 0x18000000e02e21⟩,
      ⟨1, 4, extendPacket5 0x483000002622e21⟩,
      ⟨1, 5, extendPacket5 0x4130bc00601⟩,
      ⟨2, 3, extendPacket5 0x41b0282⟩,
      ⟨2, 4, extendPacket5 0x172209aa00000bb8⟩,
      ⟨2, 5, extendPacket5 0x942201a041b0282⟩,
      ⟨3, 4, extendPacket5 0x8d2⟩,
      ⟨4, 5, extendPacket5 0x15c00282000001e8⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x160009000f0008, extendPacket5 0x3001a00070004, extendPacket5 0x140a20c1140a5500⟩,
      ⟨extendPacket5 0x2b000200160011, extendPacket5 0x15002900130021, extendPacket5 0x4832442140a5500⟩,
      ⟨extendPacket5 0x3d002f000f0008, extendPacket5 0x16003700070004, extendPacket5 0x1089048300000000⟩], [
      ⟨0, 1, extendPacket5 0x208a2d3322701e00⟩,
      ⟨0, 2, extendPacket5 0x208a0212173a5332⟩,
      ⟨0, 3, extendPacket5 0x93a00000000⟩,
      ⟨0, 4, extendPacket5 0x332b2da317421c82⟩,
      ⟨0, 5, extendPacket5 0x2f5900005020⟩,
      ⟨1, 2, extendPacket5 0x208a0d51021a0c29⟩,
      ⟨1, 3, extendPacket5 0x41300000000⟩,
      ⟨1, 4, extendPacket5 0x2409000022081e00⟩,
      ⟨1, 5, extendPacket5 0x41300000601⟩,
      ⟨2, 3, extendPacket5 0x94200000000⟩,
      ⟨2, 4, extendPacket5 0x17220bc000000a50⟩,
      ⟨2, 5, extendPacket5 0x9420000036a⟩,
      ⟨3, 4, extendPacket5 0xe800000000⟩,
      ⟨4, 5, extendPacket5 0x28200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_458

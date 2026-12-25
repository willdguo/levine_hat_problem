import Levine.ChartWalshData.SignedPivot4_303Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_303

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 1 0

def packet8 : Section.Packet :=
  ⟨1, masks 8 1 [0xb800bc], 7, ![
    ⟨extendPacket8 0x310031, extendPacket8 0x55415541⟩,
    ⟨extendPacket8 0x920092, extendPacket8 0x75027502⟩,
    ⟨extendPacket8 0xa40064, extendPacket8 0x6b087d08⟩,
    ⟨extendPacket8 0xd000d0, extendPacket8 0x16041604⟩,
    ⟨extendPacket8 0xe000e0, extendPacket8 0x16101610⟩,
    ⟨extendPacket8 0x400040, extendPacket8 0x5600560⟩,
    ⟨extendPacket8 0xc800c8, extendPacket8 0x69806980⟩], [
    ⟨16, [
      ⟨extendPacket8 0x360031, extendPacket8 0x60001, extendPacket8 0xa0a1441⟩,
      ⟨extendPacket8 0x10026, extendPacket8 0x19000e, extendPacket8 0x5050606⟩,
      ⟨extendPacket8 0x60016, extendPacket8 0x1e0016, extendPacket8 0x6061212⟩,
      ⟨extendPacket8 0x50001, extendPacket8 0x2d0019, extendPacket8 0x9090055⟩], [
      ⟨0, 1, extendPacket8 0x24dc1420⟩,
      ⟨0, 2, extendPacket8 0x2e291420⟩,
      ⟨0, 3, extendPacket8 0x21c05f5⟩,
      ⟨0, 4, extendPacket8 0x1ab11d5⟩,
      ⟨0, 5, extendPacket8 0x10170000⟩,
      ⟨1, 2, extendPacket8 0xf080000⟩,
      ⟨1, 3, extendPacket8 0x3b703bf⟩,
      ⟨1, 4, extendPacket8 0x1ab03bf⟩,
      ⟨1, 5, extendPacket8 0x11dd0000⟩,
      ⟨2, 3, extendPacket8 0xb3f0214⟩,
      ⟨2, 4, extendPacket8 0x7800214⟩,
      ⟨2, 5, extendPacket8 0x8880000⟩,
      ⟨3, 4, extendPacket8 0x214⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x310017, extendPacket8 0x1000f, extendPacket8 0x41414848⟩,
      ⟨extendPacket8 0x20024, extendPacket8 0x2a0024, extendPacket8 0x60604848⟩,
      ⟨extendPacket8 0x330017, extendPacket8 0x2b000f, extendPacket8 0x21210000⟩], [
      ⟨0, 1, extendPacket8 0x60014120⟩,
      ⟨0, 2, extendPacket8 0x888⟩,
      ⟨0, 3, extendPacket8 0x414140ea⟩,
      ⟨0, 5, extendPacket8 0x50fd515e⟩,
      ⟨1, 2, extendPacket8 0x888⟩,
      ⟨1, 5, extendPacket8 0x11dd11d5⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x370027, extendPacket8 0x1f0017, extendPacket8 0x3030909⟩,
      ⟨extendPacket8 0x320015, extendPacket8 0x320025, extendPacket8 0x22220909⟩,
      ⟨extendPacket8 0x30027, extendPacket8 0x330017, extendPacket8 0x21210000⟩], [
      ⟨0, 1, extendPacket8 0x1ca0061⟩,
      ⟨0, 2, extendPacket8 0x22f70000⟩,
      ⟨0, 3, extendPacket8 0x1ab0000⟩,
      ⟨0, 4, extendPacket8 0x1ab⟩,
      ⟨0, 5, extendPacket8 0x1ab101f⟩,
      ⟨1, 2, extendPacket8 0x4370888⟩,
      ⟨1, 3, extendPacket8 0x1ab0000⟩,
      ⟨1, 5, extendPacket8 0x1ca11d5⟩,
      ⟨2, 3, extendPacket8 0x7800000⟩,
      ⟨2, 4, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x3d60888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x70002, extendPacket8 0x7002a, extendPacket8 0x48482222⟩,
      ⟨extendPacket8 0x340033, extendPacket8 0x2c002b, extendPacket8 0x48482222⟩], [
      ⟨0, 1, extendPacket8 0x4120208a⟩,
      ⟨0, 2, extendPacket8 0x8880000⟩,
      ⟨0, 3, extendPacket8 0x40ea064a⟩,
      ⟨0, 5, extendPacket8 0x51561420⟩,
      ⟨1, 2, extendPacket8 0x8880000⟩,
      ⟨1, 5, extendPacket8 0x11dd0000⟩,
      ⟨2, 3, extendPacket8 0x8880000⟩,
      ⟨2, 5, extendPacket8 0x8880000⟩,
      ⟨3, 5, extendPacket8 0x1441⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x40032, extendPacket8 0x340032, extendPacket8 0x28282222⟩,
      ⟨extendPacket8 0x350003, extendPacket8 0x350033, extendPacket8 0x28282222⟩], [
      ⟨0, 1, extendPacket8 0x2140208a⟩,
      ⟨0, 2, extendPacket8 0x8880000⟩,
      ⟨0, 3, extendPacket8 0x64a⟩,
      ⟨0, 5, extendPacket8 0x11bc1420⟩,
      ⟨1, 5, extendPacket8 0x11dd0000⟩,
      ⟨3, 5, extendPacket8 0x1441⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_303

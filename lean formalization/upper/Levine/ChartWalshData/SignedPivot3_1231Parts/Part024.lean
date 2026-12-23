import Levine.ChartWalshData.SignedPivot3_1231Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot3_1231

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x30005], 6, ![
    ⟨extendPacket2 0x430052, extendPacket2 0x37036202⟩,
    ⟨extendPacket2 0x340025, extendPacket2 0x79082c09⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x1240124⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x4300430⟩,
    ⟨extendPacket2 0x700070, extendPacket2 0x5400540⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8000d, extendPacket2 0x4000e, extendPacket2 0x4b005005⟩,
      ⟨extendPacket2 0x4b0007, extendPacket2 0x50023, extendPacket2 0x48034803⟩,
      ⟨extendPacket2 0x7000a, extendPacket2 0x23002d, extendPacket2 0x3031806⟩], [
      ⟨0, 1, extendPacket2 0x4e530653⟩,
      ⟨0, 2, extendPacket2 0x34f5517⟩,
      ⟨0, 3, extendPacket2 0x6347⟩,
      ⟨0, 4, extendPacket2 0x2201⟩,
      ⟨0, 5, extendPacket2 0x120b4200⟩,
      ⟨1, 2, extendPacket2 0x1b47⟩,
      ⟨1, 3, extendPacket2 0x2ce7⟩,
      ⟨1, 4, extendPacket2 0x2466⟩,
      ⟨1, 5, extendPacket2 0x15950515⟩,
      ⟨2, 3, extendPacket2 0x372⟩,
      ⟨2, 4, extendPacket2 0x667⟩,
      ⟨2, 5, extendPacket2 0x1717⟩,
      ⟨3, 5, extendPacket2 0x515⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x30008, extendPacket2 0x110004, extendPacket2 0x3302d00⟩,
      ⟨extendPacket2 0x4c0005, extendPacket2 0x26000a, extendPacket2 0x3482d00⟩,
      ⟨extendPacket2 0xc0008, extendPacket2 0x360004, extendPacket2 0x780000⟩], [
      ⟨0, 1, extendPacket2 0x6500000⟩,
      ⟨0, 2, extendPacket2 0x34c0000⟩,
      ⟨0, 3, extendPacket2 0x2201⟩,
      ⟨0, 4, extendPacket2 0x3782201⟩,
      ⟨0, 5, extendPacket2 0x12080000⟩,
      ⟨1, 2, extendPacket2 0x2802⟩,
      ⟨1, 3, extendPacket2 0xda0⟩,
      ⟨1, 4, extendPacket2 0x1f92466⟩,
      ⟨1, 5, extendPacket2 0x15950000⟩,
      ⟨2, 3, extendPacket2 0x372⟩,
      ⟨2, 4, extendPacket2 0x340667⟩,
      ⟨4, 5, extendPacket2 0x1f90000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xf002a, extendPacket2 0x270025, extendPacket2 0x304810c2⟩,
      ⟨extendPacket2 0x4000f, extendPacket2 0x320027, extendPacket2 0x1860004b⟩,
      ⟨extendPacket2 0x43005a, extendPacket2 0x10005, extendPacket2 0x3031980⟩,
      ⟨extendPacket2 0x630057, extendPacket2 0x9000b, extendPacket2 0x22220909⟩,
      ⟨extendPacket2 0x57002a, extendPacket2 0xb0025, extendPacket2 0x9090000⟩], [
      ⟨0, 1, extendPacket2 0x2e510282⟩,
      ⟨0, 2, extendPacket2 0x30000000⟩,
      ⟨0, 3, extendPacket2 0x337b2201⟩,
      ⟨0, 4, extendPacket2 0x11442201⟩,
      ⟨0, 5, extendPacket2 0x334c0000⟩,
      ⟨1, 2, extendPacket2 0x34c0f1f⟩,
      ⟨1, 3, extendPacket2 0x19f829fb⟩,
      ⟨1, 4, extendPacket2 0x9452466⟩,
      ⟨1, 5, extendPacket2 0x1d1d01cd⟩,
      ⟨2, 3, extendPacket2 0x372⟩,
      ⟨2, 4, extendPacket2 0x667⟩,
      ⟨2, 5, extendPacket2 0x34c1080⟩,
      ⟨3, 4, extendPacket2 0x5280000⟩,
      ⟨3, 5, extendPacket2 0x5280000⟩,
      ⟨4, 5, extendPacket2 0x1cd0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x340077, extendPacket2 0x20003, extendPacket2 0x78000a0a⟩,
      ⟨extendPacket2 0x28002d, extendPacket2 0xc0006, extendPacket2 0x66001089⟩,
      ⟨extendPacket2 0x1c007f, extendPacket2 0xe0007, extendPacket2 0x7803003⟩,
      ⟨extendPacket2 0x480028, extendPacket2 0x14000c, extendPacket2 0x19802a80⟩], [
      ⟨0, 1, extendPacket2 0x30002a89⟩,
      ⟨0, 2, extendPacket2 0x30001202⟩,
      ⟨0, 3, extendPacket2 0x22080000⟩,
      ⟨0, 4, extendPacket2 0x11440000⟩,
      ⟨1, 2, extendPacket2 0x4a810888⟩,
      ⟨1, 3, extendPacket2 0x41712802⟩,
      ⟨1, 4, extendPacket2 0xda00000⟩,
      ⟨2, 3, extendPacket2 0x2810282⟩,
      ⟨2, 4, extendPacket2 0x1cd0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb0025, extendPacket2 0x150002, extendPacket2 0x40a12409⟩,
      ⟨extendPacket2 0x7c0012, extendPacket2 0x160011, extendPacket2 0x2a84422⟩,
      ⟨extendPacket2 0x770065, extendPacket2 0x30012, extendPacket2 0x42092828⟩,
      ⟨extendPacket2 0xb0037, extendPacket2 0x150013, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x1cd4803⟩,
      ⟨0, 2, extendPacket2 0x2810515⟩,
      ⟨0, 3, extendPacket2 0x117001f0⟩,
      ⟨0, 4, extendPacket2 0x2810000⟩,
      ⟨1, 2, extendPacket2 0x40880000⟩,
      ⟨1, 3, extendPacket2 0x11700000⟩,
      ⟨1, 4, extendPacket2 0x4088246f⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x7f0002, extendPacket2 0x70029, extendPacket2 0x208a6006⟩,
      ⟨extendPacket2 0x140072, extendPacket2 0xa0009, extendPacket2 0x28286006⟩,
      ⟨extendPacket2 0x6b0002, extendPacket2 0xd0029, extendPacket2 0x8a20000⟩], [
      ⟨0, 1, extendPacket2 0xc5a0000⟩,
      ⟨0, 2, extendPacket2 0x21440000⟩,
      ⟨0, 3, extendPacket2 0x31fa2201⟩,
      ⟨0, 4, extendPacket2 0x2201⟩,
      ⟨0, 5, extendPacket2 0x4082⟩,
      ⟨1, 2, extendPacket2 0x8880000⟩,
      ⟨1, 3, extendPacket2 0x108925a2⟩,
      ⟨1, 4, extendPacket2 0x4e52466⟩,
      ⟨1, 5, extendPacket2 0x2596⟩,
      ⟨2, 3, extendPacket2 0x1f90372⟩,
      ⟨2, 4, extendPacket2 0x667⟩,
      ⟨2, 5, extendPacket2 0x515⟩,
      ⟨3, 5, extendPacket2 0x515⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1231

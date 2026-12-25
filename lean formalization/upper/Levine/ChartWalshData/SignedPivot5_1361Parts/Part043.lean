import Levine.ChartWalshData.SignedPivot5_1361Parts.Part042

namespace Levine.ChartWalshPrice.SignedPivot5_1361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 9 1 0

def packet7 : Section.Packet :=
  ⟨1, masks 9 1 [0xcc001c], 8, ![
    ⟨extendPacket7 0x1110099, extendPacket7 0x51012881⟩,
    ⟨extendPacket7 0x132013a, extendPacket7 0x62021d82⟩,
    ⟨extendPacket7 0x6401ec, extendPacket7 0x79080088⟩,
    ⟨extendPacket7 0x100198, extendPacket7 0x47984⟩,
    ⟨extendPacket7 0xc00140, extendPacket7 0x3100510⟩,
    ⟨extendPacket7 0x1c00040, extendPacket7 0x7400140⟩,
    ⟨extendPacket7 0xe00160, extendPacket7 0x3200520⟩,
    ⟨extendPacket7 0x1880180, extendPacket7 0x79800600⟩], [
    ⟨16, [
      ⟨extendPacket7 0xe301e2, extendPacket7 0x13001a, extendPacket7 0x30032112⟩,
      ⟨extendPacket7 0x187004e, extendPacket7 0x27003e, extendPacket7 0x410a2094⟩,
      ⟨extendPacket7 0x1005a, extendPacket7 0x390042, extendPacket7 0x111108a2⟩,
      ⟨extendPacket7 0x220015, extendPacket7 0x3a0045, extendPacket7 0x66000909⟩,
      ⟨extendPacket7 0x46018d, extendPacket7 0x3e004d, extendPacket7 0x618002d⟩], [
      ⟨0, 1, extendPacket7 0x53890888⟩,
      ⟨0, 2, extendPacket7 0x208a2802⟩,
      ⟨0, 3, extendPacket7 0x1089008f⟩,
      ⟨0, 4, extendPacket7 0x2720000⟩,
      ⟨0, 5, extendPacket7 0x1089208a⟩,
      ⟨0, 6, extendPacket7 0x176⟩,
      ⟨1, 2, extendPacket7 0x41720000⟩,
      ⟨1, 3, extendPacket7 0x6001008f⟩,
      ⟨1, 4, extendPacket7 0x4172008f⟩,
      ⟨1, 5, extendPacket7 0x208a06bd⟩,
      ⟨1, 6, extendPacket7 0x176⟩,
      ⟨2, 3, extendPacket7 0x1f901f9⟩,
      ⟨2, 4, extendPacket7 0x1f90176⟩,
      ⟨2, 5, extendPacket7 0x6320000⟩,
      ⟨2, 6, extendPacket7 0x176⟩,
      ⟨3, 4, extendPacket7 0x744⟩,
      ⟨3, 5, extendPacket7 0x8f⟩,
      ⟨3, 6, extendPacket7 0x6bd⟩,
      ⟨4, 5, extendPacket7 0x632⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x230196, extendPacket7 0x30016, extendPacket7 0x33001818⟩,
      ⟨extendPacket7 0x470041, extendPacket7 0x70019, extendPacket7 0xa0a4411⟩,
      ⟨extendPacket7 0x1f201e3, extendPacket7 0x120023, extendPacket7 0x21121441⟩,
      ⟨extendPacket7 0x1960034, extendPacket7 0x16002c, extendPacket7 0x18184848⟩], [
      ⟨0, 1, extendPacket7 0x638a1801⟩,
      ⟨0, 2, extendPacket7 0x588a0000⟩,
      ⟨0, 3, extendPacket7 0x4803⟩,
      ⟨0, 4, extendPacket7 0x13020971⟩,
      ⟨0, 5, extendPacket7 0x971⟩,
      ⟨1, 2, extendPacket7 0x41721089⟩,
      ⟨1, 3, extendPacket7 0x1f9⟩,
      ⟨1, 4, extendPacket7 0x208a1634⟩,
      ⟨1, 5, extendPacket7 0x17cd⟩,
      ⟨2, 3, extendPacket7 0x408b⟩,
      ⟨2, 4, extendPacket7 0xafa01f9⟩,
      ⟨2, 5, extendPacket7 0x1f9⟩,
      ⟨3, 4, extendPacket7 0x46b9⟩,
      ⟨3, 5, extendPacket7 0x4172⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x101004f, extendPacket7 0x90007, extendPacket7 0x5005208a⟩,
      ⟨extendPacket7 0x165003b, extendPacket7 0xd000b, extendPacket7 0x28050483⟩,
      ⟨extendPacket7 0x1e20035, extendPacket7 0x1a0015, extendPacket7 0x60062409⟩,
      ⟨extendPacket7 0x186004f, extendPacket7 0x1e0007, extendPacket7 0x18060000⟩], [
      ⟨0, 1, extendPacket7 0x338801f9⟩,
      ⟨0, 2, extendPacket7 0x59730807⟩,
      ⟨0, 3, extendPacket7 0x1f9⟩,
      ⟨0, 4, extendPacket7 0x13022005⟩,
      ⟨1, 2, extendPacket7 0x6b020eba⟩,
      ⟨1, 3, extendPacket7 0x2173⟩,
      ⟨1, 4, extendPacket7 0x60010744⟩,
      ⟨2, 4, extendPacket7 0xb03008f⟩,
      ⟨3, 4, extendPacket7 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3300ac, extendPacket7 0xb0014, extendPacket7 0x3030198⟩,
      ⟨extendPacket7 0x1e3000f, extendPacket7 0x230027, extendPacket7 0x144104c8⟩,
      ⟨extendPacket7 0x110001, extendPacket7 0x310039, extendPacket7 0x55000550⟩,
      ⟨extendPacket7 0x3200ac, extendPacket7 0x320014, extendPacket7 0x42420000⟩], [
      ⟨0, 1, extendPacket7 0x50020000⟩,
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨0, 3, extendPacket7 0x1f90000⟩,
      ⟨0, 4, extendPacket7 0x13020176⟩,
      ⟨0, 5, extendPacket7 0x1f90000⟩,
      ⟨1, 2, extendPacket7 0xfcc⟩,
      ⟨1, 3, extendPacket7 0x2720000⟩,
      ⟨1, 4, extendPacket7 0x38b0744⟩,
      ⟨1, 5, extendPacket7 0x63201f9⟩,
      ⟨2, 4, extendPacket7 0x1f9⟩,
      ⟨2, 5, extendPacket7 0x1f9⟩,
      ⟨3, 4, extendPacket7 0x632⟩,
      ⟨3, 5, extendPacket7 0x1f9⟩,
      ⟨4, 5, extendPacket7 0x4400176⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xc3000e, extendPacket7 0x43001e, extendPacket7 0x30030198⟩,
      ⟨extendPacket7 0x18500ec, extendPacket7 0x4d0034, extendPacket7 0x90904c8⟩,
      ⟨extendPacket7 0x301ed, extendPacket7 0x53003d, extendPacket7 0x11220550⟩,
      ⟨extendPacket7 0x44000e, extendPacket7 0x54001e, extendPacket7 0x28280000⟩], [
      ⟨0, 1, extendPacket7 0x1f90744⟩,
      ⟨0, 2, extendPacket7 0x29fb0000⟩,
      ⟨0, 3, extendPacket7 0x1f90000⟩,
      ⟨0, 4, extendPacket7 0x13020176⟩,
      ⟨0, 5, extendPacket7 0x176⟩,
      ⟨0, 6, extendPacket7 0x2720000⟩,
      ⟨1, 2, extendPacket7 0x230101f9⟩,
      ⟨1, 4, extendPacket7 0x208a01f9⟩,
      ⟨1, 5, extendPacket7 0x6bd⟩,
      ⟨1, 6, extendPacket7 0x1f90000⟩,
      ⟨2, 3, extendPacket7 0x88801f9⟩,
      ⟨2, 4, extendPacket7 0x8880000⟩,
      ⟨2, 5, extendPacket7 0x8f⟩,
      ⟨2, 6, extendPacket7 0x2720000⟩,
      ⟨3, 4, extendPacket7 0x7cb⟩,
      ⟨3, 5, extendPacket7 0x1f9⟩,
      ⟨4, 5, extendPacket7 0x632⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x130183, extendPacket7 0x5b0053, extendPacket7 0x33000033⟩,
      ⟨extendPacket7 0x31001b, extendPacket7 0x61005b, extendPacket7 0x55000033⟩,
      ⟨extendPacket7 0x120183, extendPacket7 0x620053, extendPacket7 0x66000000⟩], [
      ⟨0, 1, extendPacket7 0x708821fc⟩,
      ⟨0, 3, extendPacket7 0x117001f9⟩,
      ⟨0, 4, extendPacket7 0x13020000⟩,
      ⟨0, 5, extendPacket7 0x15300000⟩,
      ⟨1, 3, extendPacket7 0x22f8208a⟩,
      ⟨1, 4, extendPacket7 0x23010000⟩,
      ⟨1, 5, extendPacket7 0x26b80000⟩,
      ⟨3, 4, extendPacket7 0x632⟩,
      ⟨3, 6, extendPacket7 0x632⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1361

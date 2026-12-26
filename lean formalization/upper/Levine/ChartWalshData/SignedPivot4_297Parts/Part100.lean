import Levine.ChartWalshData.SignedPivot4_297Parts.Part099

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket15 := widen 8 0 0

def packet15 : Section.Packet :=
  ⟨0, masks 8 0 [0x39], 7, ![
    ⟨extendPacket15 0x9a, extendPacket15 0x182⟩,
    ⟨extendPacket15 0xac, extendPacket15 0x1f88⟩,
    ⟨extendPacket15 0x79, extendPacket15 0x2f81⟩,
    ⟨extendPacket15 0x18, extendPacket15 0x7f84⟩,
    ⟨extendPacket15 0x28, extendPacket15 0x7f90⟩,
    ⟨extendPacket15 0x40, extendPacket15 0x540⟩,
    ⟨extendPacket15 0xc0, extendPacket15 0x1d20⟩], [
    ⟨4, [
      ⟨extendPacket15 0x36, extendPacket15 0x3, extendPacket15 0x140a⟩,
      ⟨extendPacket15 0x61, extendPacket15 0xc, extendPacket15 0x5005⟩,
      ⟨extendPacket15 0x28, extendPacket15 0x10, extendPacket15 0x6600⟩,
      ⟨extendPacket15 0x1e, extendPacket15 0x13, extendPacket15 0x4092⟩,
      ⟨extendPacket15 0x6, extendPacket15 0x1b, extendPacket15 0x1e⟩,
      ⟨extendPacket15 0x39, extendPacket15 0x24, extendPacket15 0x20c1⟩,
      ⟨extendPacket15 0xc2, extendPacket15 0x29, extendPacket15 0x4242⟩], [
      ⟨0, 1, extendPacket15 0x10a3⟩,
      ⟨0, 2, extendPacket15 0x1e0⟩,
      ⟨0, 3, extendPacket15 0x3fd⟩,
      ⟨0, 5, extendPacket15 0x4e2⟩,
      ⟨1, 3, extendPacket15 0x72bf⟩,
      ⟨1, 4, extendPacket15 0x26ea⟩,
      ⟨1, 5, extendPacket15 0x282⟩,
      ⟨2, 3, extendPacket15 0x50b7⟩,
      ⟨2, 4, extendPacket15 0x208a⟩,
      ⟨2, 5, extendPacket15 0x21f5⟩,
      ⟨3, 4, extendPacket15 0x9f⟩,
      ⟨3, 5, extendPacket15 0x416b⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0x21, extendPacket15 0x2c, extendPacket15 0x505⟩,
      ⟨extendPacket15 0x27, extendPacket15 0x37, extendPacket15 0x4b⟩,
      ⟨extendPacket15 0x9, extendPacket15 0x3c, extendPacket15 0x20c1⟩,
      ⟨extendPacket15 0x3f, extendPacket15 0x3f, extendPacket15 0x483⟩,
      ⟨extendPacket15 0x74, extendPacket15 0x4a, extendPacket15 0x210c⟩], [
      ⟨0, 1, extendPacket15 0x21d⟩,
      ⟨0, 2, extendPacket15 0x1e0⟩,
      ⟨0, 3, extendPacket15 0x362⟩,
      ⟨0, 5, extendPacket15 0x1e0⟩,
      ⟨0, 6, extendPacket15 0x59d⟩,
      ⟨1, 2, extendPacket15 0x103c⟩,
      ⟨1, 3, extendPacket15 0x9f⟩,
      ⟨1, 4, extendPacket15 0x2468⟩,
      ⟨1, 5, extendPacket15 0x17f⟩,
      ⟨1, 6, extendPacket15 0x9f⟩,
      ⟨2, 3, extendPacket15 0x9f⟩,
      ⟨2, 4, extendPacket15 0x3029⟩,
      ⟨2, 5, extendPacket15 0x208a⟩,
      ⟨2, 6, extendPacket15 0x208a⟩,
      ⟨3, 5, extendPacket15 0x17f⟩,
      ⟨3, 6, extendPacket15 0x9f⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0x15, extendPacket15 0x46, extendPacket15 0x528⟩,
      ⟨extendPacket15 0xd, extendPacket15 0x4e, extendPacket15 0x285⟩,
      ⟨extendPacket15 0x13, extendPacket15 0x5d, extendPacket15 0x303⟩,
      ⟨extendPacket15 0x2c, extendPacket15 0x62, extendPacket15 0x4c8⟩,
      ⟨extendPacket15 0x7b, extendPacket15 0x6d, extendPacket15 0x66⟩], [
      ⟨0, 2, extendPacket15 0x3fd⟩,
      ⟨0, 3, extendPacket15 0x3fd⟩,
      ⟨0, 4, extendPacket15 0x362⟩,
      ⟨0, 5, extendPacket15 0x4e2⟩,
      ⟨0, 6, extendPacket15 0x47d⟩,
      ⟨1, 2, extendPacket15 0x34cb⟩,
      ⟨1, 3, extendPacket15 0x2015⟩,
      ⟨1, 4, extendPacket15 0x282⟩,
      ⟨1, 5, extendPacket15 0xcdf⟩,
      ⟨1, 6, extendPacket15 0x1e0⟩,
      ⟨2, 4, extendPacket15 0x10a3⟩,
      ⟨2, 5, extendPacket15 0x1e0⟩,
      ⟨3, 5, extendPacket15 0x17f⟩,
      ⟨3, 6, extendPacket15 0x1e0⟩,
      ⟨5, 6, extendPacket15 0x83d⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0x18, extendPacket15 0x8, extendPacket15 0x6180⟩,
      ⟨extendPacket15 0x2e, extendPacket15 0xb, extendPacket15 0x186⟩,
      ⟨extendPacket15 0x84, extendPacket15 0x12, extendPacket15 0x6018⟩,
      ⟨extendPacket15 0x7f, extendPacket15 0x1f, extendPacket15 0x1e⟩], [
      ⟨0, 1, extendPacket15 0x3fd⟩,
      ⟨0, 2, extendPacket15 0x282⟩,
      ⟨0, 4, extendPacket15 0x9f⟩,
      ⟨1, 2, extendPacket15 0x208a⟩,
      ⟨1, 3, extendPacket15 0x408b⟩,
      ⟨2, 3, extendPacket15 0x30b6⟩,
      ⟨2, 4, extendPacket15 0x30b6⟩,
      ⟨3, 4, extendPacket15 0x4014⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0xaa, extendPacket15 0x19, extendPacket15 0x186⟩,
      ⟨extendPacket15 0xf, extendPacket15 0x27, extendPacket15 0x483⟩,
      ⟨extendPacket15 0x70, extendPacket15 0x38, extendPacket15 0x550⟩,
      ⟨extendPacket15 0xa5, extendPacket15 0x3e, extendPacket15 0x55⟩], [
      ⟨0, 1, extendPacket15 0x362⟩,
      ⟨0, 2, extendPacket15 0x17f⟩,
      ⟨0, 3, extendPacket15 0x9f⟩,
      ⟨0, 4, extendPacket15 0x282⟩,
      ⟨0, 5, extendPacket15 0x502⟩,
      ⟨1, 2, extendPacket15 0x4e2⟩,
      ⟨1, 3, extendPacket15 0x24f7⟩,
      ⟨1, 4, extendPacket15 0x24f7⟩,
      ⟨1, 5, extendPacket15 0x1e0⟩,
      ⟨2, 3, extendPacket15 0x9f⟩,
      ⟨2, 4, extendPacket15 0x9f⟩,
      ⟨2, 5, extendPacket15 0x1e0⟩,
      ⟨3, 5, extendPacket15 0x9f⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0x6c, extendPacket15 0x42, extendPacket15 0x2a8⟩,
      ⟨extendPacket15 0x23, extendPacket15 0x45, extendPacket15 0x1221⟩,
      ⟨extendPacket15 0x1a, extendPacket15 0x61, extendPacket15 0x10c2⟩,
      ⟨extendPacket15 0xcf, extendPacket15 0x67, extendPacket15 0x4b⟩], [
      ⟨0, 1, extendPacket15 0x9f⟩,
      ⟨0, 2, extendPacket15 0x362⟩,
      ⟨0, 6, extendPacket15 0x1e0⟩,
      ⟨1, 2, extendPacket15 0x21d⟩,
      ⟨1, 5, extendPacket15 0x11dc⟩,
      ⟨1, 6, extendPacket15 0x1e0⟩,
      ⟨2, 5, extendPacket15 0x17f⟩,
      ⟨2, 6, extendPacket15 0x103c⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0x3d, extendPacket15 0x56, extendPacket15 0x2a8⟩,
      ⟨extendPacket15 0x2, extendPacket15 0x69, extendPacket15 0x660⟩,
      ⟨extendPacket15 0x4, extendPacket15 0x72, extendPacket15 0x78⟩,
      ⟨extendPacket15 0xa8, extendPacket15 0x70, extendPacket15 0x4b0⟩], [
      ⟨0, 1, extendPacket15 0x780⟩,
      ⟨0, 2, extendPacket15 0x1e0⟩,
      ⟨0, 5, extendPacket15 0x1e0⟩,
      ⟨0, 6, extendPacket15 0x1e0⟩,
      ⟨1, 2, extendPacket15 0x2208⟩,
      ⟨1, 3, extendPacket15 0x660⟩,
      ⟨1, 4, extendPacket15 0x2675⟩,
      ⟨1, 5, extendPacket15 0xb5f⟩,
      ⟨2, 6, extendPacket15 0x1e0⟩,
      ⟨3, 5, extendPacket15 0x1e0⟩,
      ⟨3, 6, extendPacket15 0x1e0⟩,
      ⟨4, 5, extendPacket15 0x1e0⟩,
      ⟨4, 6, extendPacket15 0x1e0⟩,
      ⟨5, 6, extendPacket15 0x83d⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0x25, extendPacket15 0x5e, extendPacket15 0x2424⟩,
      ⟨extendPacket15 0x32, extendPacket15 0x71, extendPacket15 0x2442⟩,
      ⟨extendPacket15 0x1c, extendPacket15 0x7a, extendPacket15 0x78⟩,
      ⟨extendPacket15 0xff, extendPacket15 0x7f, extendPacket15 0x1e⟩], [
      ⟨0, 1, extendPacket15 0x6ff⟩,
      ⟨0, 2, extendPacket15 0x208a⟩,
      ⟨0, 3, extendPacket15 0x17f⟩,
      ⟨0, 4, extendPacket15 0x21d⟩,
      ⟨0, 5, extendPacket15 0x1e0⟩,
      ⟨1, 2, extendPacket15 0x2468⟩,
      ⟨1, 3, extendPacket15 0x4e2⟩,
      ⟨1, 5, extendPacket15 0xc40⟩,
      ⟨2, 3, extendPacket15 0x208a⟩,
      ⟨2, 4, extendPacket15 0x103c⟩,
      ⟨2, 5, extendPacket15 0x208a⟩,
      ⟨2, 6, extendPacket15 0x103c⟩,
      ⟨3, 5, extendPacket15 0x17f⟩,
      ⟨5, 6, extendPacket15 0x83d⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0x17, extendPacket15 0x2f, extendPacket15 0x303⟩,
      ⟨extendPacket15 0x11, extendPacket15 0x34, extendPacket15 0x1111⟩,
      ⟨extendPacket15 0xf2, extendPacket15 0x31, extendPacket15 0x1212⟩], [
      ⟨0, 1, extendPacket15 0x1723⟩,
      ⟨0, 2, extendPacket15 0x17f⟩,
      ⟨0, 3, extendPacket15 0x362⟩,
      ⟨0, 4, extendPacket15 0x17f⟩,
      ⟨0, 6, extendPacket15 0x59d⟩,
      ⟨1, 2, extendPacket15 0x1221⟩,
      ⟨1, 3, extendPacket15 0x282⟩,
      ⟨1, 4, extendPacket15 0x282⟩,
      ⟨2, 3, extendPacket15 0x10a3⟩,
      ⟨2, 4, extendPacket15 0x9f⟩,
      ⟨2, 6, extendPacket15 0x11dc⟩]⟩,
    ⟨4, [
      ⟨extendPacket15 0xb, extendPacket15 0x55, extendPacket15 0x33⟩,
      ⟨extendPacket15 0xa7, extendPacket15 0x57, extendPacket15 0x33⟩], [
      ⟨0, 1, extendPacket15 0x502⟩,
      ⟨0, 6, extendPacket15 0x59d⟩,
      ⟨1, 2, extendPacket15 0x2015⟩,
      ⟨1, 4, extendPacket15 0x2015⟩,
      ⟨1, 6, extendPacket15 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297

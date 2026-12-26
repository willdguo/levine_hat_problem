import Levine.ChartWalshData.SignedPivot4_297Parts.Part095

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket14 := widen 8 0 0

def packet14 : Section.Packet :=
  ⟨0, masks 8 0 [0x29], 7, ![
    ⟨extendPacket14 0x92, extendPacket14 0x7e02⟩,
    ⟨extendPacket14 0xac, extendPacket14 0x1f88⟩,
    ⟨extendPacket14 0x71, extendPacket14 0x5001⟩,
    ⟨extendPacket14 0x10, extendPacket14 0x4⟩,
    ⟨extendPacket14 0x28, extendPacket14 0x7f90⟩,
    ⟨extendPacket14 0x40, extendPacket14 0x540⟩,
    ⟨extendPacket14 0xc0, extendPacket14 0x1d20⟩], [
    ⟨8, [
      ⟨extendPacket14 0x84, extendPacket14 0x12, extendPacket14 0x6018⟩,
      ⟨extendPacket14 0x1f, extendPacket14 0x2f, extendPacket14 0x20c1⟩,
      ⟨extendPacket14 0x37, extendPacket14 0x3f, extendPacket14 0x303⟩,
      ⟨extendPacket14 0x2, extendPacket14 0x69, extendPacket14 0x66⟩,
      ⟨extendPacket14 0x49, extendPacket14 0x1c, extendPacket14 0x285⟩,
      ⟨extendPacket14 0xd4, extendPacket14 0x3a, extendPacket14 0x4114⟩,
      ⟨extendPacket14 0x9f, extendPacket14 0x4f, extendPacket14 0x2d⟩], [
      ⟨0, 1, extendPacket14 0x621b⟩,
      ⟨0, 2, extendPacket14 0x3233⟩,
      ⟨0, 3, extendPacket14 0x6001⟩,
      ⟨0, 4, extendPacket14 0x208a⟩,
      ⟨0, 5, extendPacket14 0x6001⟩,
      ⟨0, 6, extendPacket14 0x1143⟩,
      ⟨1, 2, extendPacket14 0x4209⟩,
      ⟨1, 3, extendPacket14 0x98⟩,
      ⟨1, 4, extendPacket14 0x208a⟩,
      ⟨1, 5, extendPacket14 0x362⟩,
      ⟨1, 6, extendPacket14 0x178⟩,
      ⟨2, 5, extendPacket14 0x178⟩,
      ⟨2, 6, extendPacket14 0x103b⟩,
      ⟨3, 4, extendPacket14 0x98⟩,
      ⟨4, 5, extendPacket14 0x98⟩,
      ⟨5, 6, extendPacket14 0x178⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x61, extendPacket14 0xc, extendPacket14 0x5005⟩,
      ⟨extendPacket14 0x38, extendPacket14 0x18, extendPacket14 0x5500⟩,
      ⟨extendPacket14 0x31, extendPacket14 0x24, extendPacket14 0x4141⟩,
      ⟨extendPacket14 0x21, extendPacket14 0x2c, extendPacket14 0x505⟩,
      ⟨extendPacket14 0xdb, extendPacket14 0x1d, extendPacket14 0x4114⟩,
      ⟨extendPacket14 0x9b, extendPacket14 0x3d, extendPacket14 0x55⟩], [
      ⟨0, 1, extendPacket14 0x660⟩,
      ⟨0, 2, extendPacket14 0x4469⟩,
      ⟨0, 3, extendPacket14 0x5028⟩,
      ⟨0, 4, extendPacket14 0x660⟩,
      ⟨0, 5, extendPacket14 0x5150⟩,
      ⟨1, 2, extendPacket14 0x1e0⟩,
      ⟨1, 4, extendPacket14 0x362⟩,
      ⟨1, 5, extendPacket14 0x502⟩,
      ⟨2, 3, extendPacket14 0x103b⟩,
      ⟨2, 4, extendPacket14 0x10a3⟩,
      ⟨2, 5, extendPacket14 0x103b⟩,
      ⟨3, 5, extendPacket14 0x178⟩,
      ⟨4, 5, extendPacket14 0x178⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0xaa, extendPacket14 0x19, extendPacket14 0x186⟩,
      ⟨extendPacket14 0x6, extendPacket14 0x1b, extendPacket14 0x606⟩,
      ⟨extendPacket14 0xf, extendPacket14 0x27, extendPacket14 0x483⟩,
      ⟨extendPacket14 0x27, extendPacket14 0x37, extendPacket14 0x303⟩,
      ⟨extendPacket14 0x9, extendPacket14 0x3c, extendPacket14 0x55⟩,
      ⟨extendPacket14 0xa5, extendPacket14 0x3e, extendPacket14 0x55⟩], [
      ⟨0, 1, extendPacket14 0x33d3⟩,
      ⟨0, 2, extendPacket14 0x660⟩,
      ⟨0, 3, extendPacket14 0x660⟩,
      ⟨0, 4, extendPacket14 0x16c3⟩,
      ⟨0, 5, extendPacket14 0x718⟩,
      ⟨1, 2, extendPacket14 0x1143⟩,
      ⟨1, 3, extendPacket14 0x1e0⟩,
      ⟨1, 4, extendPacket14 0x2290⟩,
      ⟨1, 5, extendPacket14 0x1e0⟩,
      ⟨2, 4, extendPacket14 0x10a3⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x94, extendPacket14 0x1a, extendPacket14 0x6018⟩,
      ⟨extendPacket14 0x6c, extendPacket14 0x42, extendPacket14 0x2a8⟩,
      ⟨extendPacket14 0x1d, extendPacket14 0x46, extendPacket14 0x5280⟩,
      ⟨extendPacket14 0x33, extendPacket14 0x4d, extendPacket14 0x3003⟩,
      ⟨extendPacket14 0xa7, extendPacket14 0x57, extendPacket14 0x33⟩], [
      ⟨0, 1, extendPacket14 0x5452⟩,
      ⟨0, 2, extendPacket14 0x7220⟩,
      ⟨0, 3, extendPacket14 0x4013⟩,
      ⟨0, 4, extendPacket14 0x703a⟩,
      ⟨0, 6, extendPacket14 0x6661⟩,
      ⟨1, 2, extendPacket14 0x41f3⟩,
      ⟨1, 3, extendPacket14 0x98⟩,
      ⟨1, 4, extendPacket14 0x216a⟩,
      ⟨1, 6, extendPacket14 0x718⟩,
      ⟨2, 3, extendPacket14 0x103b⟩,
      ⟨2, 4, extendPacket14 0x103b⟩,
      ⟨2, 6, extendPacket14 0x178⟩,
      ⟨3, 4, extendPacket14 0x98⟩,
      ⟨4, 6, extendPacket14 0x178⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x3e, extendPacket14 0x3, extendPacket14 0x6180⟩,
      ⟨extendPacket14 0x28, extendPacket14 0x10, extendPacket14 0x2a80⟩,
      ⟨extendPacket14 0xdd, extendPacket14 0x6, extendPacket14 0x4b00⟩], [
      ⟨0, 1, extendPacket14 0x79e0⟩,
      ⟨0, 2, extendPacket14 0x5a08⟩,
      ⟨0, 4, extendPacket14 0x2828⟩,
      ⟨1, 2, extendPacket14 0x5150⟩,
      ⟨1, 4, extendPacket14 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x2e, extendPacket14 0xb, extendPacket14 0x410a⟩,
      ⟨extendPacket14 0x16, extendPacket14 0x13, extendPacket14 0xa0a⟩,
      ⟨extendPacket14 0xd2, extendPacket14 0x21, extendPacket14 0x4b00⟩], [
      ⟨0, 1, extendPacket14 0x6da1⟩,
      ⟨0, 3, extendPacket14 0x4013⟩,
      ⟨0, 4, extendPacket14 0x8a2⟩,
      ⟨0, 5, extendPacket14 0x4f31⟩,
      ⟨1, 3, extendPacket14 0x178⟩,
      ⟨1, 4, extendPacket14 0x2208⟩,
      ⟨1, 5, extendPacket14 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x19, extendPacket14 0x34, extendPacket14 0x2211⟩,
      ⟨extendPacket14 0x23, extendPacket14 0x45, extendPacket14 0x2121⟩,
      ⟨extendPacket14 0xd6, extendPacket14 0x53, extendPacket14 0x330⟩], [
      ⟨0, 1, extendPacket14 0x73c0⟩,
      ⟨0, 2, extendPacket14 0x1221⟩,
      ⟨0, 4, extendPacket14 0x30b1⟩,
      ⟨0, 5, extendPacket14 0x3029⟩,
      ⟨0, 6, extendPacket14 0x3151⟩,
      ⟨1, 2, extendPacket14 0x5150⟩,
      ⟨1, 4, extendPacket14 0x2012⟩,
      ⟨1, 5, extendPacket14 0x282⟩,
      ⟨1, 6, extendPacket14 0x362⟩,
      ⟨2, 4, extendPacket14 0x103b⟩,
      ⟨2, 5, extendPacket14 0x103b⟩,
      ⟨2, 6, extendPacket14 0x103b⟩,
      ⟨4, 5, extendPacket14 0x98⟩,
      ⟨4, 6, extendPacket14 0x178⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297

import Levine.ChartWalshData.SignedPivot4_297Parts.Part107

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket17 := widen 8 0 0

def packet17 : Section.Packet :=
  ⟨0, masks 8 0 [0x3a], 7, ![
    ⟨extendPacket17 0x71, extendPacket17 0x5001⟩,
    ⟨extendPacket17 0xac, extendPacket17 0x1f88⟩,
    ⟨extendPacket17 0x92, extendPacket17 0x7e02⟩,
    ⟨extendPacket17 0x18, extendPacket17 0x7f84⟩,
    ⟨extendPacket17 0x28, extendPacket17 0x7f90⟩,
    ⟨extendPacket17 0x40, extendPacket17 0x540⟩,
    ⟨extendPacket17 0xc0, extendPacket17 0x1d20⟩], [
    ⟨8, [
      ⟨extendPacket17 0x28, extendPacket17 0x10, extendPacket17 0x2a80⟩,
      ⟨extendPacket17 0x84, extendPacket17 0x12, extendPacket17 0x6018⟩,
      ⟨extendPacket17 0x16, extendPacket17 0x16, extendPacket17 0xa0a⟩,
      ⟨extendPacket17 0x41, extendPacket17 0x19, extendPacket17 0x5005⟩,
      ⟨extendPacket17 0x29, extendPacket17 0x29, extendPacket17 0x285⟩,
      ⟨extendPacket17 0xa2, extendPacket17 0x1c, extendPacket17 0x1212⟩], [
      ⟨0, 1, extendPacket17 0x5236⟩,
      ⟨0, 3, extendPacket17 0x5028⟩,
      ⟨0, 4, extendPacket17 0x10a3⟩,
      ⟨0, 5, extendPacket17 0x103f⟩,
      ⟨1, 2, extendPacket17 0x1a1f⟩,
      ⟨1, 3, extendPacket17 0x1221⟩,
      ⟨1, 4, extendPacket17 0x3237⟩,
      ⟨1, 5, extendPacket17 0x1221⟩,
      ⟨2, 3, extendPacket17 0x282⟩,
      ⟨2, 4, extendPacket17 0x9c⟩,
      ⟨3, 4, extendPacket17 0x9c⟩,
      ⟨3, 5, extendPacket17 0x9c⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0xf, extendPacket17 0x27, extendPacket17 0x483⟩,
      ⟨extendPacket17 0x70, extendPacket17 0x38, extendPacket17 0x550⟩,
      ⟨extendPacket17 0x1d, extendPacket17 0x43, extendPacket17 0x2a8⟩,
      ⟨extendPacket17 0x23, extendPacket17 0x45, extendPacket17 0x303⟩,
      ⟨extendPacket17 0x2d, extendPacket17 0x5b, extendPacket17 0x2d⟩,
      ⟨extendPacket17 0xad, extendPacket17 0x3b, extendPacket17 0x55⟩], [
      ⟨0, 1, extendPacket17 0x44f5⟩,
      ⟨0, 4, extendPacket17 0x9c⟩,
      ⟨0, 5, extendPacket17 0x17c⟩,
      ⟨1, 2, extendPacket17 0x6283⟩,
      ⟨1, 3, extendPacket17 0x2468⟩,
      ⟨1, 4, extendPacket17 0x47e⟩,
      ⟨1, 5, extendPacket17 0x362⟩,
      ⟨1, 6, extendPacket17 0x502⟩,
      ⟨2, 5, extendPacket17 0x21e⟩,
      ⟨2, 6, extendPacket17 0x502⟩,
      ⟨3, 5, extendPacket17 0x9c⟩,
      ⟨3, 6, extendPacket17 0x17c⟩,
      ⟨4, 6, extendPacket17 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x8a, extendPacket17 0xc, extendPacket17 0x186⟩,
      ⟨extendPacket17 0x26, extendPacket17 0xe, extendPacket17 0x120c⟩,
      ⟨extendPacket17 0xe, extendPacket17 0x1e, extendPacket17 0x186⟩,
      ⟨extendPacket17 0x9c, extendPacket17 0x1a, extendPacket17 0x120c⟩], [
      ⟨1, 2, extendPacket17 0x103f⟩,
      ⟨1, 3, extendPacket17 0x2016⟩,
      ⟨1, 4, extendPacket17 0x31c9⟩,
      ⟨2, 3, extendPacket17 0x9c⟩,
      ⟨2, 4, extendPacket17 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x31, extendPacket17 0x21, extendPacket17 0x4141⟩,
      ⟨extendPacket17 0x17, extendPacket17 0x2f, extendPacket17 0x4b00⟩,
      ⟨extendPacket17 0x1, extendPacket17 0x39, extendPacket17 0x55⟩,
      ⟨extendPacket17 0xd3, extendPacket17 0x1d, extendPacket17 0xa14⟩], [
      ⟨0, 2, extendPacket17 0x5028⟩,
      ⟨0, 3, extendPacket17 0x408b⟩,
      ⟨0, 4, extendPacket17 0x10a3⟩,
      ⟨1, 2, extendPacket17 0x5154⟩,
      ⟨1, 4, extendPacket17 0x1b63⟩,
      ⟨1, 5, extendPacket17 0xa20⟩,
      ⟨2, 3, extendPacket17 0x9c⟩,
      ⟨2, 4, extendPacket17 0x9c⟩,
      ⟨3, 5, extendPacket17 0x17c⟩,
      ⟨4, 5, extendPacket17 0x17c⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x19, extendPacket17 0x31, extendPacket17 0x891⟩,
      ⟨extendPacket17 0x6c, extendPacket17 0x42, extendPacket17 0x2a8⟩,
      ⟨extendPacket17 0x5, extendPacket17 0x4b, extendPacket17 0x2d⟩,
      ⟨extendPacket17 0xdc, extendPacket17 0x3a, extendPacket17 0xa14⟩], [
      ⟨0, 1, extendPacket17 0x189d⟩,
      ⟨0, 3, extendPacket17 0x103f⟩,
      ⟨0, 4, extendPacket17 0x103f⟩,
      ⟨0, 5, extendPacket17 0x103f⟩,
      ⟨0, 6, extendPacket17 0x103f⟩,
      ⟨1, 3, extendPacket17 0x3be9⟩,
      ⟨1, 4, extendPacket17 0x3237⟩,
      ⟨1, 5, extendPacket17 0x1221⟩,
      ⟨1, 6, extendPacket17 0x13c1⟩,
      ⟨3, 4, extendPacket17 0x9c⟩,
      ⟨3, 5, extendPacket17 0x9c⟩,
      ⟨3, 6, extendPacket17 0x17c⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x3e, extendPacket17 0x6, extendPacket17 0x6180⟩,
      ⟨extendPacket17 0x18, extendPacket17 0x8, extendPacket17 0x2a80⟩,
      ⟨extendPacket17 0xdd, extendPacket17 0x3, extendPacket17 0x4b00⟩], [
      ⟨0, 1, extendPacket17 0x5b74⟩,
      ⟨0, 2, extendPacket17 0x5028⟩,
      ⟨1, 2, extendPacket17 0x73c0⟩,
      ⟨1, 3, extendPacket17 0x8a2⟩,
      ⟨2, 3, extendPacket17 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0xb, extendPacket17 0x55, extendPacket17 0x33⟩,
      ⟨extendPacket17 0xa, extendPacket17 0x6c, extendPacket17 0x66⟩,
      ⟨extendPacket17 0x93, extendPacket17 0x3d, extendPacket17 0x55⟩], [
      ⟨0, 1, extendPacket17 0x362⟩,
      ⟨0, 2, extendPacket17 0x21e⟩,
      ⟨0, 3, extendPacket17 0x103f⟩,
      ⟨0, 5, extendPacket17 0x1143⟩,
      ⟨0, 6, extendPacket17 0x103f⟩,
      ⟨1, 3, extendPacket17 0x13c1⟩,
      ⟨1, 4, extendPacket17 0x282⟩,
      ⟨1, 5, extendPacket17 0x1221⟩,
      ⟨1, 6, extendPacket17 0x1143⟩,
      ⟨2, 3, extendPacket17 0x282⟩,
      ⟨2, 4, extendPacket17 0x282⟩,
      ⟨2, 5, extendPacket17 0x21e⟩,
      ⟨3, 4, extendPacket17 0x9c⟩,
      ⟨3, 6, extendPacket17 0x17c⟩,
      ⟨4, 5, extendPacket17 0x17c⟩,
      ⟨4, 6, extendPacket17 0x17c⟩,
      ⟨5, 6, extendPacket17 0x17c⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x27, extendPacket17 0x37, extendPacket17 0x4b00⟩,
      ⟨extendPacket17 0xd2, extendPacket17 0x24, extendPacket17 0x4b00⟩], [
      ⟨0, 1, extendPacket17 0x5b74⟩,
      ⟨0, 4, extendPacket17 0x5028⟩,
      ⟨1, 4, extendPacket17 0x1b63⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297

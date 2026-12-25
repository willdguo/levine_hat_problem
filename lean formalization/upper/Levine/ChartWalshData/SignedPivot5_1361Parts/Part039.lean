import Levine.ChartWalshData.SignedPivot5_1361Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot5_1361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 9 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 9 0 [0x194], 8, ![
    ⟨extendPacket6 0x111, extendPacket6 0x5101⟩,
    ⟨extendPacket6 0xb2, extendPacket6 0x6402⟩,
    ⟨extendPacket6 0x188, extendPacket6 0x7980⟩,
    ⟨extendPacket6 0x170, extendPacket6 0x524⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x30⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x140⟩,
    ⟨extendPacket6 0x104, extendPacket6 0x7c28⟩,
    ⟨extendPacket6 0x180, extendPacket6 0x600⟩], [
    ⟨16, [
      ⟨extendPacket6 0x165, extendPacket6 0x49, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0xec, extendPacket6 0x74, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x3f, extendPacket6 0x7f, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x83, extendPacket6 0x303⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x84, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x42, extendPacket6 0x8a, extendPacket6 0x606⟩], [
      ⟨0, 1, extendPacket6 0x3003⟩,
      ⟨0, 2, extendPacket6 0x2802⟩,
      ⟨0, 3, extendPacket6 0x1687⟩,
      ⟨0, 4, extendPacket6 0x114c⟩,
      ⟨0, 5, extendPacket6 0x414e⟩,
      ⟨0, 6, extendPacket6 0x1089⟩,
      ⟨0, 7, extendPacket6 0x1687⟩,
      ⟨1, 2, extendPacket6 0x2741⟩,
      ⟨1, 3, extendPacket6 0x7f7⟩,
      ⟨1, 4, extendPacket6 0x2684⟩,
      ⟨1, 5, extendPacket6 0x61c4⟩,
      ⟨1, 6, extendPacket6 0x3c⟩,
      ⟨2, 3, extendPacket6 0x971⟩,
      ⟨2, 4, extendPacket6 0x1c5⟩,
      ⟨2, 5, extendPacket6 0x1089⟩,
      ⟨2, 6, extendPacket6 0x8b4⟩,
      ⟨2, 7, extendPacket6 0x888⟩,
      ⟨3, 5, extendPacket6 0x7cb⟩,
      ⟨3, 6, extendPacket6 0x60e⟩,
      ⟨3, 7, extendPacket6 0x60e⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4a, extendPacket6 0xe, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x29, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x1e8, extendPacket6 0x34, extendPacket6 0x4830⟩,
      ⟨extendPacket6 0x4b, extendPacket6 0x37, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x3003⟩,
      ⟨0, 2, extendPacket6 0x714d⟩,
      ⟨0, 3, extendPacket6 0x1c5⟩,
      ⟨0, 4, extendPacket6 0x1f9⟩,
      ⟨1, 2, extendPacket6 0x94d⟩,
      ⟨1, 3, extendPacket6 0x414e⟩,
      ⟨1, 4, extendPacket6 0x40b7⟩,
      ⟨1, 5, extendPacket6 0x60e⟩,
      ⟨2, 3, extendPacket6 0x94d⟩,
      ⟨2, 4, extendPacket6 0x94d⟩,
      ⟨2, 5, extendPacket6 0x1801⟩,
      ⟨3, 5, extendPacket6 0x60e⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x182, extendPacket6 0x2a, extendPacket6 0x66⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x2e, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x39, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x189, extendPacket6 0x3d, extendPacket6 0x55⟩], [
      ⟨0, 1, extendPacket6 0x61c4⟩,
      ⟨0, 2, extendPacket6 0x6001⟩,
      ⟨1, 2, extendPacket6 0x414e⟩,
      ⟨2, 4, extendPacket6 0x3c⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x15, extendPacket6 0x41, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x56, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0xcc, extendPacket6 0x64, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x1f, extendPacket6 0x6f, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x7cb⟩,
      ⟨0, 2, extendPacket6 0x6001⟩,
      ⟨0, 3, extendPacket6 0x1f9⟩,
      ⟨0, 4, extendPacket6 0x414e⟩,
      ⟨0, 5, extendPacket6 0x51c7⟩,
      ⟨0, 6, extendPacket6 0x4172⟩,
      ⟨1, 2, extendPacket6 0x61c4⟩,
      ⟨1, 3, extendPacket6 0x7cb⟩,
      ⟨1, 4, extendPacket6 0x660f⟩,
      ⟨1, 5, extendPacket6 0x414e⟩,
      ⟨1, 6, extendPacket6 0x4685⟩,
      ⟨2, 3, extendPacket6 0x632⟩,
      ⟨2, 4, extendPacket6 0x1c5⟩,
      ⟨2, 5, extendPacket6 0x1089⟩,
      ⟨2, 6, extendPacket6 0x3c⟩,
      ⟨3, 5, extendPacket6 0x7cb⟩,
      ⟨3, 6, extendPacket6 0x7cb⟩,
      ⟨4, 6, extendPacket6 0x60e⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x8c, extendPacket6 0x44, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x35, extendPacket6 0x51, extendPacket6 0x2d00⟩,
      ⟨extendPacket6 0x196, extendPacket6 0x52, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x78, extendPacket6 0x3030⟩], [
      ⟨0, 1, extendPacket6 0x560c⟩,
      ⟨0, 2, extendPacket6 0x694c⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 5, extendPacket6 0x5002⟩,
      ⟨1, 2, extendPacket6 0x4e0d⟩,
      ⟨1, 3, extendPacket6 0x6001⟩,
      ⟨1, 4, extendPacket6 0x3c⟩,
      ⟨1, 5, extendPacket6 0x6001⟩,
      ⟨1, 6, extendPacket6 0x3c⟩,
      ⟨2, 6, extendPacket6 0x3c⟩,
      ⟨3, 4, extendPacket6 0x1f9⟩,
      ⟨4, 5, extendPacket6 0x3c⟩,
      ⟨4, 6, extendPacket6 0x60e⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x188, extendPacket6 0x4, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x2b, extendPacket6 0x7, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0x1e9, extendPacket6 0xd, extendPacket6 0x2d00⟩], [
      ⟨0, 2, extendPacket6 0x61c4⟩,
      ⟨1, 2, extendPacket6 0x4fc8⟩,
      ⟨1, 3, extendPacket6 0x2741⟩,
      ⟨2, 3, extendPacket6 0xf43⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x41, extendPacket6 0x19, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x1e2, extendPacket6 0x1a, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x1e3, extendPacket6 0x23, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x7743⟩,
      ⟨0, 3, extendPacket6 0x1687⟩,
      ⟨0, 4, extendPacket6 0x1089⟩,
      ⟨0, 5, extendPacket6 0x1089⟩,
      ⟨1, 3, extendPacket6 0x214f⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨1, 5, extendPacket6 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2a, extendPacket6 0x3e, extendPacket6 0x942⟩,
      ⟨extendPacket6 0x3e, extendPacket6 0x46, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x34, extendPacket6 0x68, extendPacket6 0x4848⟩], [
      ⟨0, 1, extendPacket6 0x4740⟩,
      ⟨0, 2, extendPacket6 0x414e⟩,
      ⟨0, 3, extendPacket6 0x4740⟩,
      ⟨0, 4, extendPacket6 0x414e⟩,
      ⟨0, 5, extendPacket6 0x5002⟩,
      ⟨1, 2, extendPacket6 0x94d⟩,
      ⟨1, 3, extendPacket6 0x7cb⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨1, 5, extendPacket6 0x7cb⟩,
      ⟨1, 6, extendPacket6 0x60e⟩,
      ⟨2, 4, extendPacket6 0x94d⟩,
      ⟨2, 5, extendPacket6 0x114c⟩,
      ⟨2, 6, extendPacket6 0x94d⟩,
      ⟨3, 5, extendPacket6 0x632⟩,
      ⟨3, 6, extendPacket6 0x7cb⟩,
      ⟨4, 5, extendPacket6 0x1c5⟩,
      ⟨5, 6, extendPacket6 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x183, extendPacket6 0x13, extendPacket6 0x33⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x17, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x61c4⟩,
      ⟨0, 2, extendPacket6 0x6001⟩,
      ⟨1, 2, extendPacket6 0x414e⟩,
      ⟨2, 4, extendPacket6 0x3c⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x3, extendPacket6 0x93, extendPacket6 0x33⟩,
      ⟨extendPacket6 0x18b, extendPacket6 0x97, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x61c4⟩,
      ⟨0, 2, extendPacket6 0x6001⟩,
      ⟨1, 2, extendPacket6 0x414e⟩,
      ⟨2, 4, extendPacket6 0x3c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1361

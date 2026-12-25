import Levine.ChartWalshData.SignedPivot5_3601Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot5_3601

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket3 0xb1, extendPacket3 0x5001⟩,
    ⟨extendPacket3 0x1e2, extendPacket3 0x3822⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7828⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x7c80⟩,
    ⟨extendPacket3 0x100, extendPacket3 0x5804⟩,
    ⟨extendPacket3 0x110, extendPacket3 0x5810⟩,
    ⟨extendPacket3 0x180, extendPacket3 0x5d00⟩,
    ⟨extendPacket3 0x120, extendPacket3 0x5840⟩,
    ⟨extendPacket3 0x1c0, extendPacket3 0x5e00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x85, extendPacket3 0x5, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0xe2, extendPacket3 0x12, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x43, extendPacket3 0x23, extendPacket3 0x33⟩,
      ⟨extendPacket3 0xa1, extendPacket3 0x31, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x34, extendPacket3 0x1818⟩], [
      ⟨0, 1, extendPacket3 0x337f⟩,
      ⟨0, 2, extendPacket3 0x2a⟩,
      ⟨0, 4, extendPacket3 0x13df⟩,
      ⟨0, 5, extendPacket3 0x5bdc⟩,
      ⟨1, 2, extendPacket3 0x38a1⟩,
      ⟨1, 4, extendPacket3 0x337f⟩,
      ⟨1, 5, extendPacket3 0x5bf6⟩,
      ⟨2, 4, extendPacket3 0x2a⟩,
      ⟨2, 5, extendPacket3 0xbde⟩,
      ⟨4, 5, extendPacket3 0xbde⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5, extendPacket3 0x55, extendPacket3 0x2424⟩,
      ⟨extendPacket3 0x4d, extendPacket3 0x5d, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0xc2, extendPacket3 0x82, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x47, extendPacket3 0x87, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x8f, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x20a0⟩,
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x4803⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨0, 6, extendPacket3 0x5002⟩,
      ⟨0, 7, extendPacket3 0x5bdc⟩,
      ⟨1, 2, extendPacket3 0x7b7c⟩,
      ⟨1, 3, extendPacket3 0x7aa⟩,
      ⟨1, 4, extendPacket3 0x1801⟩,
      ⟨1, 6, extendPacket3 0x1801⟩,
      ⟨1, 7, extendPacket3 0x38a1⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x2a⟩,
      ⟨2, 6, extendPacket3 0x2a⟩,
      ⟨2, 7, extendPacket3 0xbde⟩,
      ⟨3, 4, extendPacket3 0x2cd4⟩,
      ⟨3, 6, extendPacket3 0x2cd4⟩,
      ⟨3, 7, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x180, extendPacket3 0x40, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x1b4, extendPacket3 0x44, extendPacket3 0x528⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x4a, extendPacket3 0x1122⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x4e, extendPacket3 0x410a⟩], [
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x182b⟩,
      ⟨1, 3, extendPacket3 0x4829⟩,
      ⟨2, 3, extendPacket3 0xc5e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x34, extendPacket3 0x4, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x1aa, extendPacket3 0xa, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x1f, extendPacket3 0x140a⟩], [
      ⟨0, 1, extendPacket3 0x5bf6⟩,
      ⟨0, 2, extendPacket3 0x5028⟩,
      ⟨0, 3, extendPacket3 0x5c5c⟩,
      ⟨1, 2, extendPacket3 0x182b⟩,
      ⟨1, 3, extendPacket3 0x4829⟩,
      ⟨1, 4, extendPacket3 0x70a2⟩,
      ⟨2, 3, extendPacket3 0xc5e⟩,
      ⟨2, 4, extendPacket3 0x2a⟩,
      ⟨3, 4, extendPacket3 0x270a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd6, extendPacket3 0x16, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0xc6, extendPacket3 0x26, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x1c6, extendPacket3 0x36, extendPacket3 0x1e⟩], [
      ⟨1, 4, extendPacket3 0x5028⟩,
      ⟨1, 5, extendPacket3 0x5002⟩,
      ⟨2, 4, extendPacket3 0x2a⟩,
      ⟨4, 5, extendPacket3 0xbde⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x31, extendPacket3 0x51, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x61, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x46, extendPacket3 0x76, extendPacket3 0x1414⟩], [
      ⟨0, 1, extendPacket3 0x5bdc⟩,
      ⟨0, 3, extendPacket3 0xc5e⟩,
      ⟨0, 4, extendPacket3 0x13df⟩,
      ⟨0, 5, extendPacket3 0x13df⟩,
      ⟨1, 2, extendPacket3 0x1801⟩,
      ⟨1, 3, extendPacket3 0xc74⟩,
      ⟨1, 4, extendPacket3 0x637d⟩,
      ⟨1, 5, extendPacket3 0x13f5⟩,
      ⟨2, 3, extendPacket3 0xc74⟩,
      ⟨2, 4, extendPacket3 0xbf4⟩,
      ⟨2, 5, extendPacket3 0xbf4⟩,
      ⟨3, 4, extendPacket3 0x270a⟩,
      ⟨4, 5, extendPacket3 0xbde⟩,
      ⟨4, 6, extendPacket3 0x780⟩,
      ⟨5, 6, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x48, extendPacket3 0x8, extendPacket3 0x4c80⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x1b, extendPacket3 0x4c80⟩], [
      ⟨0, 1, extendPacket3 0x5bdc⟩,
      ⟨0, 3, extendPacket3 0x780⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨1, 3, extendPacket3 0x780⟩,
      ⟨1, 4, extendPacket3 0x1801⟩,
      ⟨3, 4, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb, extendPacket3 0x2b, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x3f, extendPacket3 0x2f, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x5028⟩,
      ⟨0, 2, extendPacket3 0x13f5⟩,
      ⟨1, 2, extendPacket3 0x5002⟩,
      ⟨2, 3, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3a, extendPacket3 0x7a, extendPacket3 0x186⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x7e, extendPacket3 0x186⟩], [
      ⟨1, 2, extendPacket3 0x4803⟩,
      ⟨1, 4, extendPacket3 0x4829⟩,
      ⟨2, 3, extendPacket3 0x780⟩,
      ⟨2, 4, extendPacket3 0xbf4⟩,
      ⟨2, 6, extendPacket3 0x780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3601

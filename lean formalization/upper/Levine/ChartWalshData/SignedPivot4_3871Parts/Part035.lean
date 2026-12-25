import Levine.ChartWalshData.SignedPivot4_3871Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_3871

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0xb1, extendPacket5 0x7c01⟩,
    ⟨extendPacket5 0x62, extendPacket5 0x6002⟩,
    ⟨extendPacket5 0x34, extendPacket5 0x7808⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x7980⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x2924⟩,
    ⟨extendPacket5 0x90, extendPacket5 0x2930⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x600⟩,
    ⟨extendPacket5 0xa0, extendPacket5 0x2940⟩], [
    ⟨16, [
      ⟨extendPacket5 0x80, extendPacket5 0x10, extendPacket5 0x924⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x25, extendPacket5 0x909⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x2b, extendPacket5 0x4b0⟩,
      ⟨extendPacket5 0x6c, extendPacket5 0x3c, extendPacket5 0x198⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x3e, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x42, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x53, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x20df⟩,
      ⟨0, 2, extendPacket5 0x408b⟩,
      ⟨0, 3, extendPacket5 0x468a⟩,
      ⟨0, 4, extendPacket5 0x6661⟩,
      ⟨0, 5, extendPacket5 0x4e57⟩,
      ⟨0, 6, extendPacket5 0x4e57⟩,
      ⟨1, 2, extendPacket5 0x2802⟩,
      ⟨1, 3, extendPacket5 0x29d6⟩,
      ⟨1, 4, extendPacket5 0x34⟩,
      ⟨1, 5, extendPacket5 0x20df⟩,
      ⟨1, 6, extendPacket5 0x20df⟩,
      ⟨2, 3, extendPacket5 0x8dd⟩,
      ⟨2, 4, extendPacket5 0x10bd⟩,
      ⟨2, 5, extendPacket5 0x34⟩,
      ⟨3, 4, extendPacket5 0x19b4⟩,
      ⟨3, 6, extendPacket5 0x909⟩,
      ⟨4, 5, extendPacket5 0x34⟩,
      ⟨4, 6, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1d, extendPacket5 0x6d, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x18, extendPacket5 0x78, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x4e, extendPacket5 0x7e, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x81, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0xc2, extendPacket5 0x82, extendPacket5 0x942⟩], [
      ⟨0, 2, extendPacket5 0x1089⟩,
      ⟨0, 3, extendPacket5 0x6889⟩,
      ⟨0, 4, extendPacket5 0x7800⟩,
      ⟨0, 5, extendPacket5 0x6889⟩,
      ⟨0, 6, extendPacket5 0x6889⟩,
      ⟨0, 7, extendPacket5 0x695d⟩,
      ⟨1, 2, extendPacket5 0x20df⟩,
      ⟨1, 3, extendPacket5 0x29d6⟩,
      ⟨1, 4, extendPacket5 0x20eb⟩,
      ⟨1, 5, extendPacket5 0x20eb⟩,
      ⟨1, 6, extendPacket5 0x20df⟩,
      ⟨1, 7, extendPacket5 0x20df⟩,
      ⟨2, 4, extendPacket5 0x1089⟩,
      ⟨3, 4, extendPacket5 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2a, extendPacket5 0xa, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0xe, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x72, extendPacket5 0x32, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x46, extendPacket5 0x36, extendPacket5 0x1806⟩], [
      ⟨0, 2, extendPacket5 0x5002⟩,
      ⟨0, 3, extendPacket5 0x7800⟩,
      ⟨0, 5, extendPacket5 0x7800⟩,
      ⟨1, 2, extendPacket5 0x2802⟩,
      ⟨1, 3, extendPacket5 0x909⟩,
      ⟨1, 4, extendPacket5 0x6180⟩,
      ⟨2, 3, extendPacket5 0x1d4⟩,
      ⟨2, 4, extendPacket5 0x1854⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x46, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x48, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x55, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x5d, extendPacket5 0x5005⟩], [
      ⟨0, 1, extendPacket5 0x1854⟩,
      ⟨0, 2, extendPacket5 0x6054⟩,
      ⟨0, 3, extendPacket5 0x395f⟩,
      ⟨0, 4, extendPacket5 0x6180⟩,
      ⟨1, 6, extendPacket5 0x601⟩,
      ⟨2, 6, extendPacket5 0x601⟩,
      ⟨3, 4, extendPacket5 0x1854⟩,
      ⟨3, 6, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3c, extendPacket5 0x4c, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x63, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0x4b, extendPacket5 0x6b, extendPacket5 0x891⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x76, extendPacket5 0x1e00⟩], [
      ⟨0, 2, extendPacket5 0x1854⟩,
      ⟨0, 3, extendPacket5 0x8dd⟩,
      ⟨0, 4, extendPacket5 0x1980⟩,
      ⟨1, 3, extendPacket5 0x1d4⟩,
      ⟨1, 6, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x1d4⟩,
      ⟨3, 5, extendPacket5 0x1d4⟩,
      ⟨3, 6, extendPacket5 0x601⟩,
      ⟨4, 6, extendPacket5 0x601⟩,
      ⟨5, 6, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x34, extendPacket5 0x4, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x15, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x4d, extendPacket5 0x1d, extendPacket5 0x5005⟩], [
      ⟨0, 3, extendPacket5 0x590b⟩,
      ⟨0, 4, extendPacket5 0x6180⟩,
      ⟨3, 4, extendPacket5 0x1854⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x48, extendPacket5 0x8, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x1b, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x43, extendPacket5 0x23, extendPacket5 0x1122⟩], [
      ⟨0, 1, extendPacket5 0x1854⟩,
      ⟨0, 3, extendPacket5 0x3182⟩,
      ⟨0, 4, extendPacket5 0x4862⟩,
      ⟨0, 5, extendPacket5 0x3062⟩,
      ⟨1, 3, extendPacket5 0x20df⟩,
      ⟨1, 4, extendPacket5 0x416b⟩,
      ⟨1, 5, extendPacket5 0x20eb⟩,
      ⟨3, 4, extendPacket5 0x1e0⟩,
      ⟨4, 5, extendPacket5 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3871

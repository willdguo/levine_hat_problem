import Levine.ChartWalshData.SignedPivot4_4981Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_4981

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x39], 7, ![
    ⟨extendPacket4 0x42, extendPacket4 0x6002⟩,
    ⟨extendPacket4 0x5c, extendPacket4 0x188⟩,
    ⟨extendPacket4 0x11, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0xa8, extendPacket4 0x54c4⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x150⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x78a0⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x2a00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x89, extendPacket4 0x1c, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x21, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x31, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x35, extendPacket4 0x33⟩,
      ⟨extendPacket4 0xf0, extendPacket4 0x38, extendPacket4 0x924⟩], [
      ⟨0, 2, extendPacket4 0x233b⟩,
      ⟨0, 4, extendPacket4 0x4072⟩,
      ⟨0, 5, extendPacket4 0xa20⟩,
      ⟨1, 2, extendPacket4 0x1e0⟩,
      ⟨1, 4, extendPacket4 0x1e0⟩,
      ⟨2, 3, extendPacket4 0x1b5⟩,
      ⟨2, 4, extendPacket4 0x456e⟩,
      ⟨2, 5, extendPacket4 0x2277⟩,
      ⟨3, 4, extendPacket4 0x450⟩,
      ⟨3, 5, extendPacket4 0xa75⟩,
      ⟨4, 5, extendPacket4 0xa75⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x4, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x7, extendPacket4 0x483⟩,
      ⟨extendPacket4 0xf4, extendPacket4 0xa, extendPacket4 0x1144⟩,
      ⟨extendPacket4 0xfb, extendPacket4 0xd, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x4027⟩,
      ⟨0, 2, extendPacket4 0x6719⟩,
      ⟨0, 3, extendPacket4 0x4027⟩,
      ⟨1, 2, extendPacket4 0x55e7⟩,
      ⟨1, 3, extendPacket4 0x1b5⟩,
      ⟨2, 3, extendPacket4 0x514e⟩,
      ⟨2, 5, extendPacket4 0x228e⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e, extendPacket4 0x3, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x36, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x58, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xf6, extendPacket4 0x63, extendPacket4 0x1122⟩], [
      ⟨0, 1, extendPacket4 0x119⟩,
      ⟨0, 2, extendPacket4 0x7220⟩,
      ⟨0, 4, extendPacket4 0x6205⟩,
      ⟨0, 5, extendPacket4 0x4aab⟩,
      ⟨0, 6, extendPacket4 0x2802⟩,
      ⟨1, 2, extendPacket4 0x10dc⟩,
      ⟨1, 4, extendPacket4 0x14c⟩,
      ⟨1, 5, extendPacket4 0xa8c⟩,
      ⟨2, 3, extendPacket4 0x1190⟩,
      ⟨2, 4, extendPacket4 0x5002⟩,
      ⟨2, 5, extendPacket4 0x5b6e⟩,
      ⟨3, 5, extendPacket4 0xad9⟩,
      ⟨4, 5, extendPacket4 0xac⟩,
      ⟨5, 6, extendPacket4 0x28ae⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9, extendPacket4 0x5c, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x5f, extendPacket4 0x348⟩,
      ⟨extendPacket4 0xf9, extendPacket4 0x64, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x6e, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0xac⟩,
      ⟨0, 2, extendPacket4 0x14c⟩,
      ⟨0, 5, extendPacket4 0xa8c⟩,
      ⟨0, 6, extendPacket4 0xa20⟩,
      ⟨1, 2, extendPacket4 0x1b5⟩,
      ⟨1, 3, extendPacket4 0x55⟩,
      ⟨1, 4, extendPacket4 0xac⟩,
      ⟨1, 5, extendPacket4 0xb39⟩,
      ⟨1, 6, extendPacket4 0xa20⟩,
      ⟨2, 3, extendPacket4 0x1e0⟩,
      ⟨2, 4, extendPacket4 0x549⟩,
      ⟨2, 5, extendPacket4 0x55⟩,
      ⟨3, 4, extendPacket4 0x405⟩,
      ⟨3, 5, extendPacket4 0xac⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4, extendPacket4 0x32, extendPacket4 0x78⟩,
      ⟨extendPacket4 0xff, extendPacket4 0x3f, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x5b, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x119⟩,
      ⟨0, 2, extendPacket4 0x413e⟩,
      ⟨0, 4, extendPacket4 0x55⟩,
      ⟨0, 5, extendPacket4 0x4027⟩,
      ⟨0, 6, extendPacket4 0x4027⟩,
      ⟨1, 2, extendPacket4 0x1190⟩,
      ⟨1, 3, extendPacket4 0xf9⟩,
      ⟨1, 4, extendPacket4 0x1e0⟩,
      ⟨1, 5, extendPacket4 0x1089⟩,
      ⟨1, 6, extendPacket4 0x119⟩,
      ⟨2, 3, extendPacket4 0xac⟩,
      ⟨2, 4, extendPacket4 0x14c⟩,
      ⟨2, 5, extendPacket4 0x4072⟩,
      ⟨2, 6, extendPacket4 0x413e⟩,
      ⟨3, 4, extendPacket4 0xf9⟩,
      ⟨3, 5, extendPacket4 0xac⟩,
      ⟨3, 6, extendPacket4 0x55⟩,
      ⟨4, 5, extendPacket4 0x55⟩,
      ⟨4, 6, extendPacket4 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf2, extendPacket4 0x51, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0xfd, extendPacket4 0x56, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xe8, extendPacket4 0x60, extendPacket4 0x5280⟩], [
      ⟨0, 1, extendPacket4 0x1b5⟩,
      ⟨0, 5, extendPacket4 0x6889⟩,
      ⟨0, 6, extendPacket4 0x6205⟩,
      ⟨1, 2, extendPacket4 0x1190⟩,
      ⟨1, 5, extendPacket4 0xb95⟩,
      ⟨1, 6, extendPacket4 0x1b5⟩,
      ⟨2, 4, extendPacket4 0x5002⟩,
      ⟨2, 5, extendPacket4 0x1b1c⟩,
      ⟨2, 6, extendPacket4 0x413e⟩,
      ⟨4, 5, extendPacket4 0xa8c⟩,
      ⟨4, 6, extendPacket4 0xa20⟩,
      ⟨5, 6, extendPacket4 0x228e⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2, extendPacket4 0x69, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x6a, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x6d, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0xb6, extendPacket4 0xb, extendPacket4 0x140a⟩], [
      ⟨0, 1, extendPacket4 0x413e⟩,
      ⟨0, 2, extendPacket4 0x6600⟩,
      ⟨0, 5, extendPacket4 0x4027⟩,
      ⟨0, 6, extendPacket4 0x4027⟩,
      ⟨1, 2, extendPacket4 0x4192⟩,
      ⟨1, 5, extendPacket4 0x113c⟩,
      ⟨1, 6, extendPacket4 0x119⟩,
      ⟨2, 5, extendPacket4 0x5f92⟩,
      ⟨2, 6, extendPacket4 0x5f3e⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x53, extendPacket4 0x5, extendPacket4 0x2442⟩,
      ⟨extendPacket4 0xa8, extendPacket4 0x8, extendPacket4 0x4444⟩,
      ⟨extendPacket4 0xa7, extendPacket4 0xf, extendPacket4 0x6006⟩], [
      ⟨0, 1, extendPacket4 0x2222⟩,
      ⟨0, 2, extendPacket4 0x6600⟩,
      ⟨0, 3, extendPacket4 0x2277⟩,
      ⟨1, 2, extendPacket4 0x4072⟩,
      ⟨1, 3, extendPacket4 0x55⟩,
      ⟨2, 3, extendPacket4 0x4fc⟩,
      ⟨2, 5, extendPacket4 0x228e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4981

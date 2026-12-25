import Levine.ChartWalshData.SignedPivot5_1361Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_1361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0x3101b2, 0xd600d9], 7, ![
    ⟨extendPacket1 0x1320124, extendPacket1 0x62027c18⟩,
    ⟨extendPacket1 0x80111, extendPacket1 0x7f805101⟩,
    ⟨extendPacket1 0x9100b2, extendPacket1 0x57016402⟩,
    ⟨extendPacket1 0x1700150, extendPacket1 0x5240514⟩,
    ⟨extendPacket1 0x8401c0, extendPacket1 0x7a280740⟩,
    ⟨extendPacket1 0xc000e0, extendPacket1 0x3100320⟩,
    ⟨extendPacket1 0x1c00188, extendPacket1 0x7407980⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8c0035, extendPacket1 0x120003, extendPacket1 0x5282409⟩,
      ⟨extendPacket1 0x1f20196, extendPacket1 0x210005, extendPacket1 0x21121818⟩,
      ⟨extendPacket1 0x510041, extendPacket1 0x24000a, extendPacket1 0x44111414⟩,
      ⟨extendPacket1 0x130165, extendPacket1 0x2d000b, extendPacket1 0x30302805⟩,
      ⟨extendPacket1 0x1b0035, extendPacket1 0x2f0003, extendPacket1 0x48030000⟩,
      ⟨extendPacket1 0x440035, extendPacket1 0x300003, extendPacket1 0x18180000⟩], [
      ⟨0, 1, extendPacket1 0x595f19f8⟩,
      ⟨0, 2, extendPacket1 0x2db181d⟩,
      ⟨0, 3, extendPacket1 0x63232db5⟩,
      ⟨0, 5, extendPacket1 0x23840000⟩,
      ⟨1, 2, extendPacket1 0x361d0000⟩,
      ⟨1, 3, extendPacket1 0x18011089⟩,
      ⟨1, 4, extendPacket1 0x1d3d0000⟩,
      ⟨1, 5, extendPacket1 0x27410000⟩,
      ⟨2, 3, extendPacket1 0x2db0000⟩,
      ⟨2, 4, extendPacket1 0x8a40000⟩,
      ⟨3, 4, extendPacket1 0x3220000⟩,
      ⟨3, 5, extendPacket1 0x2db0000⟩,
      ⟨4, 5, extendPacket1 0x1f90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1650022, extendPacket1 0x1c001c, extendPacket1 0x28056600⟩,
      ⟨extendPacket1 0x4c01f1, extendPacket1 0x320022, extendPacket1 0x6181221⟩,
      ⟨extendPacket1 0x1e70004, extendPacket1 0x350031, extendPacket1 0xc126060⟩,
      ⟨extendPacket1 0x1ef0031, extendPacket1 0x370032, extendPacket1 0x22111441⟩,
      ⟨extendPacket1 0x60022, extendPacket1 0x39001c, extendPacket1 0x1e0000⟩], [
      ⟨0, 1, extendPacket1 0x2e1c4172⟩,
      ⟨0, 2, extendPacket1 0x2db24c4⟩,
      ⟨0, 3, extendPacket1 0x20a67523⟩,
      ⟨0, 4, extendPacket1 0x2c1170⟩,
      ⟨0, 5, extendPacket1 0x225161e4⟩,
      ⟨1, 2, extendPacket1 0xc4d4520⟩,
      ⟨1, 3, extendPacket1 0x9711170⟩,
      ⟨1, 4, extendPacket1 0x2c01e5⟩,
      ⟨1, 5, extendPacket1 0xf430260⟩,
      ⟨2, 3, extendPacket1 0x2f70000⟩,
      ⟨2, 4, extendPacket1 0x8a40385⟩,
      ⟨2, 5, extendPacket1 0x4c50000⟩,
      ⟨3, 4, extendPacket1 0x2db0399⟩,
      ⟨3, 5, extendPacket1 0x1d50000⟩,
      ⟨4, 5, extendPacket1 0x62e⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x420045, extendPacket1 0x9003b, extendPacket1 0x24240c21⟩,
      ⟨extendPacket1 0x4a01e6, extendPacket1 0xb003d, extendPacket1 0x10a41122⟩,
      ⟨extendPacket1 0x150188, extendPacket1 0x140040, extendPacket1 0x24091980⟩,
      ⟨extendPacket1 0x1d002b, extendPacket1 0x160046, extendPacket1 0x10890483⟩], [
      ⟨0, 1, extendPacket1 0x15990971⟩,
      ⟨0, 2, extendPacket1 0x23840452⟩,
      ⟨0, 3, extendPacket1 0x22511801⟩,
      ⟨0, 4, extendPacket1 0x22511801⟩,
      ⟨0, 5, extendPacket1 0x1801⟩,
      ⟨0, 6, extendPacket1 0x1801⟩,
      ⟨1, 2, extendPacket1 0x169714c7⟩,
      ⟨1, 3, extendPacket1 0x169701f9⟩,
      ⟨1, 4, extendPacket1 0x16bb05ab⟩,
      ⟨1, 5, extendPacket1 0x1e5⟩,
      ⟨1, 6, extendPacket1 0x1e5⟩,
      ⟨2, 3, extendPacket1 0x452⟩,
      ⟨2, 4, extendPacket1 0x5ab⟩,
      ⟨2, 5, extendPacket1 0x5ab⟩,
      ⟨2, 6, extendPacket1 0x5ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80181, extendPacket1 0x2001a, extendPacket1 0x55005005⟩,
      ⟨extendPacket1 0x1e10017, extendPacket1 0xc001f, extendPacket1 0x50054803⟩,
      ⟨extendPacket1 0x1e90026, extendPacket1 0xe002d, extendPacket1 0x5051806⟩], [
      ⟨0, 1, extendPacket1 0x42501c53⟩,
      ⟨0, 2, extendPacket1 0x42505450⟩,
      ⟨0, 3, extendPacket1 0x425001e5⟩,
      ⟨0, 4, extendPacket1 0x1db6⟩,
      ⟨0, 5, extendPacket1 0x1c53⟩,
      ⟨1, 2, extendPacket1 0x1e1f05ab⟩,
      ⟨1, 3, extendPacket1 0x144c001c⟩,
      ⟨2, 3, extendPacket1 0x322001c⟩,
      ⟨2, 4, extendPacket1 0x8a405ab⟩,
      ⟨2, 5, extendPacket1 0x44e⟩,
      ⟨3, 4, extendPacket1 0x1c⟩,
      ⟨3, 5, extendPacket1 0x1c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe01e2, extendPacket1 0x3b000c, extendPacket1 0x60062112⟩,
      ⟨extendPacket1 0x1820185, extendPacket1 0x49002b, extendPacket1 0x60062121⟩,
      ⟨extendPacket1 0xe0013, extendPacket1 0x3b002e, extendPacket1 0x33⟩], [
      ⟨0, 1, extendPacket1 0x630f6453⟩,
      ⟨0, 2, extendPacket1 0x6001⟩,
      ⟨0, 3, extendPacket1 0x1f90000⟩,
      ⟨0, 4, extendPacket1 0x62f60000⟩,
      ⟨0, 5, extendPacket1 0x630f35b4⟩,
      ⟨0, 6, extendPacket1 0x630f0000⟩,
      ⟨1, 2, extendPacket1 0x408b⟩,
      ⟨1, 3, extendPacket1 0x2c0000⟩,
      ⟨1, 4, extendPacket1 0x322062e⟩,
      ⟨1, 5, extendPacket1 0x30e130c⟩,
      ⟨1, 6, extendPacket1 0x30e0000⟩,
      ⟨2, 5, extendPacket1 0x5ab⟩,
      ⟨3, 4, extendPacket1 0x1d50000⟩,
      ⟨3, 5, extendPacket1 0x30e0000⟩,
      ⟨3, 6, extendPacket1 0x30e0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1361

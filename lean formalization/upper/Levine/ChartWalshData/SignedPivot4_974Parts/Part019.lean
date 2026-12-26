import Levine.ChartWalshData.SignedPivot4_974Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_974

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x950095005100d4], 7, ![
    ⟨extendPacket1 0xd200d2005200b1, extendPacket1 0x5d425d4265426d01⟩,
    ⟨extendPacket1 0x31003100a40052, extendPacket1 0x5501550140286542⟩,
    ⟨extendPacket1 0x8000800880008, extendPacket1 0x7f807f8047807f80⟩,
    ⟨extendPacket1 0x90009000310090, extendPacket1 0x3804380455013804⟩,
    ⟨extendPacket1 0x20002000200020, extendPacket1 0x50005000500050⟩,
    ⟨extendPacket1 0x40004000500064, extendPacket1 0x320032003247b08⟩,
    ⟨extendPacket1 0xe400e4008000c0, extendPacket1 0x4308430838003b20⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa900a900880029, extendPacket1 0xe000e0004000d, extendPacket1 0x285028507800285⟩,
      ⟨extendPacket1 0x28002800020028, extendPacket1 0x14001400210014, extendPacket1 0x780078006060780⟩,
      ⟨extendPacket1 0x220022002e0001, extendPacket1 0x39003900270019, extendPacket1 0x606060601860505⟩,
      ⟨extendPacket1 0x13001300880029, extendPacket1 0x3b003b0004000d, extendPacket1 0x303030300000000⟩], [
      ⟨0, 1, extendPacket1 0x1ab01ab01870000⟩,
      ⟨0, 2, extendPacket1 0xc050c0504831f81⟩,
      ⟨0, 3, extendPacket1 0xc050c0500001c82⟩,
      ⟨0, 4, extendPacket1 0x92d092d000008ad⟩,
      ⟨0, 5, extendPacket1 0xc050c0507800000⟩,
      ⟨1, 2, extendPacket1 0xb850b8501870000⟩,
      ⟨1, 3, extendPacket1 0x886088600000000⟩,
      ⟨1, 4, extendPacket1 0x1ab01ab00000000⟩,
      ⟨1, 5, extendPacket1 0x303030301870000⟩,
      ⟨2, 3, extendPacket1 0xb850b8500000bae⟩,
      ⟨2, 4, extendPacket1 0x2a802a8000002a8⟩,
      ⟨2, 5, extendPacket1 0x2840000⟩,
      ⟨3, 4, extendPacket1 0x8860886000008ad⟩,
      ⟨3, 5, extendPacket1 0x886088600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008002c0008, extendPacket1 0x4000400060004, extendPacket1 0x780078007805500⟩,
      ⟨extendPacket1 0x2000200220021, extendPacket1 0x29002900310009, extendPacket1 0x606060606065500⟩,
      ⟨extendPacket1 0xa000a000e0008, extendPacket1 0x2d002d00370004, extendPacket1 0x186018601860000⟩], [
      ⟨0, 1, extendPacket1 0x4830000⟩,
      ⟨0, 2, extendPacket1 0x2f822f8204834d0e⟩,
      ⟨0, 3, extendPacket1 0x2c812c8100005da2⟩,
      ⟨0, 4, extendPacket1 0x5040000⟩,
      ⟨0, 5, extendPacket1 0x7800000⟩,
      ⟨1, 2, extendPacket1 0x3030000⟩,
      ⟨1, 5, extendPacket1 0x1870000⟩,
      ⟨2, 3, extendPacket1 0xb850b8500001801⟩,
      ⟨2, 4, extendPacket1 0x2840000⟩,
      ⟨2, 5, extendPacket1 0x780078002840000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x11001100840017, extendPacket1 0x1200120012002b, extendPacket1 0x111111110078004b⟩,
      ⟨extendPacket1 0x190019001f001f, extendPacket1 0x160016002f002f, extendPacket1 0x8910891004b004b⟩,
      ⟨extendPacket1 0x2a002a00130017, extendPacket1 0x3d003d0039002b, extendPacket1 0x1980198000330000⟩], [
      ⟨0, 1, extendPacket1 0x415e0000⟩,
      ⟨0, 2, extendPacket1 0x32f932f96a5f0303⟩,
      ⟨0, 3, extendPacket1 0x29a929a900000000⟩,
      ⟨0, 4, extendPacket1 0x415e0000⟩,
      ⟨0, 5, extendPacket1 0x1f811f8102a80780⟩,
      ⟨1, 2, extendPacket1 0x1ab01ab410c0052⟩,
      ⟨1, 3, extendPacket1 0x19aa19aa01ab0000⟩,
      ⟨1, 4, extendPacket1 0x40d90000⟩,
      ⟨1, 5, extendPacket1 0x1ab0000⟩,
      ⟨2, 3, extendPacket1 0x1ab01ab18010000⟩,
      ⟨2, 4, extendPacket1 0x52005200000000⟩,
      ⟨2, 5, extendPacket1 0x483048300000528⟩,
      ⟨2, 6, extendPacket1 0x30030000⟩,
      ⟨3, 4, extendPacket1 0x1d50000⟩,
      ⟨4, 5, extendPacket1 0x520000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_974

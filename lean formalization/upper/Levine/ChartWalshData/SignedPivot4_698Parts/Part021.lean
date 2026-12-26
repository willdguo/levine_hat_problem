import Levine.ChartWalshData.SignedPivot4_698Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x31003100310031004100cb0072004e, 0x760076007600760072000000b80000], 3, ![
    ⟨extendPacket1 0x60006000600060004000300010001, extendPacket1 0x1e1e1e1e1e1e1e1e7878333355555555⟩,
    ⟨extendPacket1 0x80008000800080008000400040006, extendPacket1 0x7f807f807f807f807f80787878781e1e⟩,
    ⟨extendPacket1 0x1300130013001300120009001a000a, extendPacket1 0x333733373337333766622ad519e219e6⟩], [
    ⟨16, [
      ⟨extendPacket1 0x130013001300130008000a0005000c, extendPacket1 0x40004000400040002000500030006, extendPacket1 0x330033003300330066001122282802a8⟩,
      ⟨extendPacket1 0x150015001500150016000d001a000d, extendPacket1 0x50005000500050005000600040007, extendPacket1 0x2d002d002d002d001e00502808a202a8⟩,
      ⟨extendPacket1 0x1b001b001b001b001a000e001e000c, extendPacket1 0x60006000600060006000700060006, extendPacket1 0xc210c210c210c211980410a208a0000⟩,
      ⟨extendPacket1 0x1d001d001d001d001e000a0005000c, extendPacket1 0x70007000700070007000500030006, extendPacket1 0x12211221122112216180000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2e032e032e032e033da379ab3988332a⟩,
      ⟨0, 2, extendPacket1 0x15a115a115a115a14a812c28522814aa⟩,
      ⟨1, 2, extendPacket1 0x140a140a140a140a2e28212179ab1501⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x600060006000600040003001b0007, extendPacket1 0x10001000100010001000100050003, extendPacket1 0x1e001e001e001e006060300304834803⟩,
      ⟨extendPacket1 0x800080008000800120004001f000b, extendPacket1 0x20002000200020004000200070005, extendPacket1 0x1e001e001e001e006060780004834803⟩,
      ⟨extendPacket1 0x600060006000600040007001b0007, extendPacket1 0x10001000100010001000300050003, extendPacket1 0x480300000000⟩], [
      ⟨0, 1, extendPacket1 0xf030f030f030f034222500215a17123⟩,
      ⟨0, 2, extendPacket1 0x158015801580158032e52c2852285603⟩,
      ⟨1, 2, extendPacket1 0x140a140a140a140a5029212153833d03⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_698

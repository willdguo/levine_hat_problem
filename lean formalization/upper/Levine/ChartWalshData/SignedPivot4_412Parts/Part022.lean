import Levine.ChartWalshData.SignedPivot4_412Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot4_412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xfd007e], 7, ![
    ⟨extendPacket2 0xf200d1, extendPacket2 0x43027001⟩,
    ⟨extendPacket2 0xd100f2, extendPacket2 0x70014302⟩,
    ⟨extendPacket2 0x6c006c, extendPacket2 0x6880688⟩,
    ⟨extendPacket2 0x180018, extendPacket2 0x7f847f84⟩,
    ⟨extendPacket2 0x880080, extendPacket2 0x5b902410⟩,
    ⟨extendPacket2 0x480048, extendPacket2 0x7ec07ec0⟩,
    ⟨extendPacket2 0xa000a8, extendPacket2 0x24205ba0⟩], [
    ⟨16, [
      ⟨extendPacket2 0xa50023, extendPacket2 0xe0003, extendPacket2 0x9093003⟩,
      ⟨extendPacket2 0x880018, extendPacket2 0x100008, extendPacket2 0x4b001980⟩,
      ⟨extendPacket2 0x1600a5, extendPacket2 0x15000d, extendPacket2 0x6180909⟩,
      ⟨extendPacket2 0x35001e, extendPacket2 0x160016, extendPacket2 0x2409208a⟩,
      ⟨extendPacket2 0xe0023, extendPacket2 0x1d0003, extendPacket2 0x60180000⟩], [
      ⟨0, 1, extendPacket2 0x61241143⟩,
      ⟨0, 2, extendPacket2 0x46652409⟩,
      ⟨0, 3, extendPacket2 0x41411801⟩,
      ⟨0, 4, extendPacket2 0x4141646e⟩,
      ⟨1, 2, extendPacket2 0x4b001ca⟩,
      ⟨1, 3, extendPacket2 0x28310000⟩,
      ⟨1, 4, extendPacket2 0x408b4067⟩,
      ⟨2, 3, extendPacket2 0x9420888⟩,
      ⟨2, 4, extendPacket2 0x46c00ec⟩,
      ⟨3, 4, extendPacket2 0xc380000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x230086, extendPacket2 0x3000e, extendPacket2 0x3003120c⟩,
      ⟨extendPacket2 0x18003d, extendPacket2 0x80015, extendPacket2 0x78001089⟩,
      ⟨extendPacket2 0x860049, extendPacket2 0xd0019, extendPacket2 0x18060285⟩,
      ⟨extendPacket2 0x410086, extendPacket2 0x1a000e, extendPacket2 0x50050000⟩], [
      ⟨0, 1, extendPacket2 0x223b0000⟩,
      ⟨0, 2, extendPacket2 0x43c34209⟩,
      ⟨0, 3, extendPacket2 0x48df1065⟩,
      ⟨0, 4, extendPacket2 0x42095002⟩,
      ⟨1, 2, extendPacket2 0x52804209⟩,
      ⟨1, 3, extendPacket2 0x70671065⟩,
      ⟨1, 4, extendPacket2 0x10894209⟩,
      ⟨2, 3, extendPacket2 0x85400ec⟩,
      ⟨2, 4, extendPacket2 0x72400ec⟩,
      ⟨3, 4, extendPacket2 0x46c00ec⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4f004f, extendPacket2 0x70007, extendPacket2 0x4830483⟩,
      ⟨extendPacket2 0x3b003b, extendPacket2 0xb000b, extendPacket2 0x4830483⟩], [
      ⟨0, 1, extendPacket2 0x525c526c⟩,
      ⟨0, 2, extendPacket2 0x405742e5⟩,
      ⟨0, 3, extendPacket2 0x5002408b⟩,
      ⟨1, 2, extendPacket2 0x42d54067⟩,
      ⟨1, 3, extendPacket2 0x408b5002⟩,
      ⟨2, 3, extendPacket2 0x4b004b0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_412

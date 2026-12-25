import Levine.ChartWalshData.SignedPivot4_3315Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_3315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 8 1 [0x790013], 7, ![
    ⟨extendPacket5 0x6200d1, extendPacket5 0x60021241⟩,
    ⟨extendPacket5 0xb40024, extendPacket5 0x39087818⟩,
    ⟨extendPacket5 0x1100c8, extendPacket5 0x55413880⟩,
    ⟨extendPacket5 0x800032, extendPacket5 0x41046612⟩,
    ⟨extendPacket5 0xe00020, extendPacket5 0x47600060⟩,
    ⟨extendPacket5 0x500040, extendPacket5 0x6100604⟩,
    ⟨extendPacket5 0xc800c0, extendPacket5 0x38804700⟩], [
    ⟨16, [
      ⟨extendPacket5 0x110019, extendPacket5 0x40005, extendPacket5 0x144120c1⟩,
      ⟨extendPacket5 0x250012, extendPacket5 0xe0018, extendPacket5 0x5056600⟩,
      ⟨extendPacket5 0xf10011, extendPacket5 0x140041, extendPacket5 0x12214141⟩,
      ⟨extendPacket5 0x270008, extendPacket5 0x170044, extendPacket5 0x3030780⟩,
      ⟨extendPacket5 0x20019, extendPacket5 0x190005, extendPacket5 0x660000⟩], [
      ⟨0, 1, extendPacket5 0x40277214⟩,
      ⟨0, 2, extendPacket5 0x20eb13ef⟩,
      ⟨0, 3, extendPacket5 0x21a7051c⟩,
      ⟨0, 4, extendPacket5 0x230138e⟩,
      ⟨0, 6, extendPacket5 0x567⟩,
      ⟨1, 2, extendPacket5 0x65d03003⟩,
      ⟨1, 3, extendPacket5 0x21a76180⟩,
      ⟨1, 4, extendPacket5 0x2517113⟩,
      ⟨1, 6, extendPacket5 0x4a85⟩,
      ⟨2, 3, extendPacket5 0x57d0601⟩,
      ⟨2, 4, extendPacket5 0x10e80000⟩,
      ⟨2, 6, extendPacket5 0xb8f⟩,
      ⟨3, 4, extendPacket5 0x12d051c⟩,
      ⟨3, 6, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x560004, extendPacket5 0xb0012, extendPacket5 0x18061818⟩,
      ⟨extendPacket5 0x13001d, extendPacket5 0x1d0017, extendPacket5 0x3031089⟩,
      ⟨extendPacket5 0x23002c, extendPacket5 0x250046, extendPacket5 0x11110198⟩,
      ⟨extendPacket5 0x60015, extendPacket5 0x2b0053, extendPacket5 0xa140909⟩], [
      ⟨0, 1, extendPacket5 0x40270892⟩,
      ⟨0, 2, extendPacket5 0x208a1089⟩,
      ⟨0, 3, extendPacket5 0x51c⟩,
      ⟨0, 4, extendPacket5 0x208a138e⟩,
      ⟨0, 6, extendPacket5 0x158f⟩,
      ⟨1, 2, extendPacket5 0x30620000⟩,
      ⟨1, 3, extendPacket5 0x51830000⟩,
      ⟨1, 4, extendPacket5 0x21c6181b⟩,
      ⟨1, 5, extendPacket5 0x1a310000⟩,
      ⟨1, 6, extendPacket5 0x1093⟩,
      ⟨2, 3, extendPacket5 0x61031d⟩,
      ⟨2, 4, extendPacket5 0x6010888⟩,
      ⟨2, 5, extendPacket5 0x4310000⟩,
      ⟨2, 6, extendPacket5 0xb8f⟩,
      ⟨3, 4, extendPacket5 0x2510000⟩,
      ⟨3, 5, extendPacket5 0x31d0000⟩,
      ⟨4, 5, extendPacket5 0x6010000⟩,
      ⟨4, 6, extendPacket5 0x307⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x150024, extendPacket5 0x360002, extendPacket5 0x24091818⟩,
      ⟨extendPacket5 0x1e0016, extendPacket5 0x43000a, extendPacket5 0x208a140a⟩,
      ⟨extendPacket5 0xf002b, extendPacket5 0x47000d, extendPacket5 0x4830c12⟩], [
      ⟨0, 1, extendPacket5 0x60ad1394⟩,
      ⟨0, 2, extendPacket5 0x24bb1b06⟩,
      ⟨0, 3, extendPacket5 0x506⟩,
      ⟨1, 2, extendPacket5 0x50ae1801⟩,
      ⟨1, 3, extendPacket5 0x1e1a⟩,
      ⟨1, 4, extendPacket5 0x208a0000⟩,
      ⟨1, 5, extendPacket5 0x208a0000⟩,
      ⟨1, 6, extendPacket5 0x312e0000⟩,
      ⟨2, 3, extendPacket5 0x61b⟩,
      ⟨2, 4, extendPacket5 0x6010000⟩,
      ⟨2, 5, extendPacket5 0x6010000⟩,
      ⟨2, 6, extendPacket5 0x15950000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x17000f, extendPacket5 0x2f000f, extendPacket5 0x48480483⟩,
      ⟨extendPacket5 0x4000b, extendPacket5 0x32001d, extendPacket5 0x48480483⟩], [
      ⟨0, 1, extendPacket5 0x8881801⟩,
      ⟨0, 2, extendPacket5 0x61801b06⟩,
      ⟨0, 3, extendPacket5 0x61800000⟩,
      ⟨0, 4, extendPacket5 0x60cc1089⟩,
      ⟨1, 2, extendPacket5 0x294e1093⟩,
      ⟨1, 3, extendPacket5 0x388b0506⟩,
      ⟨1, 4, extendPacket5 0x294e1801⟩,
      ⟨2, 3, extendPacket5 0x10e8031d⟩,
      ⟨2, 4, extendPacket5 0x14c0888⟩,
      ⟨3, 4, extendPacket5 0x506⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3315

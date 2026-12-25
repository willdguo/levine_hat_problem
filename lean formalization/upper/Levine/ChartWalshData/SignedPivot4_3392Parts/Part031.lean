import Levine.ChartWalshData.SignedPivot4_3392Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_3392

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xc400c400a900c8], 7, ![
    ⟨extendPacket4 0xd100d100b200d1, extendPacket4 0x3041304104123041⟩,
    ⟨extendPacket4 0x32003200a40032, extendPacket4 0x661266121a186612⟩,
    ⟨extendPacket4 0xc800c800d10024, extendPacket4 0x1a801a8030417818⟩,
    ⟨extendPacket4 0x10001000100010, extendPacket4 0x14001400140014⟩,
    ⟨extendPacket4 0x20002000a00020, extendPacket4 0x60006062600060⟩,
    ⟨extendPacket4 0xa400a400400048, extendPacket4 0x1a181a1807007880⟩,
    ⟨extendPacket4 0xc000c000c800c0, extendPacket4 0x650065001a806500⟩], [
    ⟨16, [
      ⟨extendPacket4 0x19001900a40024, extendPacket4 0x5000500020004, extendPacket4 0x20c120c118181818⟩,
      ⟨extendPacket4 0x12001200160016, extendPacket4 0x12001200030006, extendPacket4 0x606060600a0a0a0a⟩,
      ⟨extendPacket4 0xb000b00b40023, extendPacket4 0x170017000a0043, extendPacket4 0x4b004b0120c1212⟩,
      ⟨extendPacket4 0x11001100060024, extendPacket4 0x410041000b0004, extendPacket4 0x55005500001e0000⟩,
      ⟨extendPacket4 0x23002300a40024, extendPacket4 0x43004300020004, extendPacket4 0x1111111100000000⟩], [
      ⟨0, 1, extendPacket4 0x446144610b20331e⟩,
      ⟨0, 2, extendPacket4 0x2103210300003102⟩,
      ⟨0, 3, extendPacket4 0x1e0000⟩,
      ⟨0, 4, extendPacket4 0x2162216200000000⟩,
      ⟨0, 6, extendPacket4 0x2401240100000000⟩,
      ⟨1, 2, extendPacket4 0x1595159500002b1f⟩,
      ⟨1, 3, extendPacket4 0x13210000⟩,
      ⟨1, 4, extendPacket4 0x4694469400000000⟩,
      ⟨1, 6, extendPacket4 0x651d651d00000202⟩,
      ⟨2, 4, extendPacket4 0x2eb02eb00000000⟩,
      ⟨2, 6, extendPacket4 0x1097⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2b002b00120006, extendPacket4 0x700070011000e, extendPacket4 0xc120c1222220606⟩,
      ⟨extendPacket4 0x22002200710007, extendPacket4 0xa000a00140047, extendPacket4 0x606060612210303⟩,
      ⟨extendPacket4 0xa400a400230001, extendPacket4 0x20002000250049, extendPacket4 0x1818181830030505⟩,
      ⟨extendPacket4 0xb400b400120006, extendPacket4 0x2800280011000e, extendPacket4 0x120c120c00000000⟩], [
      ⟨0, 1, extendPacket4 0x79607961321268b⟩,
      ⟨0, 2, extendPacket4 0xa020a02007f2195⟩,
      ⟨0, 3, extendPacket4 0x318a318a00001097⟩,
      ⟨0, 4, extendPacket4 0x7f0000⟩,
      ⟨0, 5, extendPacket4 0x1e0000⟩,
      ⟨1, 2, extendPacket4 0xf1e0f1e03b62195⟩,
      ⟨1, 3, extendPacket4 0x241f241f0000071e⟩,
      ⟨1, 4, extendPacket4 0x10970000⟩,
      ⟨1, 5, extendPacket4 0x10970000⟩,
      ⟨1, 6, extendPacket4 0x71e⟩,
      ⟨2, 3, extendPacket4 0x1097⟩,
      ⟨2, 4, extendPacket4 0x20210000⟩,
      ⟨2, 5, extendPacket4 0xa020a0220210000⟩,
      ⟨2, 6, extendPacket4 0x502⟩,
      ⟨3, 5, extendPacket4 0x1e001e00000000⟩,
      ⟨3, 6, extendPacket4 0x51c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3392

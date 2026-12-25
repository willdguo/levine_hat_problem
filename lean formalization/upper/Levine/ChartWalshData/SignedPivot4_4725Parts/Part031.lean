import Levine.ChartWalshData.SignedPivot4_4725Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_4725

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0x440044004700c1], 7, ![
    ⟨extendPacket4 0x31003100d100d2, extendPacket4 0x5401540131210212⟩,
    ⟨extendPacket4 0xa200a2004200c4, extendPacket4 0x2322232246021c18⟩,
    ⟨extendPacket4 0x8000800080008, extendPacket4 0x7f807f807f807f80⟩,
    ⟨extendPacket4 0x80008000800010, extendPacket4 0x4404440444040014⟩,
    ⟨extendPacket4 0x20002000200020, extendPacket4 0x140014001400140⟩,
    ⟨extendPacket4 0x540054005400a1, extendPacket4 0x5808580858081011⟩,
    ⟨extendPacket4 0x900090009000e0, extendPacket4 0x4410441044106520⟩], [
    ⟨16, [
      ⟨extendPacket4 0x9b009b009b00c4, extendPacket4 0x7000700070002, extendPacket4 0x8a208a208a21818⟩,
      ⟨extendPacket4 0x2a002a001b0016, extendPacket4 0xe000e000f0003, extendPacket4 0x180618060483140a⟩,
      ⟨extendPacket4 0x28002800d400d4, extendPacket4 0x1400140028000a, extendPacket4 0x528052800c0c0c0c⟩,
      ⟨extendPacket4 0xa000a000050006, extendPacket4 0x1800180029000b, extendPacket4 0x44444444002d001e⟩,
      ⟨extendPacket4 0x20002009b00c4, extendPacket4 0x1a001a00070002, extendPacket4 0x66006600000000⟩,
      ⟨extendPacket4 0xa000a009b00c4, extendPacket4 0x1e001e00070002, extendPacket4 0x186018600000000⟩,
      ⟨extendPacket4 0x180018009b00c4, extendPacket4 0x4c004c00070002, extendPacket4 0x780078000000000⟩], [
      ⟨0, 1, extendPacket4 0x143e143e00211421⟩,
      ⟨0, 2, extendPacket4 0x4c804c8000210000⟩,
      ⟨0, 3, extendPacket4 0x576001f⟩,
      ⟨0, 4, extendPacket4 0x141c141c00000000⟩,
      ⟨0, 5, extendPacket4 0x8a90000⟩,
      ⟨0, 6, extendPacket4 0x4408440800000000⟩,
      ⟨1, 2, extendPacket4 0x22002244080000⟩,
      ⟨1, 3, extendPacket4 0x7f707f702820c20⟩,
      ⟨1, 4, extendPacket4 0x1e001e000000000⟩,
      ⟨1, 5, extendPacket4 0x4c800000⟩,
      ⟨1, 6, extendPacket4 0x340034000000000⟩,
      ⟨2, 3, extendPacket4 0x114b114b0bcb0000⟩,
      ⟨2, 4, extendPacket4 0x617061700000000⟩,
      ⟨2, 5, extendPacket4 0x48160000⟩,
      ⟨2, 6, extendPacket4 0x888088800000000⟩,
      ⟨3, 4, extendPacket4 0x495049500000000⟩,
      ⟨3, 5, extendPacket4 0x4c804c8000000000⟩,
      ⟨5, 6, extendPacket4 0x4c804c8000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8000800080008, extendPacket4 0x4000400040004, extendPacket4 0x660066004b001e00⟩,
      ⟨extendPacket4 0x22002200160024, extendPacket4 0xa000a00220042, extendPacket4 0x60606060a0a1818⟩,
      ⟨extendPacket4 0x130013001e002c, extendPacket4 0xb000b00260046, extendPacket4 0x30033003410a0618⟩,
      ⟨extendPacket4 0x11001100080008, extendPacket4 0x11001100040004, extendPacket4 0x4141414100000000⟩,
      ⟨extendPacket4 0x91009100080008, extendPacket4 0x19001900040004, extendPacket4 0x1144114400000000⟩], [
      ⟨0, 1, extendPacket4 0x300b300b00000000⟩,
      ⟨0, 2, extendPacket4 0x4408440800000000⟩,
      ⟨0, 3, extendPacket4 0x495049500000000⟩,
      ⟨0, 4, extendPacket4 0x5481548100000000⟩,
      ⟨0, 6, extendPacket4 0x29d⟩,
      ⟨1, 2, extendPacket4 0x2200220003431b7c⟩,
      ⟨1, 3, extendPacket4 0x2695269500000000⟩,
      ⟨1, 5, extendPacket4 0x4a940000⟩,
      ⟨1, 6, extendPacket4 0x1d56⟩,
      ⟨2, 5, extendPacket4 0x9490000⟩,
      ⟨3, 4, extendPacket4 0x557055700000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4725

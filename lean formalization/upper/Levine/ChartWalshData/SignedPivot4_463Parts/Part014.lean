import Levine.ChartWalshData.SignedPivot4_463Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x550055009d0073], 7, ![
    ⟨extendPacket1 0xf200f200f20091, extendPacket1 0x4302430243027151⟩,
    ⟨extendPacket1 0xb100b100510064, extendPacket1 0x7161716154017918⟩,
    ⟨extendPacket1 0x88008800a40088, extendPacket1 0x5b805b805c485b80⟩,
    ⟨extendPacket1 0x700070009000f2, extendPacket1 0x164016424044302⟩,
    ⟨extendPacket1 0x20002000400050, extendPacket1 0x30003001500154⟩,
    ⟨extendPacket1 0x44004400600060, extendPacket1 0x7928792801600160⟩,
    ⟨extendPacket1 0x80008000880080, extendPacket1 0x240024005b802400⟩], [
    ⟨16, [
      ⟨extendPacket1 0x88008800250019, extendPacket1 0x40004001e0005, extendPacket1 0x52805280210c20c1⟩,
      ⟨extendPacket1 0x3900390031008f, extendPacket1 0x600060022000f, extendPacket1 0x20c120c155001089⟩,
      ⟨extendPacket1 0x82008200360034, extendPacket1 0x9000900250012, extendPacket1 0x42424242140a3048⟩,
      ⟨extendPacket1 0x33003300020019, extendPacket1 0xb000b00290005, extendPacket1 0x3003300360060000⟩], [
      ⟨0, 1, extendPacket1 0x3577357751b025bb⟩,
      ⟨0, 2, extendPacket1 0x4209420905bf354a⟩,
      ⟨0, 3, extendPacket1 0x330033021b61089⟩,
      ⟨0, 4, extendPacket1 0x414134f8⟩,
      ⟨0, 5, extendPacket1 0x41410000⟩,
      ⟨1, 2, extendPacket1 0x34c534c514fc01af⟩,
      ⟨1, 3, extendPacket1 0x75c175c170060888⟩,
      ⟨1, 4, extendPacket1 0x454c0078⟩,
      ⟨1, 5, extendPacket1 0x44860000⟩,
      ⟨2, 3, extendPacket1 0x308d0888⟩,
      ⟨2, 4, extendPacket1 0x40d0000⟩,
      ⟨2, 5, extendPacket1 0x40d0000⟩,
      ⟨3, 4, extendPacket1 0x20040000⟩,
      ⟨3, 5, extendPacket1 0x20040000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xa000a0034001e, extendPacket1 0xd000d000c000e, extendPacket1 0x94209424848208a⟩,
      ⟨extendPacket1 0x1900190011002d, extendPacket1 0x16001600120017, extendPacket1 0xa410a4150501089⟩,
      ⟨extendPacket1 0x7000700160033, extendPacket1 0x23002300150019, extendPacket1 0x303030318183003⟩], [
      ⟨0, 1, extendPacket1 0x1f701f71484352f⟩,
      ⟨0, 2, extendPacket1 0xa0a0a0a0cfd349d⟩,
      ⟨0, 3, extendPacket1 0x1b201b20000113b⟩,
      ⟨0, 4, extendPacket1 0x30d030d00783480⟩,
      ⟨0, 5, extendPacket1 0x282028200000000⟩,
      ⟨1, 2, extendPacket1 0x3d003d50020000⟩,
      ⟨1, 3, extendPacket1 0x1ca01ca500201af⟩,
      ⟨1, 4, extendPacket1 0x45004544fe1089⟩,
      ⟨1, 5, extendPacket1 0x907090700000000⟩,
      ⟨2, 3, extendPacket1 0x93a093a187901af⟩,
      ⟨2, 4, extendPacket1 0x90709070cfd01b2⟩,
      ⟨3, 4, extendPacket1 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1300130022002a, extendPacket1 0x1b001b0019001c, extendPacket1 0x3003300342421980⟩,
      ⟨extendPacket1 0x3e003e00810004, extendPacket1 0x250025001a0022, extendPacket1 0x208a208a50501818⟩,
      ⟨extendPacket1 0x8f008f0086008c, extendPacket1 0x270027001d0026, extendPacket1 0x1089108912120198⟩], [
      ⟨0, 1, extendPacket1 0x1236123614841126⟩,
      ⟨0, 2, extendPacket1 0x1106110647b6126e⟩,
      ⟨0, 3, extendPacket1 0x408b408b000013a4⟩,
      ⟨0, 4, extendPacket1 0x18f018f00780000⟩,
      ⟨0, 5, extendPacket1 0x1b201b200001094⟩,
      ⟨1, 2, extendPacket1 0x378d378d50020888⟩,
      ⟨1, 3, extendPacket1 0x740b740b00000000⟩,
      ⟨1, 4, extendPacket1 0x350f350f00781801⟩,
      ⟨1, 5, extendPacket1 0x350f350f00000895⟩,
      ⟨2, 3, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0x1b201b2⟩,
      ⟨2, 5, extendPacket1 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a002a00070088, extendPacket1 0x1d001d00070004, extendPacket1 0x1980198003034b00⟩,
      ⟨extendPacket1 0x85008500330007, extendPacket1 0x2a002a000b000b, extendPacket1 0x909090903034b00⟩,
      ⟨extendPacket1 0xd000d00070088, extendPacket1 0x2e002e00070004, extendPacket1 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket1 0x1384138445344124⟩,
      ⟨0, 2, extendPacket1 0x888088847b6481e⟩,
      ⟨0, 3, extendPacket1 0x43bb4214⟩,
      ⟨1, 2, extendPacket1 0xb850b8540f30a17⟩,
      ⟨1, 3, extendPacket1 0x408b0895⟩,
      ⟨1, 4, extendPacket1 0x1106110601ca0000⟩,
      ⟨1, 5, extendPacket1 0x1106110600000000⟩,
      ⟨2, 3, extendPacket1 0x32d⟩,
      ⟨2, 4, extendPacket1 0x888088800000000⟩,
      ⟨2, 5, extendPacket1 0x888088800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_463

import Levine.ChartWalshData.SignedPivot5_1496Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_1496

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0x95009500950095009b0093009d0191], 8, ![
    ⟨extendPacket1 0x1b201b201b201b20051005101b200b2, extendPacket1 0x12021202120212025401540112027242⟩,
    ⟨extendPacket1 0x510051005100510124012400510024, extendPacket1 0x54015401540154011808180854017848⟩,
    ⟨extendPacket1 0x80008000800080072000800e401c8, extendPacket1 0x7f807f807f807f8067027f806d080a80⟩,
    ⟨extendPacket1 0x1d001d001d001d001d0007201d00051, extendPacket1 0x75047504750475047504670275045401⟩,
    ⟨extendPacket1 0x1400140014001400140014001400180, extendPacket1 0x61106110611061106110611061107450⟩,
    ⟨extendPacket1 0x16001600160016001600160016001a0, extendPacket1 0x61206120612061206120612061207460⟩,
    ⟨extendPacket1 0xe400e400e400e4010001d001000110, extendPacket1 0x6d086d086d086d086040750460406044⟩,
    ⟨extendPacket1 0x10001000100010001c8010001c801c0, extendPacket1 0x60406040604060400a8060400a807500⟩], [
    ⟨16, [
      ⟨extendPacket1 0x330033003300330023002b00330096, extendPacket1 0xb000b000b000b0005000d000b0003, extendPacket1 0x3030303030303033300048330030a0a⟩,
      ⟨extendPacket1 0x6a006a006a006a0016006c00a300da, extendPacket1 0xd000d000d000d0016001600130025, extendPacket1 0x180618061806180612120618221108a2⟩,
      ⟨extendPacket1 0x3b003b003b003b0015003d0016004c, extendPacket1 0xf000f000f000f0023001700150026, extendPacket1 0x48304830483048321211089121202a8⟩,
      ⟨extendPacket1 0x1220122012201220003001600330096, extendPacket1 0x190019001900190035001a000b0003, extendPacket1 0x6060606060606060033121200000000⟩,
      ⟨extendPacket1 0x280028002800280023002b00330096, extendPacket1 0x340034003400340005000d000b0003, extendPacket1 0x19801980198019800000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x18850c0f140a113b⟩,
      ⟨0, 2, extendPacket1 0x88808880888088840771d3407b30282⟩,
      ⟨0, 3, extendPacket1 0x13b913b913b913b90000113b113b1474⟩,
      ⟨0, 4, extendPacket1 0x282028202820282547d048710070000⟩,
      ⟨0, 5, extendPacket1 0x7b3⟩,
      ⟨0, 7, extendPacket1 0xa0a000000000000⟩,
      ⟨1, 2, extendPacket1 0x7b307b307b307b323c201b61c820888⟩,
      ⟨1, 3, extendPacket1 0x1b605311474⟩,
      ⟨1, 4, extendPacket1 0x51c651c651c651c60136000005310000⟩,
      ⟨1, 5, extendPacket1 0x51c651c651c651c60136000000000db9⟩,
      ⟨1, 7, extendPacket1 0xa0a0000⟩,
      ⟨2, 3, extendPacket1 0xbb60bb60bb60bb6000007b324710000⟩,
      ⟨2, 4, extendPacket1 0x49c949c949c949c947c401b624710000⟩,
      ⟨2, 5, extendPacket1 0x49c949c949c949c92076000000000000⟩,
      ⟨3, 4, extendPacket1 0x48d048d048d048d000001b600000000⟩,
      ⟨4, 5, extendPacket1 0x136000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008000800080035000800860019, extendPacket1 0x400040004000400130004000d001c, extendPacket1 0x2a802a802a802a80240933000a0a20c1⟩,
      ⟨extendPacket1 0xa300a300a300a301510023012200af, extendPacket1 0x13001300130013004100090019002f, extendPacket1 0x221122112211221114413300060620c1⟩,
      ⟨extendPacket1 0xab00ab00ab00ab0024000800250019, extendPacket1 0x1700170017001700420004001e001c, extendPacket1 0x891089108910891304800000c0c0000⟩], [
      ⟨0, 1, extendPacket1 0x1688168816881688100d000000003a71⟩,
      ⟨0, 2, extendPacket1 0x3efc3efc3efc3efc2140367e0f3b0888⟩,
      ⟨0, 3, extendPacket1 0x15bc013c1145⟩,
      ⟨0, 4, extendPacket1 0x554b0000028237c8⟩,
      ⟨0, 5, extendPacket1 0x37c8⟩,
      ⟨0, 6, extendPacket1 0x547d000000000000⟩,
      ⟨1, 2, extendPacket1 0x38f338f338f338f3247100001dbe0282⟩,
      ⟨1, 3, extendPacket1 0x13c1145⟩,
      ⟨1, 4, extendPacket1 0x100d000000000000⟩,
      ⟨1, 6, extendPacket1 0x307b000000000000⟩,
      ⟨2, 3, extendPacket1 0x274510070000⟩,
      ⟨2, 4, extendPacket1 0x2af62af62af62af66001000008880282⟩,
      ⟨2, 5, extendPacket1 0x282⟩,
      ⟨2, 6, extendPacket1 0x6001000000000000⟩,
      ⟨3, 4, extendPacket1 0x1145⟩,
      ⟨3, 5, extendPacket1 0x1145⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1496

import Levine.ChartWalshData.SignedPivot4_903Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 903 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 903 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x610061002300620055006200530031, 0x560056005500550038009c00250062], 6, ![
    ⟨extendPacket0 0x12001200b1009100f200f100b10004, extendPacket0 0x666266624801485178224b1148017878⟩,
    ⟨extendPacket0 0x8800880088008800b100e400880088, extendPacket0 0x62806280628062804801663862806280⟩,
    ⟨extendPacket0 0xf000f000d000f000f0009000120091, extendPacket0 0x1e441e441e141e441e441d0466624851⟩,
    ⟨extendPacket0 0x51005100f200d200a800b200240032, extendPacket0 0x564156417822787262d07b3278286632⟩,
    ⟨extendPacket0 0xe400e400c400e400c4006000d000f0, extendPacket0 0x6638663866686638666803401e141e44⟩,
    ⟨extendPacket0 0x800080008000800080008800800080, extendPacket0 0x1d001d001d001d001d0062801d001d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x12001200d000430002001500390004, extendPacket0 0x10001000400090005000300030001, extendPacket0 0x2222222214143003222221212a802850⟩,
      ⟨extendPacket0 0x4300430043002200190022000f0019, extendPacket0 0x900090009000c000a000c000f0006, extendPacket0 0x30033003300360062211242434802850⟩,
      ⟨extendPacket0 0xd900d900220014001b000100080004, extendPacket0 0xa000a000c0014000f001500220001, extendPacket0 0x20c120c124245028003305051e000000⟩,
      ⟨extendPacket0 0x290029001b000d0002001500390004, extendPacket0 0xe000e000f00170005000300030001, extendPacket0 0x2a802a800033002d0000000000000000⟩,
      ⟨extendPacket0 0x14001400d000430002001500390004, extendPacket0 0x140014000400090005000300030001, extendPacket0 0x18601860000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2b012241293724b700006941⟩,
      ⟨0, 2, extendPacket0 0x62c962c9421342072b01039702ac49d0⟩,
      ⟨0, 3, extendPacket0 0x33473347112c51a72937015c11260000⟩,
      ⟨0, 4, extendPacket0 0x2a502a50000408b0000001b00000000⟩,
      ⟨0, 5, extendPacket0 0x4c800000⟩,
      ⟨1, 2, extendPacket0 0xb8b0b8b691260460b1b20a020a0601a⟩,
      ⟨1, 3, extendPacket0 0x470047002a0031000025f020a00000⟩,
      ⟨1, 4, extendPacket0 0x1b0000041700000000⟩,
      ⟨1, 5, extendPacket0 0x420d0000⟩,
      ⟨2, 3, extendPacket0 0x588a588a141e11060b1b015c18010000⟩,
      ⟨2, 4, extendPacket0 0x1ae31ae3000011060000038c00000000⟩,
      ⟨2, 5, extendPacket0 0xc210000⟩,
      ⟨3, 5, extendPacket0 0x14200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x60006004c00df00dd00d30012002b, extendPacket0 0x1500150012001f001a000d0004000e, extendPacket0 0xc120c1204c808914c80212144220483⟩,
      ⟨extendPacket0 0x2f002f000f001100310023002b002f, extendPacket0 0x1b001b001b0021002200190007000f, extendPacket0 0x4830483304811115500212144220483⟩,
      ⟨extendPacket0 0xdf00df00df0008002800d30012002b, extendPacket0 0x1f001f001f00220028000d0004000e, extendPacket0 0x89108912a8019801980000000000000⟩,
      ⟨extendPacket0 0x60006000800df00dd00d30012002b, extendPacket0 0x1500150022001f001a000d0004000e, extendPacket0 0x1e0000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5620562028c0297000007804b004090⟩,
      ⟨0, 2, extendPacket0 0x25c225c24c804b1b6001054b07aa6001⟩,
      ⟨0, 3, extendPacket0 0x562056258a05891586c000000000506⟩,
      ⟨0, 4, extendPacket0 0x49ee49974940039700000000⟩,
      ⟨0, 5, extendPacket0 0x4c8049976001000000000000⟩,
      ⟨1, 2, extendPacket0 0x29c929c96b8a54815d4a20a00506601a⟩,
      ⟨1, 3, extendPacket0 0x498c409000cc000009270000⟩,
      ⟨1, 4, extendPacket0 0x320032420740900000233700000000⟩,
      ⟨1, 5, extendPacket0 0x42074587050c000000000000⟩,
      ⟨2, 3, extendPacket0 0x943094313a000002941000000000000⟩,
      ⟨2, 4, extendPacket0 0x142000000550000000000000⟩,
      ⟨2, 5, extendPacket0 0x140a00000c0b000000000000⟩,
      ⟨3, 4, extendPacket0 0x3200320048000000e6000000000000⟩,
      ⟨3, 5, extendPacket0 0x2586000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8000800390019002d0014002400db, extendPacket0 0x22002200030003001e00160008001e, extendPacket0 0x198019802a8028500285502850280285⟩,
      ⟨extendPacket0 0x1a001a001400d200df000d001d00df, extendPacket0 0x23002300140008001f0027000b001f, extendPacket0 0x19801980282828500285502850280285⟩,
      ⟨extendPacket0 0x80008002d0019002d0014002400db, extendPacket0 0x22002200170003001e00160008001e, extendPacket0 0x2a800000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2c802c86906695a1801232c4b004090⟩,
      ⟨0, 2, extendPacket0 0x33003300588a00004b5c138a02ac6001⟩,
      ⟨0, 3, extendPacket0 0x112c49d000cc0000110c0000⟩,
      ⟨0, 4, extendPacket0 0x498c00000000431c00000286⟩,
      ⟨0, 5, extendPacket0 0x9040904000000000000614600000000⟩,
      ⟨1, 2, extendPacket0 0x224222426b8a0000581a00000000601a⟩,
      ⟨1, 3, extendPacket0 0x92d600100000000182b0000⟩,
      ⟨1, 4, extendPacket0 0x628d0000000003bd00000000⟩,
      ⟨1, 5, extendPacket0 0x2a00000000⟩,
      ⟨2, 4, extendPacket0 0x138a00000000⟩,
      ⟨2, 5, extendPacket0 0x114100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 903 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 903 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 903 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_903

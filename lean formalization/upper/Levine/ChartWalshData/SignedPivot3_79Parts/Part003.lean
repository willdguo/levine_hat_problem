import Levine.ChartWalshData.SignedPivot3_79Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 79 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 79 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 7 4 [0x44004400440044004400440044004400420042004200110006004200420053, 0x390039003900390039003900390038005c0059005800420038005500150055], 5, ![
    ⟨extendPacket0 0x1a001a001a001a001a001a001a003100390024003900240031003100310031, extendPacket0 0x19e219e219e219e219e219e219e255012a8178282a8178285501550155015501⟩,
    ⟨extendPacket0 0x39003900390039003900390039001a002c0031002400080036000800080008, extendPacket0 0x2a812a812a812a812a812a812a8119e207a8550178287f801e4a7f807f807f80⟩,
    ⟨extendPacket0 0x18001800180018001800180018001800180018001800310018003400340036, extendPacket0 0x7f847f847f847f847f847f847f847f847f847f847f8455017f84782c782c1e4a⟩,
    ⟨extendPacket0 0x28002800280028002800280028002800200020002000200028002000200020, extendPacket0 0x7fd07fd07fd07fd07fd07fd07fd07fd000500050005000507fd0005000500050⟩,
    ⟨extendPacket0 0x6c006c006c006c006c006c006c006c00520052005200420040005200760050, extendPacket0 0x988098809880988098809880988098868426842684268460e206842106a0e24⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1a001a001a001a001a001a001a003100150015001d00080007000500050007, extendPacket0 0x1000100010001000100010001000100030003000300020003000500050005, extendPacket0 0x94209420942094209420942094255000909090910891980004b002d002d004b⟩,
      ⟨extendPacket0 0x39003900390039003900390039001a0018001800180015001f000d000d000f, extendPacket0 0x2000200020002000200020002000200040004000400050007000700070007, extendPacket0 0x2a802a802a802a802a802a802a8010c21980198019800909004b002d002d004b⟩,
      ⟨extendPacket0 0x23002300230023002300230023002b000d000d0005001d0007000500050007, extendPacket0 0x3000300030003000300030003000300070007000700070003000500050005, extendPacket0 0x303030303030303030303030303048310891089090910890000000000000000⟩,
      ⟨extendPacket0 0x18001800180018001800180018001800150015001d00080007000500050007, extendPacket0 0x4000400040004000400040004000400030003000300020003000500050005, extendPacket0 0x6180618061806180618061806180618000000000000000000000000000000000⟩,
      ⟨extendPacket0 0x11001100110011001100110011001900150015001d00080007000500050007, extendPacket0 0xa000a000a000a000a000a000a000900030003000300020003000500050005, extendPacket0 0x414141414141414141414141414120c100000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xb8b0b8b0b8b0b8b0b8b0b8b0b8b1583098619061886088a0714180318030601⟩,
      ⟨0, 2, extendPacket0 0x18101810181018101810181018161801803088a018119820601198219820780⟩,
      ⟨0, 3, extendPacket0 0x14c014c014c014c014c014c014c014d00000000000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x618061806180618061806180618000001108018111080181057a112c112e055e⟩,
      ⟨1, 3, extendPacket0 0xcd00cd00cd00cd00cd00cd00cd014d00000000000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x408b408b408b408b408b408b408b208a00000000000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 79 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 79 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79

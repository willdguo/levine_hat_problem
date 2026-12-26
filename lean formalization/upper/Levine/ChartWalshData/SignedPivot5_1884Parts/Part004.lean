import Levine.ChartWalshData.SignedPivot5_1884Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1884

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1bb01bb01c701a7019700b7003701b1]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x13101310131003100310051005101b2, fill 0x35013501350155015501544154411602⟩,
  ⟨fill 0xe400e400b201b201b201b201d200e4, fill 0x69086908760216021602160217426908⟩,
  ⟨fill 0xb200b2014000080008010801080008, fill 0x7602760261107f807f801f801f807f80⟩,
  ⟨fill 0x1c001c0007000700131, fill 0x71207120014401443501⟩,
  ⟨fill 0x184000001c0, fill 0x84800007120⟩], [
  ⟨0, 1, fill 0x6482648261f813d813d8000004c41420⟩,
  ⟨0, 2, fill 0x61f861f864822262222e091c057a0000⟩,
  ⟨0, 3, fill 0x34c0348c057a057a0000⟩,
  ⟨0, 4, fill 0xc6600000601⟩,
  ⟨1, 2, fill 0x2515251525a9000000000000053d0000⟩,
  ⟨1, 3, fill 0x15d915d9060107f84596⟩,
  ⟨1, 4, fill 0x601000019d2⟩,
  ⟨2, 3, fill 0xa0a037b0000⟩,
  ⟨2, 4, fill 0x31600000a0a⟩,
  ⟨3, 4, fill 0x97100004596⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1884

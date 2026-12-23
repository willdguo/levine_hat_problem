import Levine.ChartWalshData.SignedPivot3_523Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 523 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x230023002300110051006200230023, 0x7d007d00140032003a007d003c0018], 5, ![
    ⟨extendPacket0 0x210021002100440074001100290021, extendPacket0 0x5411541154117e187f4855412b915411⟩,
    ⟨extendPacket0 0x4400440008000800220074004c0044, extendPacket0 0x7e187e187f807f8067227f4801987e18⟩,
    ⟨extendPacket0 0x180018005400310019006000180018, extendPacket0 0x7f947f947e0c54052ac107247f947f94⟩,
    ⟨extendPacket0 0x620062006200620028002a006a0062, extendPacket0 0x61426142614261427ec418a21ec26142⟩,
    ⟨extendPacket0 0x480048004000400070007800400040, extendPacket0 0x79e079e006600660073078b006600660⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2100210040004c0019001100170018, extendPacket0 0x100010010000300040001000f0004, extendPacket0 0x441144110660019820c1550048033300⟩,
      ⟨extendPacket0 0xc000c00140004000a001400140007, extendPacket0 0x12001200140011000a00060016000b, extendPacket0 0x4b004b03048303010a4502878000303⟩,
      ⟨extendPacket0 0x140014001c000c0031000c0003001f, extendPacket0 0x16001600160013000c00120019000f, extendPacket0 0x78007800052802a85005052830033003⟩,
      ⟨extendPacket0 0x2a002a000300130004001100170018, extendPacket0 0x1800180019001c00110001000f0004, extendPacket0 0x8a208a2330033006060000000000000⟩,
      ⟨extendPacket0 0x1300130040004c0019001100170018, extendPacket0 0x1d001d0010000300040001000f0004, extendPacket0 0x30033003000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x76307630660003321344550220053232⟩,
      ⟨0, 2, extendPacket0 0x422342231420722073c050027421011b⟩,
      ⟨0, 3, extendPacket0 0x104f104f51807421419100002c241010⟩,
      ⟨0, 4, extendPacket0 0x445d445d000000186164044408950000⟩,
      ⟨1, 2, extendPacket0 0x29802980210800000380081a12210231⟩,
      ⟨1, 3, extendPacket0 0x9750975634503480165000002272324⟩,
      ⟨1, 4, extendPacket0 0x620062006201e00128004900000000⟩,
      ⟨2, 3, extendPacket0 0x20332033000045a0008508885002011b⟩,
      ⟨2, 4, extendPacket0 0x620000000001a940190000⟩,
      ⟨3, 4, extendPacket0 0xa400a40000000000000000008f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x180018000800080013000500180004, extendPacket0 0x4000400020002000e000700040012, extendPacket0 0x33003300330033000303090934803030⟩,
      ⟨extendPacket0 0x70007001700170017001d000f0003, extendPacket0 0xb000b000d000d001f0013000b0019, extendPacket0 0x3030303030303030303108934803030⟩,
      ⟨extendPacket0 0x1f001f001f001f0013001800180004, extendPacket0 0xf000f000f000f000e001400040012, extendPacket0 0x30033003300330030000198000000000⟩], [
      ⟨0, 1, extendPacket0 0x321232122705060102521b0022223232⟩,
      ⟨0, 2, extendPacket0 0x13b013b142036020305122134aa032a⟩,
      ⟨0, 3, extendPacket0 0x1030103014203181000000a420181174⟩,
      ⟨0, 4, extendPacket0 0x2347010d00000062⟩,
      ⟨1, 2, extendPacket0 0x21102110601052b0348081a14200000⟩,
      ⟨1, 3, extendPacket0 0x230423040527032a000000a402b52240⟩,
      ⟨1, 4, extendPacket0 0x200f082c00000062⟩,
      ⟨2, 3, extendPacket0 0x13b013b23a000000000088814200000⟩,
      ⟨2, 4, extendPacket0 0x4d000000000000⟩,
      ⟨3, 4, extendPacket0 0x22c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 523 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523

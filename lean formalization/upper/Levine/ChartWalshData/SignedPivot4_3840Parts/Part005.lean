import Levine.ChartWalshData.SignedPivot4_3840Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3840 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3840 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3840 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3840 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf200f200f200f200b7005100d100f2, 0x4500450045006400fa001c00820094], 6, ![
    ⟨extendPacket0 0xf100f100f100f100b90022005400f1, extendPacket0 0x825082508250825728166027d480825⟩,
    ⟨extendPacket0 0x8000800080008002200f400080008, extendPacket0 0x7f807f807f807f80660225087f807f80⟩,
    ⟨extendPacket0 0x220022002200e2004800b900110022, extendPacket0 0x6602660266023b027aa4728155416602⟩,
    ⟨extendPacket0 0x900090009000340090008000200034, extendPacket0 0x58305830583078085830582400647808⟩,
    ⟨extendPacket0 0xf400f400f4006000f4005800500060, extendPacket0 0x250825082508054025087ab005300540⟩,
    ⟨extendPacket0 0xa000a000a0009000a000a000e20090, extendPacket0 0x5840584058405830584058403b025830⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80008000800340022002200080008, extendPacket0 0x20002000200080002000100020002, extendPacket0 0x1980198019807800660066002a802a80⟩,
      ⟨extendPacket0 0x61006100610090009b009b007c0016, extendPacket0 0x900090009002000030005000b000c, extendPacket0 0x50055005500548300483048302a80a0a⟩,
      ⟨extendPacket0 0x50005000500610090001b0004001e, extendPacket0 0x110011001100210008000d0011000e, extendPacket0 0x2d002d002d5005483040a12828208a⟩,
      ⟨extendPacket0 0xd600d600d60001000b000200080008, extendPacket0 0x14001400140031000b002900020002, extendPacket0 0x410a410a410a00550891222200000000⟩,
      ⟨extendPacket0 0x1a001a001a00120012002200080008, extendPacket0 0x2e002e002e0034002a000100020002, extendPacket0 0x8a208a208a260602222000000000000⟩], [
      ⟨0, 1, extendPacket0 0x415a415a415a4832040a00002acf0000⟩,
      ⟨0, 2, extendPacket0 0x9680860040a00000000⟩,
      ⟨0, 3, extendPacket0 0x8e508e508e5000022b9201b019b0000⟩,
      ⟨0, 4, extendPacket0 0x96d096d096d01c700000000284d0000⟩,
      ⟨0, 5, extendPacket0 0x183018301830109a208a201b00000000⟩,
      ⟨1, 2, extendPacket0 0xdd30dd30dd36c490860000000000282⟩,
      ⟨1, 3, extendPacket0 0x10e110e110e178134057000002fb0899⟩,
      ⟨1, 4, extendPacket0 0x4d014d014d0160120000000000000000⟩,
      ⟨1, 5, extendPacket0 0x2820282028278220207000000000000⟩,
      ⟨2, 3, extendPacket0 0x40e340e340e30000000042e100002a91⟩,
      ⟨2, 4, extendPacket0 0x48a048a048a04c00000000000000000⟩,
      ⟨2, 5, extendPacket0 0x28202820282000000b1028200000000⟩,
      ⟨3, 4, extendPacket0 0x1e20000⟩,
      ⟨4, 5, extendPacket0 0x31000000a500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd000d000d00080005001500190017, extendPacket0 0x13001300130002001500160006003d, extendPacket0 0x420942094209078005282d000a41004b⟩,
      ⟨extendPacket0 0x12001200120013001c000e000c001f, extendPacket0 0x2c002c002c00050034001b0013003f, extendPacket0 0x4242424242420303052801980348004b⟩,
      ⟨extendPacket0 0x1f001f001f001b0005001900150017, extendPacket0 0x3f003f003f0007001500240015003d, extendPacket0 0x4b004b004b048300002a8009090000⟩,
      ⟨extendPacket0 0xd000d000d00080005000c00190017, extendPacket0 0x13001300130002001500320006003d, extendPacket0 0x61800000000⟩], [
      ⟨0, 1, extendPacket0 0x5002500250020ed944d801080a080031⟩,
      ⟨0, 2, extendPacket0 0xa530a530a530968000066c4004d08a8⟩,
      ⟨0, 3, extendPacket0 0x18011801180100004264427000000000⟩,
      ⟨0, 4, extendPacket0 0x108223c00000000⟩,
      ⟨0, 5, extendPacket0 0x8d108d108d100000282220800000000⟩,
      ⟨1, 2, extendPacket0 0x30a030a030a4f8300b133c403196512⟩,
      ⟨1, 3, extendPacket0 0x4b094b094b0900004264190900002208⟩,
      ⟨1, 4, extendPacket0 0x4803480348030000000000000a080640⟩,
      ⟨1, 5, extendPacket0 0x959095909590000060d040a00004229⟩,
      ⟨2, 3, extendPacket0 0x4a1000002a91⟩,
      ⟨2, 4, extendPacket0 0x30a030a030a0000000010c4004d0780⟩,
      ⟨2, 5, extendPacket0 0x4a814a814a8140a900b11a1200004229⟩,
      ⟨3, 4, extendPacket0 0x1880188018800000000189000000000⟩,
      ⟨3, 5, extendPacket0 0x180100000000⟩,
      ⟨4, 5, extendPacket0 0x9590959095900000108009100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840

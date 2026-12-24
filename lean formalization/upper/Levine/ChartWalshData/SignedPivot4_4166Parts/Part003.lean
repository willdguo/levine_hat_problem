import Levine.ChartWalshData.SignedPivot4_4166Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4166 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4166 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4166 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4166 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xd100d100f600d6003300b700d10032, 0x3e003e002b002b00e5002b00fa00dd], 6, ![
    ⟨extendPacket0 0xe200e2003100990091001900540031, extendPacket0 0x7502750254013aa145212ac17a285401⟩,
    ⟨extendPacket0 0x54005400e2004a000800ca00e200f4, extendPacket0 0x7a287a2875021ba27f800bc275026b08⟩,
    ⟨extendPacket0 0x310031006800c000620040003100e2, extendPacket0 0x540154017c8412246562024454017502⟩,
    ⟨extendPacket0 0x28002800d4002800c000fc00280048, extendPacket0 0x7ec07ec06a487ec0122414887ec07dc4⟩,
    ⟨extendPacket0 0x700070005000780070007800780070, extendPacket0 0x310031002507c9003107c907c900310⟩,
    ⟨extendPacket0 0xc000c000a800fc00f400a800c00088, extendPacket0 0x122412246ea014886b086ea012246fe0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x650065005900590059006100190027, extendPacket0 0x6000600050005000b0011000c0007, extendPacket0 0x2828282828052805280550502a800a0a⟩,
      ⟨extendPacket0 0x2800280061008a00210021004900aa, extendPacket0 0x8000800110006001900150014000c, extendPacket0 0x348034805050018614145005089108c4⟩,
      ⟨extendPacket0 0x7c007c000900130029000e001d0009, extendPacket0 0xa000a00150007001b001e00150019, extendPacket0 0x4c804c8005521210891001e420902d0⟩,
      ⟨extendPacket0 0x24002400840028006500170004002e, extendPacket0 0x120012001800080021001f0019001e, extendPacket0 0x1818181860184c802409004b6018001e⟩,
      ⟨extendPacket0 0xc000c00660062006d006100190027, extendPacket0 0x1a001a001a000a00230011000c0007, extendPacket0 0x780078181844221089000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3554355450280125030700bb0000082c⟩,
      ⟨0, 2, extendPacket0 0x28020a140000029c624d013e⟩,
      ⟨0, 3, extendPacket0 0x3005300514200a1405180c0b4a9f00c0⟩,
      ⟨0, 4, extendPacket0 0x427000007a300fc28d2013e⟩,
      ⟨0, 5, extendPacket0 0x65800000000⟩,
      ⟨1, 2, extendPacket0 0x282e282e00000027000000fc00000a14⟩,
      ⟨1, 3, extendPacket0 0x2b002b04c7c6482319500000000082c⟩,
      ⟨1, 4, extendPacket0 0x1b651b6524510000199700fc00000238⟩,
      ⟨1, 5, extendPacket0 0x348d000000000000⟩,
      ⟨2, 3, extendPacket0 0x280202bb000010e4029c09d2⟩,
      ⟨2, 4, extendPacket0 0x87400000000403000d0013e⟩,
      ⟨2, 5, extendPacket0 0x2db00000000⟩,
      ⟨3, 4, extendPacket0 0x25c025c0000000000270833029c03c6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190019006800210008001900650016, extendPacket0 0xc000c000400150002000100050006, extendPacket0 0x2a802a8078004411660020c12828140a⟩,
      ⟨extendPacket0 0xa300a30007006b0062002f0028006f, extendPacket0 0x150015000b00170004000b0008000f, extendPacket0 0x2211221148034cb34422208a2a80140a⟩,
      ⟨extendPacket0 0x690069006f001a0012006f002c0016, extendPacket0 0x1c001c000f001a0014000f00110006, extendPacket0 0x8910891300308a22222004b02a80000⟩], [
      ⟨0, 1, extendPacket0 0x502800db472820cd0000013e⟩,
      ⟨0, 2, extendPacket0 0x2409240960010ae8440802db282e013e⟩,
      ⟨0, 3, extendPacket0 0x2409240958040eb0000024f53a111420⟩,
      ⟨0, 4, extendPacket0 0x32593259000004a40784000012ef0000⟩,
      ⟨0, 5, extendPacket0 0x65800000000⟩,
      ⟨1, 2, extendPacket0 0x22162216280200db223100bb00000d35⟩,
      ⟨1, 3, extendPacket0 0x442f00000000140c0519⟩,
      ⟨1, 4, extendPacket0 0x18071807000000fc270e0000140c0000⟩,
      ⟨2, 3, extendPacket0 0x61f061f280202bb000000bb00000912⟩,
      ⟨2, 4, extendPacket0 0x27000000000000⟩,
      ⟨2, 5, extendPacket0 0x2db00000000⟩,
      ⟨3, 4, extendPacket0 0x29c029c000000000000000004830000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166

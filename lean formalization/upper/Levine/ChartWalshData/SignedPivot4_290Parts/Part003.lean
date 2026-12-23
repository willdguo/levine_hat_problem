import Levine.ChartWalshData.SignedPivot4_290Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 290 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 290 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf2001500f20091003600a600a600f2, 0x59007a009d00a60059005900da0054], 6, ![
    ⟨extendPacket0 0x6c00f900f900d200d200d200f900f1, extendPacket0 0x2a82481248168226822682224815b01⟩,
    ⟨extendPacket0 0xf900be006c000800f900f900d20008, extendPacket0 0x24816a8a02a87f802481248168227f80⟩,
    ⟨extendPacket0 0xd2007c00d2005100b80018001800d2, extendPacket0 0x682202ac6822501174947f847f846822⟩,
    ⟨extendPacket0 0x9800a800900064006c006c006c0050, extendPacket0 0x748474900b047d2802a802a802a80544⟩,
    ⟨extendPacket0 0xa0004800a800400048004800480064, extendPacket0 0xb107ac0749005407ac07ac07ac07d28⟩,
    ⟨extendPacket0 0xc8008000c800b0008000a000a800a0, extendPacket0 0x71c00b0071c00b140b000b1074900b10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x6c007c006c006c002b002b002b002b, extendPacket0 0x100040002000a0003000300030007, extendPacket0 0x2a802a802a802a808a2048304834803⟩,
      ⟨extendPacket0 0xd0016003d0035002d001800180034, extendPacket0 0xb000a0013000c000e000400040018, extendPacket0 0x2d0a0a10892121002d078007804848⟩,
      ⟨extendPacket0 0x26002d0016003d000900330033001f, extendPacket0 0xd000d0016000e001600070007001f, extendPacket0 0x606408c1212108908c403030303004b⟩,
      ⟨extendPacket0 0x38003400130033000f002b002b002b, extendPacket0 0x180014001d0025001b000300030007, extendPacket0 0x780484800333300004b000000000000⟩,
      ⟨extendPacket0 0x130022006c006c002b002b002b002b, extendPacket0 0x1e001e0002000a0003000300030007, extendPacket0 0x3030066000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x206d449400d9034840a12c142c044116⟩,
      ⟨0, 2, extendPacket0 0x2292000e00f3109c096823c22f914810⟩,
      ⟨0, 3, extendPacket0 0x6fa000000d92804002a0000000043c3⟩,
      ⟨0, 4, extendPacket0 0xe7000010500000094200000000408b⟩,
      ⟨0, 5, extendPacket0 0x28110000000000000000⟩,
      ⟨1, 2, extendPacket0 0x44430a2e02260291408b2f9123c2092c⟩,
      ⟨1, 3, extendPacket0 0x40465d8800001b650362000000000348⟩,
      ⟨1, 4, extendPacket0 0x74d594e02ff0000038500000000002a⟩,
      ⟨1, 5, extendPacket0 0x1b5a0000000000000000⟩,
      ⟨2, 3, extendPacket0 0xcd002a002a002a00cd000000000942⟩,
      ⟨2, 4, extendPacket0 0x36200241089000000cd00000000089b⟩,
      ⟨3, 4, extendPacket0 0x34600d9000000cd000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b003b002b00080006002400240008, extendPacket0 0x6000700050002000d001800180002, extendPacket0 0x48030483048319800606304830483300⟩,
      ⟨extendPacket0 0x35000f000500110022000f000f0023, extendPacket0 0x130013000b00140015001b001b0005, extendPacket0 0x9090483050511110606304830483300⟩,
      ⟨extendPacket0 0x1e003b002e00190006002400240008, extendPacket0 0x150007000e0016000d001800180002, extendPacket0 0x410a0000018608910000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x225f04c824b1000020a020a020a01b1e⟩,
      ⟨0, 2, extendPacket0 0x68de249b043b00000000108912183b94⟩,
      ⟨0, 3, extendPacket0 0x5550000204700cd002a0000⟩,
      ⟨0, 4, extendPacket0 0xe7041100000000208a00cd024c0000⟩,
      ⟨1, 2, extendPacket0 0x408b2053205319cb0000121810892811⟩,
      ⟨1, 3, extendPacket0 0x144100f300002720002a00dd0000⟩,
      ⟨1, 4, extendPacket0 0x38510870000088e270a025c00dd0000⟩,
      ⟨1, 5, extendPacket0 0x5110000000000000000⟩,
      ⟨2, 3, extendPacket0 0x16e00000385000000000000⟩,
      ⟨2, 4, extendPacket0 0x492e00000000109c0385000000000000⟩,
      ⟨3, 4, extendPacket0 0x385000000000000⟩,
      ⟨4, 5, extendPacket0 0x5110000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 290 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 290 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290

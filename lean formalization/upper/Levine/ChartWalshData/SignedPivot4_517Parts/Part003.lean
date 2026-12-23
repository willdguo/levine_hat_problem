import Levine.ChartWalshData.SignedPivot4_517Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_517

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_517


namespace Levine.ChartWalshPrice.SignedPivot4_517

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 517 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_517


namespace Levine.ChartWalshPrice.SignedPivot4_517

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 517 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x71007100710071001d0038003b0057], 7, ![
    ⟨extendPacket0 0xb200b200b200b200ba009900910091, extendPacket0 0x22022202220222025d826e8111011101⟩,
    ⟨extendPacket0 0x64006400640064009100b2006c00b2, extendPacket0 0x7b087b087b087b081101220204882202⟩,
    ⟨extendPacket0 0x8000800080008006c006c00ba0008, extendPacket0 0x7f807f807f807f80048804885d827f80⟩,
    ⟨extendPacket0 0x910091009100910018001800180050, extendPacket0 0x11011101110111017f847f847f840344⟩,
    ⟨extendPacket0 0x5000500050005000c000c000c00080, extendPacket0 0x3440344034403444710471047104450⟩,
    ⟨extendPacket0 0x800080008000800040004000400064, extendPacket0 0x44504450445044500340034003407b08⟩,
    ⟨extendPacket0 0xe000e000e000e000e000e800e800a0, extendPacket0 0x4720472047204720472038a038a04460⟩], [
    ⟨16, [
      ⟨extendPacket0 0x23002300230023002b002b002b0008, extendPacket0 0x90009000900090003000300050004, extendPacket0 0x33003300330033000483480304831980⟩,
      ⟨extendPacket0 0x470047004700470018001800180011, extendPacket0 0xb000b000b000b0008000800080011, extendPacket0 0x48034803480348031e0061801e001111⟩,
      ⟨extendPacket0 0x2b002b002b002b00160035003d0019, extendPacket0 0xd000d000d000d0015001500130015, extendPacket0 0x4830483048304830a0a090910890891⟩,
      ⟨extendPacket0 0x32003200320032003d001e00160008, extendPacket0 0x210021002100210016001600160004, extendPacket0 0x66006600660066001089208a0a0a0000⟩,
      ⟨extendPacket0 0x11001100110011002b002b002b0008, extendPacket0 0x280028002800280003000300050004, extendPacket0 0x11111111111111110000000000000000⟩,
      ⟨extendPacket0 0x19001900190019002b002b002b0008, extendPacket0 0x2c002c002c002c0003000300050004, extendPacket0 0x8910891089108910000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1b021b021b021b0214b7681714390000⟩,
      ⟨0, 2, extendPacket0 0x2ae02ae02ae02ae188f28af01571a8f⟩,
      ⟨0, 3, extendPacket0 0x22242224222422241d4862c81170138a⟩,
      ⟨0, 4, extendPacket0 0xb8b0b8b10271104⟩,
      ⟨0, 5, extendPacket0 0x22242224222422240000000000000000⟩,
      ⟨1, 2, extendPacket0 0xa260a260a260a2601f902fa0d6f0000⟩,
      ⟨1, 3, extendPacket0 0x41154115411541150000000007b30000⟩,
      ⟨1, 4, extendPacket0 0x11701170117011701007202700000000⟩,
      ⟨1, 5, extendPacket0 0x59405940594059400000000000000000⟩,
      ⟨2, 3, extendPacket0 0x61e061e061e061e0303030308881170⟩,
      ⟨2, 4, extendPacket0 0xb8b08fc⟩,
      ⟨2, 5, extendPacket0 0x4b004b004b004b00000000000000000⟩,
      ⟨3, 4, extendPacket0 0x138a138a138a138a0303030303030000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8000800080008004700470033002b, extendPacket0 0x400040004000400070007000d0007, extendPacket0 0x4c804c804c804c804803480303034c80⟩,
      ⟨extendPacket0 0x34003400340034000e002d002c0034, extendPacket0 0x12001200120012001d001d00220028, extendPacket0 0x4848484848484848410a420903484848⟩,
      ⟨extendPacket0 0x3c003c003c003c002500060007003c, extendPacket0 0x16001600160016001e001e0027002c, extendPacket0 0x4c804c804c804c809090a0a004b04c8⟩], [
      ⟨0, 1, extendPacket0 0x41cf42ef01f90000⟩,
      ⟨0, 2, extendPacket0 0x549064a00004c80⟩,
      ⟨0, 3, extendPacket0 0x4b334b3301f90000⟩,
      ⟨0, 4, extendPacket0 0x4f834f8313240000⟩,
      ⟨0, 5, extendPacket0 0x1570000⟩,
      ⟨1, 2, extendPacket0 0x499d499d499d499d008e00ad041e4c80⟩,
      ⟨1, 3, extendPacket0 0x303030303030000⟩,
      ⟨1, 4, extendPacket0 0x41414141414141410303030305e70000⟩,
      ⟨1, 5, extendPacket0 0x4e404e404e404e40000000000000000⟩,
      ⟨2, 3, extendPacket0 0x303030345f1⟩,
      ⟨2, 4, extendPacket0 0xdc10dc10dc10dc105c705e415c00000⟩,
      ⟨2, 5, extendPacket0 0x15749bd⟩,
      ⟨3, 5, extendPacket0 0x3030971⟩,
      ⟨4, 5, extendPacket0 0x4c4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x170017001700170033003300250017, extendPacket0 0x1b001b001b001b000b000b001b002b, extendPacket0 0x4b004b004b004b03030303210c004b⟩,
      ⟨extendPacket0 0x1f001f001f001f002c002c000e001f, extendPacket0 0x1f001f001f001f00240024001e002f, extendPacket0 0x4b004b004b004b03480348210c004b⟩,
      ⟨extendPacket0 0x170017001700170007000700250017, extendPacket0 0x1b001b001b001b00270027001b002b, extendPacket0 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket0 0xae0000⟩,
      ⟨0, 2, extendPacket0 0x303030303030303043e041d00000303⟩,
      ⟨0, 3, extendPacket0 0x303030322de138a⟩,
      ⟨0, 4, extendPacket0 0x238923892389238915c026c013240000⟩,
      ⟨0, 5, extendPacket0 0x177025700000000⟩,
      ⟨1, 2, extendPacket0 0x61e061e061e061e01f902fa05490303⟩,
      ⟨1, 3, extendPacket0 0x1f902fa00002389⟩,
      ⟨1, 4, extendPacket0 0x3a713a713a713a711304232405e70000⟩,
      ⟨1, 5, extendPacket0 0x4e404e404e404e40177025700000000⟩,
      ⟨2, 3, extendPacket0 0x3030303030303030303000020243a71⟩,
      ⟨2, 4, extendPacket0 0x97109710971097105c705e415c00000⟩,
      ⟨2, 5, extendPacket0 0x53d⟩,
      ⟨3, 4, extendPacket0 0x138a138a138a138a0000000000000000⟩,
      ⟨3, 5, extendPacket0 0x303030300000971⟩,
      ⟨4, 5, extendPacket0 0x4c4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_517


namespace Levine.ChartWalshPrice.SignedPivot4_517

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 517 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 517 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_517

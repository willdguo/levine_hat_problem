import Levine.ChartWalshData.SignedPivot5_2922Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2922

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2922


namespace Levine.ChartWalshPrice.SignedPivot5_2922

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2922 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2922


namespace Levine.ChartWalshPrice.SignedPivot5_2922

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2922 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0xd40146013501e3, 0x1aa01aa01aa009d], 7, ![
    ⟨extendPacket0 0x7901f901f90171, extendPacket0 0x2b81398139814421⟩,
    ⟨extendPacket0 0x12a012a012a0134, extendPacket0 0x982098209826808⟩,
    ⟨extendPacket0 0x1c001c000400140, extendPacket0 0x1304130401041124⟩,
    ⟨extendPacket0 0x13401d001d00022, extendPacket0 0x6808131013106622⟩,
    ⟨extendPacket0 0x50013401340060, extendPacket0 0x110680868080140⟩,
    ⟨extendPacket0 0x1080088008800d0, extendPacket0 0x6fa07da07da00330⟩,
    ⟨extendPacket0 0x1e801e801e80188, extendPacket0 0x6cc06cc06cc06d80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8d003900290045, extendPacket0 0xd000500090003, extendPacket0 0x408c2a802a802409⟩,
      ⟨extendPacket0 0x37010301030022, extendPacket0 0x1b000b000b0008, extendPacket0 0x4209030303036600⟩,
      ⟨extendPacket0 0x18e001e001e0067, extendPacket0 0x1e00120012000b, extendPacket0 0x6006618061804209⟩,
      ⟨extendPacket0 0x22002700370045, extendPacket0 0x220017001b0003, extendPacket0 0x6600480348030000⟩,
      ⟨extendPacket0 0x5b003900290045, extendPacket0 0x23000500090003, extendPacket0 0x483000000000000⟩], [
      ⟨0, 1, extendPacket0 0x31201d401d46482⟩,
      ⟨0, 2, extendPacket0 0x29d628e100000000⟩,
      ⟨0, 3, extendPacket0 0x2a2700e328020691⟩,
      ⟨0, 4, extendPacket0 0x28e161d561d50000⟩,
      ⟨0, 5, extendPacket0 0x2e47000000000000⟩,
      ⟨1, 2, extendPacket0 0x137032300000000⟩,
      ⟨1, 3, extendPacket0 0x408b00e303c42298⟩,
      ⟨1, 4, extendPacket0 0xe3280228020000⟩,
      ⟨1, 5, extendPacket0 0x2c6000000000000⟩,
      ⟨2, 3, extendPacket0 0x86b032300000000⟩,
      ⟨2, 4, extendPacket0 0x225480300000000⟩,
      ⟨3, 4, extendPacket0 0x86b000048030000⟩,
      ⟨3, 5, extendPacket0 0x4803000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e002900d30031, extendPacket0 0xa000900030005, extendPacket0 0x208a089130030505⟩,
      ⟨extendPacket0 0x67010d00690013, extendPacket0 0xb0015000d000d, extendPacket0 0xa0a408c20940303⟩,
      ⟨extendPacket0 0x290037008d0056, extendPacket0 0x11001b0015000e, extendPacket0 0x2a80480310890606⟩,
      ⟨extendPacket0 0x1e000e018e0031, extendPacket0 0xa001e001e0005, extendPacket0 0x1e001e0000⟩], [
      ⟨0, 1, extendPacket0 0x2c6086b383304b4⟩,
      ⟨0, 2, extendPacket0 0xa9c316f01d4⟩,
      ⟨0, 3, extendPacket0 0x224c021429d60483⟩,
      ⟨0, 4, extendPacket0 0x2ac409bf18b90000⟩,
      ⟨0, 5, extendPacket0 0x3c6⟩,
      ⟨1, 2, extendPacket0 0x13701370037⟩,
      ⟨1, 3, extendPacket0 0x28e101d401370212⟩,
      ⟨1, 4, extendPacket0 0x4068086b0000⟩,
      ⟨2, 3, extendPacket0 0x137000001d4⟩,
      ⟨2, 4, extendPacket0 0x480301370000⟩,
      ⟨3, 4, extendPacket0 0x415f095c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x10300d3005e0025, extendPacket0 0x13000300160013, extendPacket0 0x2112300360062828⟩,
      ⟨extendPacket0 0x4e0088005b0014, extendPacket0 0x1a002000230016, extendPacket0 0x4092348044222828⟩,
      ⟨extendPacket0 0x108005b00320025, extendPacket0 0x200023002e0013, extendPacket0 0x618040a124240000⟩,
      ⟨extendPacket0 0x1030062005e0025, extendPacket0 0x13002600160013, extendPacket0 0x442200000000⟩], [
      ⟨0, 1, extendPacket0 0x29d6185e29d60888⟩,
      ⟨0, 2, extendPacket0 0x888185a4168⟩,
      ⟨0, 3, extendPacket0 0x1d40000208a2298⟩,
      ⟨0, 4, extendPacket0 0x29d648e061360000⟩,
      ⟨0, 5, extendPacket0 0x29d630bf2db603c6⟩,
      ⟨1, 2, extendPacket0 0xe300e36889⟩,
      ⟨1, 3, extendPacket0 0x4803000011e50000⟩,
      ⟨1, 4, extendPacket0 0x28e128020000⟩,
      ⟨1, 5, extendPacket0 0x48310d20000⟩,
      ⟨2, 3, extendPacket0 0x11060000⟩,
      ⟨2, 4, extendPacket0 0x480349340000⟩,
      ⟨2, 5, extendPacket0 0x46005b40000⟩,
      ⟨3, 4, extendPacket0 0x4934000000000000⟩,
      ⟨3, 5, extendPacket0 0x4803000004600000⟩,
      ⟨4, 5, extendPacket0 0x48030000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2922


namespace Levine.ChartWalshPrice.SignedPivot5_2922

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2922 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2922 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2922

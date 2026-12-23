import Levine.ChartWalshData.SignedPivot4_165Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165


namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 165 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165


namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 165 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0xf100f100f100f100f100f400f1007200b200f100f500f100b300f5007200f1, 0x8e008e008e008e004c00b8000a00fd004c003c00b900f4004c007a00fc0072], 6, ![
    ⟨extendPacket0 0x5a005a005a005a005a0031006400b10031005a005a005200b100b100b90064, extendPacket0 0x188218821882188218825541790853015541188218826702530153012c817908⟩,
    ⟨extendPacket0 0x6c006c006c006c0064005a005a006c00e4006400b1000800e4005a006c0008, extendPacket0 0x68806880688068879081882188206887f48790853017f807f48188206887f80⟩,
    ⟨extendPacket0 0xb900b900b900b900b1009000b10092005a00b1009000d5005a0098009200b1, extendPacket0 0x2c812c812c812c8153010644530160221882530106442a09188279c460225301⟩,
    ⟨extendPacket0 0x98009800980098009000e4009000d80090009800e40090009000e400d80050, extendPacket0 0x79c479c479c479c406447f48064478a4064479c47f48064406447f4878a40164⟩,
    ⟨extendPacket0 0xa800a800a800a800a000a000a000e8004800a800a000a0004800a800e80060, extendPacket0 0x79d079d079d079d006500650065078b07ee079d0065006507ee079d078b00170⟩,
    ⟨extendPacket0 0xc800c800c800c800c800c800c0008800a000c000c800c000a000c800880092, extendPacket0 0x78a078a078a078a078a078a0072079c00650072078a00720065078a079c06022⟩], [
    ⟨16, [
      ⟨extendPacket0 0x36003600360036003e0031003e0005002e003e00210008001d0029002b0008, extendPacket0 0x3000300030003000300010003000b000e0003000600020013000500050002, extendPacket0 0x140a140a140a140a410a4141410a2828208a208a0505330002a820c140a13300⟩,
      ⟨extendPacket0 0x210021002100210021002e002100390012002900230017003c000f000d0023, extendPacket0 0xc000c000c000c000c000e000c00210014000c0023000d001a000b000b0024, extendPacket0 0x5050505050505055005018650052a80222220c10303030302a820c140a13300⟩,
      ⟨extendPacket0 0x11001100110011001100010011003c003c00170002001f001d0029002b0008, extendPacket0 0x14001400140014001400150014002a001a000f0025000f0013000500050002, extendPacket0 0x111111111111111111110055111102a802a8004b060630030000000000000000⟩,
      ⟨extendPacket0 0x6000600060006000e001e000e0005002e003e00210008001d0029002b0008, extendPacket0 0x1b001b001b001b001b001a001b000b000e0003000600020013000500050002, extendPacket0 0x1e001e001e001e001e4092001e000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x180118011801180141204120412003481a40309509231122082a011d20573003⟩,
      ⟨0, 2, extendPacket0 0x14801480148014800000005d41204268187c1897143727200888106300dd1114⟩,
      ⟨0, 3, extendPacket0 0xbf00bf00bf00bf107f4120585c4282034800c2000021210348106304090923⟩,
      ⟨0, 4, extendPacket0 0x1036103610361036107f417d197c00000000000000000000007c000000000000⟩,
      ⟨0, 5, extendPacket0 0x3035⟩,
      ⟨1, 2, extendPacket0 0x4b604b604b604b6412000ff000022b5126a381d177f1237000031a86001031c⟩,
      ⟨1, 3, extendPacket0 0xc3e0c3e0c3e0c3e407d0000085e08622360204808761801010910d504e20a09⟩,
      ⟨1, 4, extendPacket0 0xbf00bf00bf00bf015d00ff085e000020280000000000000000000000000000⟩,
      ⟨1, 5, extendPacket0 0x19d0000000001090000000000000000031c⟩,
      ⟨2, 3, extendPacket0 0xbf00bf00bf00bf021501540235600100a2000000000e80000020604060032a⟩,
      ⟨2, 4, extendPacket0 0xbf00bf00bf00bf0215005d0235000000a20000000000000000000000000000⟩,
      ⟨2, 5, extendPacket0 0x20bc00000000041c000000000000000020bc⟩,
      ⟨3, 4, extendPacket0 0x114011401140114021501540235000000a200000000000000a2000000000000⟩,
      ⟨3, 5, extendPacket0 0x88800000000000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165


namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 165 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165

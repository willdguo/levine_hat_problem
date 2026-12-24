import Levine.ChartWalshData.SignedPivot4_3752Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3752 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3752 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3752 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3752 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x5400b4007400b30011009400620063, 0xba005a009a00a40062007a00190095], 6, ![
    ⟨extendPacket0 0xd100d100d10011006400d100fc0025, extendPacket0 0x41414141414155417d18414113882d49⟩,
    ⟨extendPacket0 0x2200e200e200080008002200110008, extendPacket0 0x6602720272027f807f80660255417f80⟩,
    ⟨extendPacket0 0x880048008800b20011004800800074, extendPacket0 0x6e847a846e84771255417a8411047d0c⟩,
    ⟨extendPacket0 0x340098005800340022003400220022, extendPacket0 0x78086e907a9078086602780866026602⟩,
    ⟨extendPacket0 0x5800f4006000400060006000600060, extendPacket0 0x7a906c08056005040560056005600560⟩,
    ⟨extendPacket0 0xa000a000f400a00080009800980090, extendPacket0 0x116011606c08116011046e906e901110⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd100d000d000340008002200110008, extendPacket0 0x1000c000c00080002000200020002, extendPacket0 0x41411414141478007800660041410780⟩,
      ⟨extendPacket0 0x220001000100510011009300220013, extendPacket0 0x2000d000d0011000400130008001d, extendPacket0 0x66000055055050054141222266000303⟩,
      ⟨extendPacket0 0x160016000a00c6000400cd00cf001b, extendPacket0 0xa00120016001c0011001d000b001f, extendPacket0 0xa0a140a19e60a14186040a120c10483⟩,
      ⟨extendPacket0 0x100c7001600120015000b001c0008, extendPacket0 0x150013002200240015003300150002, extendPacket0 0x50503030a0a22222121048307800000⟩,
      ⟨extendPacket0 0xa000a001c00030008002200110008, extendPacket0 0x260026003400250002000200020002, extendPacket0 0x6601e002a800330000000000000000⟩,
      ⟨extendPacket0 0x45001c00d000340008002200110008, extendPacket0 0x290034000c00080002000200020002, extendPacket0 0x282802a8000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2418401f4328110c7804662506b101b5⟩,
      ⟨0, 2, extendPacket0 0x93d033746d0117f6001408b02820512⟩,
      ⟨0, 3, extendPacket0 0x407e047901d450200000006122900790⟩,
      ⟨0, 4, extendPacket0 0x1214547014051873943000013c30512⟩,
      ⟨0, 5, extendPacket0 0x407e0140000001a70000408b00000000⟩,
      ⟨1, 2, extendPacket0 0x40612307087212d00000e3804520282⟩,
      ⟨1, 3, extendPacket0 0x6a0b048c1204330400004a1566490282⟩,
      ⟨1, 4, extendPacket0 0x503910730a0a00006625051e0282⟩,
      ⟨1, 5, extendPacket0 0x62760061201e2208000046af00000000⟩,
      ⟨2, 3, extendPacket0 0x1c22120418310000028200000000⟩,
      ⟨2, 4, extendPacket0 0x40608880e4701b50061043211410000⟩,
      ⟨2, 5, extendPacket0 0x27702822cba01d40000028200000000⟩,
      ⟨3, 4, extendPacket0 0xc04000001a70000006100000000⟩,
      ⟨3, 5, extendPacket0 0x87d048c000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x479042c00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc700c600d10008001900c7000d0007, extendPacket0 0xb001e000100020006000b00170009, extendPacket0 0xa0a0a144141618020c103480285004b⟩,
      ⟨extendPacket0 0xc6000b000b00ce0022000a0009000f, extendPacket0 0x1e002b001b001e000800160026000b, extendPacket0 0x1e089140926180660001e00285004b⟩,
      ⟨extendPacket0 0x1c00cd00c70008000c001c000d0007, extendPacket0 0x2c0035002300020013001c00170009, extendPacket0 0x2a8028503480000066002a800000000⟩,
      ⟨extendPacket0 0xcd00c600c60008001d00c7000d0007, extendPacket0 0x2d001e002e00020017000b00170009, extendPacket0 0x2d0000001e000040a1000000000000⟩,
      ⟨extendPacket0 0xb00c600cd0008001900c7000d0007, extendPacket0 0x33001e003500020006000b00170009, extendPacket0 0x8910000028500000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x401f4209035618426283426800610649⟩,
      ⟨0, 2, extendPacket0 0x429d4897429d50206001014003370000⟩,
      ⟨0, 3, extendPacket0 0x50274493009449a46001413e00000790⟩,
      ⟨0, 4, extendPacket0 0x401f4407401f40ea4441014013c30000⟩,
      ⟨0, 5, extendPacket0 0x10380000415f00000000000002820000⟩,
      ⟨1, 2, extendPacket0 0x6217429d708729a500002a8004520000⟩,
      ⟨1, 3, extendPacket0 0x60015421420931860629681d00000512⟩,
      ⟨1, 4, extendPacket0 0x408b46110216208a02820061100d0000⟩,
      ⟨1, 5, extendPacket0 0x6217054100000000012d0000⟩,
      ⟨2, 3, extendPacket0 0x208a16bc16bc19840000208a06290000⟩,
      ⟨2, 4, extendPacket0 0x940e120094000000610a0a014c0000⟩,
      ⟨2, 5, extendPacket0 0xa9e0a9e2208000000000000012d0000⟩,
      ⟨3, 4, extendPacket0 0x81c0094009400000000087d00000000⟩,
      ⟨3, 5, extendPacket0 0x9404b800000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x940000000005410000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752

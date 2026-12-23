import Levine.ChartWalshData.SignedPivot4_5586Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5586 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5586 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5586 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5586 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x360036003600360022000b001f0019], 7, ![
    ⟨extendPacket0 0xb100b100b100b10011005900b100c2, extendPacket0 0x41004100410041554120c100413802⟩,
    ⟨extendPacket0 0x6200620062006200940094002a007c, extendPacket0 0x6d026d026d026d022c082c0818820c88⟩,
    ⟨extendPacket0 0x480048004800480048002a009400b1, extendPacket0 0x7580758075807580758018822c080041⟩,
    ⟨extendPacket0 0x800080008000800080008000800080, extendPacket0 0x54645464546454645464546454645464⟩,
    ⟨extendPacket0 0x300030003000300062009000780078, extendPacket0 0x1700170017001706d02547074f074f0⟩,
    ⟨extendPacket0 0x400040004000400040004000400040, extendPacket0 0xa000a000a000a000a000a000a000a00⟩,
    ⟨extendPacket0 0x94009400940094009000a000a000a0, extendPacket0 0x2c082c082c082c085470550055005500⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe300e300e300e3001100be0049000f, extendPacket0 0x130013001300130001000600190007, extendPacket0 0xc210c210c210c215500140a0055004b⟩,
      ⟨extendPacket0 0xb000b000b000b000f6001400460042, extendPacket0 0x180018001800180012000a001e0009, extendPacket0 0x1414141414141414410a1860001e0066⟩,
      ⟨extendPacket0 0x100010001000100e2000400ea004d, extendPacket0 0x1900190019001900180012002a000e, extendPacket0 0x55005500550055092400780066002d⟩,
      ⟨extendPacket0 0xf100f100f100f100bb00ba00e5000f, extendPacket0 0x21002100210021001d0014002d0007, extendPacket0 0xa410a410a410a4101860c12002d0000⟩,
      ⟨extendPacket0 0x13001300130013000800be0049000f, extendPacket0 0x2b002b002b002b0024000600190007, extendPacket0 0x30033003300330031e00000000000000⟩,
      ⟨extendPacket0 0x12001200120012001c00be0049000f, extendPacket0 0x32003200320032002e000600190007, extendPacket0 0x222222222222222202a8000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2b122b122b122b12648200000000140a⟩,
      ⟨0, 2, extendPacket0 0x11161116111611163480000005490a5f⟩,
      ⟨0, 3, extendPacket0 0x48e048e048e048e051c208a05280f77⟩,
      ⟨0, 4, extendPacket0 0x3400340034003440c2208a00550000⟩,
      ⟨0, 5, extendPacket0 0xa0a0a0a0a0a0a0a15dc000000550000⟩,
      ⟨1, 2, extendPacket0 0x51c051c051c051c0b890a0a140a0f16⟩,
      ⟨1, 3, extendPacket0 0x303a303a303a303a04ab2a0305491b7d⟩,
      ⟨1, 4, extendPacket0 0x25a225a225a225a20a0a2f1f0a3e0000⟩,
      ⟨1, 5, extendPacket0 0xb980b980b980b980a0a000011160000⟩,
      ⟨2, 3, extendPacket0 0x528052805280528003411a11143057d⟩,
      ⟨2, 4, extendPacket0 0x1122112211221122018300b70a3e0000⟩,
      ⟨2, 5, extendPacket0 0x111611161116111601830000051c0000⟩,
      ⟨3, 4, extendPacket0 0x54905490549054901e2006100000000⟩,
      ⟨3, 5, extendPacket0 0x610061006100610a6b0000140a0000⟩,
      ⟨4, 5, extendPacket0 0xa0a0a0a0a0a0a0a0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x48004800480048001400e700be00be, extendPacket0 0x4000400040004000a000700060003, extendPacket0 0x55005500550055002828004b208a140a⟩,
      ⟨extendPacket0 0xe200e200e200e20005004d001b00ba, extendPacket0 0xa000a000a000a000b000b000b0011, extendPacket0 0x11221122112211222828002d08a20c12⟩,
      ⟨extendPacket0 0x1b001b001b001b001400e300140004, extendPacket0 0xf000f000f000f000a0015000c0012, extendPacket0 0x4c804c804c804c800000003328281818⟩,
      ⟨extendPacket0 0x1a001a001a001a0014004900be00be, extendPacket0 0x16001600160016000a001900060003, extendPacket0 0x8a208a208a208a20000005500000000⟩], [
      ⟨0, 1, extendPacket0 0x4f904f904f904f900a0a00d600920a0a⟩,
      ⟨0, 2, extendPacket0 0x1920192019201922440205c0f160000⟩,
      ⟨0, 3, extendPacket0 0x528206805280000⟩,
      ⟨0, 4, extendPacket0 0xe200001116⟩,
      ⟨1, 2, extendPacket0 0x140a140a140a140a0000208a3e8a0000⟩,
      ⟨1, 3, extendPacket0 0x4b2a4b2a4b2a4b2a0000203d05ba0000⟩,
      ⟨1, 4, extendPacket0 0xf220f220f220f22000000000000051c⟩,
      ⟨2, 3, extendPacket0 0x159815981598159805490000313a0000⟩,
      ⟨2, 4, extendPacket0 0x1a601a601a601a6000000b700000000⟩,
      ⟨3, 4, extendPacket0 0x5280528052805280000003400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x49004900490049004d000d000f000b, extendPacket0 0x1d001d001d001d000f002b00070015, extendPacket0 0x55005500550055002d4224004b4830⟩,
      ⟨extendPacket0 0xea00ea00ea00ea004500ea00e300b5, extendPacket0 0x2e002e002e002e002b002c00130016, extendPacket0 0x66006600660066002d422400334830⟩,
      ⟨extendPacket0 0xeb00eb00eb00eb004d000d00ec000b, extendPacket0 0x37003700370037000f002b00140015, extendPacket0 0x330033003300330000000000780000⟩], [
      ⟨0, 1, extendPacket0 0x4db04db04db04db25960fc000001e00⟩,
      ⟨0, 2, extendPacket0 0x2415205c05490000⟩,
      ⟨0, 3, extendPacket0 0x4ef04ef04ef04ef0000443c05284408⟩,
      ⟨0, 4, extendPacket0 0x550034⟩,
      ⟨0, 5, extendPacket0 0x55005500550055049f2a8000000000⟩,
      ⟨1, 2, extendPacket0 0x51c2a80140a0000⟩,
      ⟨1, 3, extendPacket0 0x1a601a601a601a60000417505495002⟩,
      ⟨1, 4, extendPacket0 0x4ba04ba04ba04ba000000000a3e0034⟩,
      ⟨1, 5, extendPacket0 0x49f2a0300000000⟩,
      ⟨2, 3, extendPacket0 0x34417511430000⟩,
      ⟨2, 4, extendPacket0 0xa3e0000⟩,
      ⟨2, 5, extendPacket0 0xa8900000000⟩,
      ⟨3, 4, extendPacket0 0x57d057d057d057d0000000000000000⟩,
      ⟨3, 5, extendPacket0 0x340034003400340034000000000000⟩,
      ⟨4, 5, extendPacket0 0x340034003400340000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586

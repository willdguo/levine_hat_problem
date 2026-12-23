import Levine.ChartWalshData.SignedPivot4_5804Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xb700b700b700b7007400f400c300c3, 0x8800880088008800cb008800fc007c], 6, ![
    ⟨extendPacket1 0x610061006100610061006100610061, extendPacket1 0x52015201520152015201520152015201⟩,
    ⟨extendPacket1 0x5200520052005200520052003c003c, extendPacket1 0x60426042604260426042604206880688⟩,
    ⟨extendPacket1 0xa800a800a800a800d000a800280028, extendPacket1 0xec40ec40ec40ec476240ec47ec47ec4⟩,
    ⟨extendPacket1 0x40004000400040003000c800c000c8, extendPacket1 0x6100610061006100170099076100990⟩,
    ⟨extendPacket1 0x7000700070007000c400bc00520052, extendPacket1 0x7600760076007600e68768860426042⟩,
    ⟨extendPacket1 0xbc00bc00bc00bc008800f800f000f8, extendPacket1 0x76887688768876880f8008e0776008e0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2100210021002100b100dd00e8000f, extendPacket1 0x900090009000900050011000c0013, extendPacket1 0x44114411441144112424240908c40483⟩,
      ⟨extendPacket1 0x120012001200120088001400d8001b, extendPacket1 0xa000a000a000a0020001400240015, extendPacket1 0x42424242424242420780304809240483⟩,
      ⟨extendPacket1 0x70007000700070000a0016000c000f, extendPacket1 0x1000100010001000260032002a0013, extendPacket1 0x6600660066006600924140a01e00000⟩,
      ⟨extendPacket1 0x30003000300030009001700e8000f, extendPacket1 0x1b001b001b001b002d003f000c0013, extendPacket1 0x330033003300332a80004b00000000⟩], [
      ⟨0, 1, extendPacket1 0x400b400b400b400b0000300300001005⟩,
      ⟨0, 2, extendPacket1 0x4250425042504250048c146300004061⟩,
      ⟨0, 3, extendPacket1 0x460a460a460a460a428a020d00000000⟩,
      ⟨0, 4, extendPacket1 0x406d406d406d406d08b400000000426c⟩,
      ⟨0, 5, extendPacket1 0x428a520f00000000⟩,
      ⟨1, 2, extendPacket1 0x4250425042504250003c24ba02b114d3⟩,
      ⟨1, 3, extendPacket1 0x425042504250425061ad006600000000⟩,
      ⟨1, 4, extendPacket1 0x423642364236423608b40000000002d7⟩,
      ⟨1, 5, extendPacket1 0x600140d103f70000⟩,
      ⟨2, 3, extendPacket1 0x6010601060106010000000008040000⟩,
      ⟨2, 4, extendPacket1 0x45a045a045a045a00000000000040bb⟩,
      ⟨2, 5, extendPacket1 0x7ad06010b7f0000⟩,
      ⟨3, 4, extendPacket1 0x23d023d023d023d0a05020d00000000⟩,
      ⟨3, 5, extendPacket1 0x28d000001200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1100110011001100030001000f000c, extendPacket1 0x11001100110011000b000d0013002a, extendPacket1 0x14411441144114413003050504830330⟩,
      ⟨extendPacket1 0x4600460046004600140002001b0003, extendPacket1 0x260026002600260014002600150039, extendPacket1 0x18061806180618063048060604830330⟩,
      ⟨extendPacket1 0x600060006000600170003000f000c, extendPacket1 0x2e002e002e002e001f002b0013002a, extendPacket1 0xc0c0c0c0c0c0c0c004b030300000000⟩,
      ⟨extendPacket1 0x1700170017001700030001000f000c, extendPacket1 0x3f003f003f003f000b000d0013002a, extendPacket1 0x4b004b004b004b0000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x106f106f106f106f32d4026b103512b4⟩,
      ⟨0, 2, extendPacket1 0x100910091009100910390667405100da⟩,
      ⟨0, 3, extendPacket1 0x6010601060106011288420600000110⟩,
      ⟨0, 4, extendPacket1 0x125212521252125210390000426c0000⟩,
      ⟨0, 5, extendPacket1 0x10091009100910090000400b00000066⟩,
      ⟨1, 2, extendPacket1 0x601060106010601228b066714e31063⟩,
      ⟨1, 3, extendPacket1 0x66006600660066206041a700000110⟩,
      ⟨1, 4, extendPacket1 0x25b025b025b025b203a000002d702b1⟩,
      ⟨1, 5, extendPacket1 0x40d100000066⟩,
      ⟨2, 3, extendPacket1 0xe050e050e050e05000005c600000000⟩,
      ⟨2, 4, extendPacket1 0x45a045a045a045a0000000040bb0000⟩,
      ⟨2, 5, extendPacket1 0x601060106010601000004d600000000⟩,
      ⟨3, 4, extendPacket1 0x28d000000000110⟩,
      ⟨3, 5, extendPacket1 0x1ca00000000⟩,
      ⟨4, 5, extendPacket1 0x25b025b025b025b00000000000000bc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5804 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5804 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5804 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804


namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804

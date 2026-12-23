import Levine.ChartWalshData.SignedPivot3_137Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 7 3 [0x520052005200520064005400510056, 0x38003800380038003a003a0064006a], 5, ![
    ⟨extendPacket1 0x590059005900590071005900720059, extendPacket1 0x3be13be13be13be144113be177223be1⟩,
    ⟨extendPacket1 0x2c002c002c002c007a007a0008001a, extendPacket1 0x78807880788078808a208a27f8019e2⟩,
    ⟨extendPacket1 0x1a001a001a001a0018007000110070, extendPacket1 0x19e219e219e219e27f84114455511144⟩,
    ⟨extendPacket1 0x28002800280028002c002800240028, extendPacket1 0x7ff07ff07ff07ff007887ff078087ff0⟩,
    ⟨extendPacket1 0x70007000700070006800440070004c, extendPacket1 0x11441144114411446ec06948114416c8⟩], [
    ⟨8, [
      ⟨extendPacket1 0x2c002c002c002c00710070007a0001, extendPacket1 0x2000200020002000100040003000d, extendPacket1 0x7800780078007804411114408a20505⟩,
      ⟨extendPacket1 0x1a001a001a001a007a000a001b0015, extendPacket1 0x40004000400040002000600170011, extendPacket1 0x10c210c210c210c208a2006600332d00⟩,
      ⟨extendPacket1 0x71007100710071000b007100630029, extendPacket1 0x90009000900090003000900050005, extendPacket1 0x44114411441144110033441122112805⟩,
      ⟨extendPacket1 0x40004000400040018000b00260001, extendPacket1 0xa000a000a000a0004000b0019000d, extendPacket1 0x48304830483048307f8004b00a0a0000⟩,
      ⟨extendPacket1 0x700070007000700019001d002e0001, extendPacket1 0x1000100010001000110011001b000d, extendPacket1 0x114411441144114420c15280208a0000⟩,
      ⟨extendPacket1 0x500050005000500700023007a0001, extendPacket1 0x13001300130013001400030003000d, extendPacket1 0x2d002d002d002d1144030300000000⟩,
      ⟨extendPacket1 0x3600360036003600690070007a0001, extendPacket1 0x6000600060006000500040003000d, extendPacket1 0xa0a0a0a0a0a0a0a0285000000000000⟩], [
      ⟨0, 1, extendPacket1 0x17b017b017b017b0033039f28020000⟩,
      ⟨0, 2, extendPacket1 0x18c818c818c818c8624d1108222a294a⟩,
      ⟨0, 3, extendPacket1 0x4cb34cb34cb34cb3000040e52a80050f⟩,
      ⟨0, 4, extendPacket1 0x11f711f711f711f7044d52d2222a2d52⟩,
      ⟨1, 2, extendPacket1 0x22a022a022a022a0888006e00110000⟩,
      ⟨1, 3, extendPacket1 0x44934493449344930000041008880000⟩,
      ⟨1, 4, extendPacket1 0xcc00cc00cc00cc0000000008880000⟩,
      ⟨2, 3, extendPacket1 0x447⟩,
      ⟨2, 4, extendPacket1 0x35cf000000110000⟩,
      ⟨3, 4, extendPacket1 0x404500000447⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x10001000100010013007a0011001a, extendPacket1 0x190019001900190007000200040002, extendPacket1 0x4114411441144114003308a2441101e0⟩,
      ⟨extendPacket1 0x1b001b001b001b0012000100190014, extendPacket1 0x1d001d001d001d0012000d0006001c, extendPacket1 0x4830483048304830660411408916060⟩,
      ⟨extendPacket1 0x6f006f006f006f0001001700470028, extendPacket1 0x700070007000700150017000d0008, extendPacket1 0x240924092409240900554b4b48486180⟩,
      ⟨extendPacket1 0x280028002800280062001c004f001a, extendPacket1 0x80008000800080006001c000f0002, extendPacket1 0x61806180618061800606007804c80000⟩,
      ⟨extendPacket1 0x6e006e006e006e001300290011001a, extendPacket1 0x1e001e001e001e0007000500040002, extendPacket1 0x1e001e001e001e0000028500000000⟩], [
      ⟨0, 1, extendPacket1 0x258d258d258d258d00330bb70d8c01e0⟩,
      ⟨0, 2, extendPacket1 0x204620462046204600ce00a01108208a⟩,
      ⟨0, 3, extendPacket1 0x641964196419641900004136550001e0⟩,
      ⟨0, 4, extendPacket1 0x5700570057005700df536f00002106⟩,
      ⟨1, 2, extendPacket1 0x28202820282028200ec0033095b0000⟩,
      ⟨1, 3, extendPacket1 0x4180418041804180000404508880000⟩,
      ⟨1, 4, extendPacket1 0x59c059c059c059c00ec081b00000000⟩,
      ⟨2, 3, extendPacket1 0x2190219021902190000006e19804023⟩,
      ⟨2, 4, extendPacket1 0x6400640064006406cf1853000001d3⟩,
      ⟨3, 4, extendPacket1 0x40234023402340230000401800004023⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x6b006b006b006b002c0022002c001b, extendPacket1 0xd000d000d000d0008000e000a000f, extendPacket1 0x4830483048304830780600607800033⟩,
      ⟨extendPacket1 0x290029002900290045003e0002000e, extendPacket1 0x11001100110011000d00120011001e, extendPacket1 0x2850285028502850c0c208a0606001e⟩,
      ⟨extendPacket1 0x330033003300330035006700130065, extendPacket1 0x150015001500150019001300150015, extendPacket1 0x303030303030303090942090303002d⟩,
      ⟨extendPacket1 0x46004600460046002d006d0069001b, extendPacket1 0x16001600160016001d00150016000f, extendPacket1 0xc0c0c0c0c0c0c0c0285028502850000⟩,
      ⟨extendPacket1 0x37003700370037002c0022002c001b, extendPacket1 0x1f001f001f001f0008000e000a000f, extendPacket1 0x9090909090909090000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x5cb05cb05cb05cb000002b105040033⟩,
      ⟨0, 2, extendPacket1 0x27d027d027d027d07c322f5018700c4⟩,
      ⟨0, 3, extendPacket1 0x9a409a409a409a40000202a06010033⟩,
      ⟨0, 4, extendPacket1 0x570057005700570000707a0305017b⟩,
      ⟨1, 2, extendPacket1 0x2b102b102b102b10888006e0187006c⟩,
      ⟨1, 3, extendPacket1 0x42b042b042b042b0000006e01870000⟩,
      ⟨1, 4, extendPacket1 0x4d404d404d404d4088800330187005f⟩,
      ⟨2, 3, extendPacket1 0x22a022a022a022a088840450000006c⟩,
      ⟨2, 4, extendPacket1 0x57005700570057038e1015050401d3⟩,
      ⟨3, 4, extendPacket1 0x88840450000005f⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1e001e001e001e000a00160008000f, extendPacket1 0xe000e000e000e0016001a00020013, extendPacket1 0x208a208a208a208a19801e0019803003⟩,
      ⟨extendPacket1 0x1f001f001f001f0027002800350033, extendPacket1 0x17001700170017000b0008000c0007, extendPacket1 0x300330033003300309091e0009093003⟩,
      ⟨extendPacket1 0x2d002d002d002d003f0016003d000f, extendPacket1 0x1b001b001b001b000f001a000e0013, extendPacket1 0x10891089108910891089000010890000⟩], [
      ⟨0, 1, extendPacket1 0x4180418041804180888120400000000⟩,
      ⟨0, 2, extendPacket1 0x10bf10bf10bf10bf158b0000000030f9⟩,
      ⟨0, 3, extendPacket1 0x342d342d342d342d44c6000000000000⟩,
      ⟨0, 4, extendPacket1 0x20222022202220220000120400003175⟩,
      ⟨1, 2, extendPacket1 0x2190219021902190888000001870033⟩,
      ⟨1, 3, extendPacket1 0x44d08880000⟩,
      ⟨1, 4, extendPacket1 0x9b009b009b009b0888087500000033⟩,
      ⟨2, 3, extendPacket1 0x22a022a022a022a5d88000019800000⟩,
      ⟨2, 4, extendPacket1 0x3300330033003311080000000001d3⟩,
      ⟨3, 4, extendPacket1 0x42300000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 137 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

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

end Levine.ChartWalshPrice.SignedPivot3_137

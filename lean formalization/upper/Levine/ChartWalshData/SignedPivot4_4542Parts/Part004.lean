import Levine.ChartWalshData.SignedPivot4_4542Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4542 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4542 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4542 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x8c00a800d200ac], 7, ![
    ⟨extendPacket1 0x31009900910099, extendPacket1 0x5401388147013881⟩,
    ⟨extendPacket1 0x42004200540042, extendPacket1 0x602260227e286022⟩,
    ⟨extendPacket1 0xf40054000800fc, extendPacket1 0x6d287e287f8012a8⟩,
    ⟨extendPacket1 0x60006800420068, extendPacket1 0x704788460227884⟩,
    ⟨extendPacket1 0x20002800200028, extendPacket1 0x1407ec001407ec0⟩,
    ⟨extendPacket1 0x70007800700078, extendPacket1 0x710789007107890⟩,
    ⟨extendPacket1 0xa800a000c000a0, extendPacket1 0x6c80130014041300⟩], [
    ⟨16, [
      ⟨extendPacket1 0xd6008f001e00a3, extendPacket1 0xe0007000e0023, extendPacket1 0xa0a0483410a0033⟩,
      ⟨extendPacket1 0x3002800a30084, extendPacket1 0x23001000290024, extendPacket1 0x22222a8000334830⟩,
      ⟨extendPacket1 0x12001400c1001d, extendPacket1 0x32001c00310025, extendPacket1 0x4422282841414209⟩,
      ⟨extendPacket1 0xa800a3000400c6, extendPacket1 0x40002300320026, extendPacket1 0x4c80003300780a0a⟩,
      ⟨extendPacket1 0x1e002c001e00a3, extendPacket1 0x460024000e0023, extendPacket1 0x208a061800000000⟩], [
      ⟨0, 1, extendPacket1 0x208a0000417028df⟩,
      ⟨0, 2, extendPacket1 0x45602cb5415a03bf⟩,
      ⟨0, 3, extendPacket1 0x46022802408b0000⟩,
      ⟨0, 4, extendPacket1 0x4416208a43c30000⟩,
      ⟨0, 5, extendPacket1 0x454a205f415a60dc⟩,
      ⟨0, 6, extendPacket1 0x4416000000000000⟩,
      ⟨1, 2, extendPacket1 0x6c140462002a03bf⟩,
      ⟨1, 3, extendPacket1 0x408b0000002a0000⟩,
      ⟨1, 4, extendPacket1 0x2a20a001fb0000⟩,
      ⟨1, 5, extendPacket1 0x20a0205f01fb207d⟩,
      ⟨1, 6, extendPacket1 0x208a000000000000⟩,
      ⟨2, 3, extendPacket1 0xd49002a002a0000⟩,
      ⟨2, 4, extendPacket1 0x39d00000000⟩,
      ⟨2, 5, extendPacket1 0x36207ff000000f7⟩,
      ⟨2, 6, extendPacket1 0x888000000000000⟩,
      ⟨3, 5, extendPacket1 0x348000001fb0000⟩,
      ⟨4, 5, extendPacket1 0x2990000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x87008d00080027, extendPacket1 0x7001d00040007, extendPacket1 0x410a40a14c804803⟩,
      ⟨extendPacket1 0x2200890087002a, extendPacket1 0xa0029000b000a, extendPacket1 0x4224089148031806⟩,
      ⟨extendPacket1 0x130006008f000d, extendPacket1 0xb002e000f000d, extendPacket1 0x3030c1204835005⟩,
      ⟨extendPacket1 0x85001200080027, extendPacket1 0x1d003200040007, extendPacket1 0x2d442200000000⟩], [
      ⟨0, 1, extendPacket1 0x49d60d44cb431d7⟩,
      ⟨0, 2, extendPacket1 0x40a12bb5408b3982⟩,
      ⟨0, 3, extendPacket1 0x2140000477428df⟩,
      ⟨0, 4, extendPacket1 0x49d039d00000000⟩,
      ⟨0, 5, extendPacket1 0xd500000000⟩,
      ⟨1, 2, extendPacket1 0x5eb687608a22057⟩,
      ⟨1, 3, extendPacket1 0x41d7408b0a1160f6⟩,
      ⟨1, 4, extendPacket1 0x2a00000000⟩,
      ⟨1, 5, extendPacket1 0x407400000000⟩,
      ⟨2, 3, extendPacket1 0x15c046201fb00f7⟩,
      ⟨2, 4, extendPacket1 0x2a04b700000000⟩,
      ⟨2, 5, extendPacket1 0xd500000000⟩,
      ⟨3, 4, extendPacket1 0x49d000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xc60016001600d6, extendPacket1 0x260006000a000e, extendPacket1 0xa0a1e001e000a0a⟩,
      ⟨extendPacket1 0x23002a00240002, extendPacket1 0x33000a0022001a, extendPacket1 0x1221180618182222⟩,
      ⟨extendPacket1 0xea0002002c0025, extendPacket1 0x42001a0026001d, extendPacket1 0x8a2060606182828⟩,
      ⟨extendPacket1 0x2f0016001600d6, extendPacket1 0x470006000a000e, extendPacket1 0x1089000000000000⟩], [
      ⟨0, 1, extendPacket1 0x443c000000002828⟩,
      ⟨0, 2, extendPacket1 0x5c9f1900054c208a⟩,
      ⟨0, 3, extendPacket1 0x4602398a06040000⟩,
      ⟨0, 4, extendPacket1 0x5417208a00000888⟩,
      ⟨0, 5, extendPacket1 0x10010000054c0000⟩,
      ⟨0, 6, extendPacket1 0x1889000000000000⟩,
      ⟨1, 2, extendPacket1 0x441600000348002a⟩,
      ⟨1, 3, extendPacket1 0x40a120a018040000⟩,
      ⟨1, 4, extendPacket1 0x40a1208a0000002a⟩,
      ⟨1, 5, extendPacket1 0x2a000013c40000⟩,
      ⟨1, 6, extendPacket1 0x2a000000000000⟩,
      ⟨2, 3, extendPacket1 0x6a3046200000000⟩,
      ⟨2, 4, extendPacket1 0x700000003bf⟩,
      ⟨2, 5, extendPacket1 0x888000009590000⟩,
      ⟨2, 6, extendPacket1 0x888000000000000⟩,
      ⟨3, 4, extendPacket1 0x689039d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2008b000c0028, extendPacket1 0x1a003300360010, extendPacket1 0x6006483003303480⟩,
      ⟨extendPacket1 0x8400040012000f, extendPacket1 0x24003400380017, extendPacket1 0x6018483022223480⟩,
      ⟨extendPacket1 0x86008b00830028, extendPacket1 0x3e003300390010, extendPacket1 0x1e000021120000⟩], [
      ⟨0, 1, extendPacket1 0x443c088861d01180⟩,
      ⟨0, 2, extendPacket1 0x456008a200003242⟩,
      ⟨0, 3, extendPacket1 0x454a000042120000⟩,
      ⟨0, 4, extendPacket1 0x4416000000002782⟩,
      ⟨0, 5, extendPacket1 0x405e415a0000⟩,
      ⟨1, 2, extendPacket1 0x254b407403620000⟩,
      ⟨1, 3, extendPacket1 0x20a0000040a10000⟩,
      ⟨1, 4, extendPacket1 0x20a000000000243d⟩,
      ⟨1, 5, extendPacket1 0x617700d549d20000⟩,
      ⟨2, 3, extendPacket1 0x7ff000000000000⟩,
      ⟨2, 4, extendPacket1 0x2a0000000004b7⟩,
      ⟨2, 5, extendPacket1 0x36200d509590000⟩,
      ⟨3, 4, extendPacket1 0x689000000000000⟩,
      ⟨3, 5, extendPacket1 0x15c000001d10000⟩,
      ⟨4, 5, extendPacket1 0x214000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542

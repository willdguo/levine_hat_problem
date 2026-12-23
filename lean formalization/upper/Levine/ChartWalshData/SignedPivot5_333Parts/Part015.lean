import Levine.ChartWalshData.SignedPivot5_333Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_333

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 333 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x1530153015300f5, 0xec00ec01f900aa], 7, ![
    ⟨extendPacket0 0xb100b101e400b1, extendPacket0 0x5641564152085641⟩,
    ⟨extendPacket0 0x1e401e400b1015a, extendPacket0 0x5208520856413082⟩,
    ⟨extendPacket0 0x1d201d201d20098, extendPacket0 0x4c024c024c027c84⟩,
    ⟨extendPacket0 0xa000a000a001e4, extendPacket0 0x310031003105208⟩,
    ⟨extendPacket0 0x1100110011001a0, extendPacket0 0x2904290429042a10⟩,
    ⟨extendPacket0 0x880088008800c8, extendPacket0 0x7c807c807c807ce0⟩,
    ⟨extendPacket0 0x1c001c001400100, extendPacket0 0x2a602a6029602900⟩], [
    ⟨16, [
      ⟨extendPacket0 0x36003600360098, extendPacket0 0x6000600050004, extendPacket0 0x1e001e001e003480⟩,
      ⟨extendPacket0 0x8700870087000f, extendPacket0 0x700070007000b, extendPacket0 0x4803480348033480⟩,
      ⟨extendPacket0 0x11001100110098, extendPacket0 0x90009000a0004, extendPacket0 0x5500550055000000⟩,
      ⟨extendPacket0 0x27002700270098, extendPacket0 0xf000f000f0004, extendPacket0 0x303030303030000⟩], [
      ⟨0, 1, extendPacket0 0x12b012b0129027ac⟩,
      ⟨0, 2, extendPacket0 0x1cac1cac5481140a⟩,
      ⟨0, 3, extendPacket0 0x408b408b43a60000⟩,
      ⟨1, 2, extendPacket0 0x463146310e3c2190⟩,
      ⟨1, 3, extendPacket0 0x13a413a410893300⟩,
      ⟨2, 3, extendPacket0 0x7ae07ae07ae0483⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_333

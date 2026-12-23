import Levine.ChartWalshData.SignedPivot5_1650Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1650 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x42004200420032015200d100750122, 0x75007500750075007500a4016b0075], 7, ![
    ⟨extendPacket0 0x910091009100f100f101b201f101f1, extendPacket0 0x5161516151615021502108023a213a21⟩,
    ⟨extendPacket0 0x1080108010801080008010800b20008, extendPacket0 0x15801580158015807f80158062027f80⟩,
    ⟨extendPacket0 0xb000b000b001d200b200f101d000d0, extendPacket0 0x464046404640942620250216f240524⟩,
    ⟨extendPacket0 0x240024002400b000240024012400b2, extendPacket0 0x78287828782804647828782812286202⟩,
    ⟨extendPacket0 0x1d201d201d2004400d000b000600124, extendPacket0 0x9420942094279680524046401401228⟩,
    ⟨extendPacket0 0x80008000800080008000e000800080, extendPacket0 0x4300430043004300430057004300430⟩,
    ⟨extendPacket0 0x1000100010001000160010001080160, extendPacket0 0x6a006a006a006a006b406a0015806b40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x210021002101d20008004b01b70008, extendPacket0 0x500050005000400020007000f0002, extendPacket0 0x5500550055000942780008a224246600⟩,
      ⟨extendPacket0 0x1b801b801b8002b004301b801b00062, extendPacket0 0x6000600060007000500120014000c, extendPacket0 0x1e001e001e04803300310a424246600⟩,
      ⟨extendPacket0 0x24002400240041004b000a01b70008, extendPacket0 0x800080008000900070013000f0002, extendPacket0 0x50285028502850054803180600000000⟩,
      ⟨extendPacket0 0x1bd01bd01bd01b80008004b01b70008, extendPacket0 0xb000b000b000a00020007000f0002, extendPacket0 0x4c804c804c811440000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1be01be01be53373a4910892208603c⟩,
      ⟨0, 2, extendPacket0 0x52fa52fa52fa597352800a0a04942208⟩,
      ⟨0, 3, extendPacket0 0x52fa52fa52fa424700000000023268c0⟩,
      ⟨0, 4, extendPacket0 0xa37203a0000⟩,
      ⟨1, 2, extendPacket0 0x4a904a904a91b47280204940494446b⟩,
      ⟨1, 3, extendPacket0 0x4a904a904a9003d0000000022354e5c⟩,
      ⟨1, 4, extendPacket0 0x108900000000⟩,
      ⟨2, 3, extendPacket0 0x1f90000000004940000⟩,
      ⟨2, 4, extendPacket0 0x142004940000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1650

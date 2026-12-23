import Levine.ChartWalshData.SignedPivot4_5804Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5804

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5804 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf500f500b500810065008200120021, 0xda00da008a007400db00b500b500d4], 6, ![
    ⟨extendPacket0 0xe100e10061005200a1006100610052, extendPacket0 0x22012201520160422411520152016042⟩,
    ⟨extendPacket0 0x5a005a00d200080012000800080008, extendPacket0 0x1fc21fc210427f8066527f807f807f80⟩,
    ⟨extendPacket0 0xa800a800a8005000e0001400d20050, extendPacket0 0xec40ec40ec406247754784c10420624⟩,
    ⟨extendPacket0 0xc000c00040003000b4004000a000e1, extendPacket0 0x76107610061001700908061071442201⟩,
    ⟨extendPacket0 0xb400b4007000440070007000400044, extendPacket0 0x908090807607e680760076006107e68⟩,
    ⟨extendPacket0 0xf800f800bc00e1008800d200c400c0, extendPacket0 0x8e008e0768822010f8010420e687610⟩], [
    ⟨16, [
      ⟨extendPacket0 0x130013001b00080012000800080008, extendPacket0 0x70007000700020002000200020002, extendPacket0 0x30303034803660024424b004b006600⟩,
      ⟨extendPacket0 0xf000f00e800020015001100130002, extendPacket0 0x130013000c000500090011000d0005, extendPacket0 0x10c210c208c424422409414103032442⟩,
      ⟨extendPacket0 0x4600460011001600070019001b00b3, extendPacket0 0x16001600110011000b0013000f0009, extendPacket0 0x1806180641410a0a004b0a4148034242⟩,
      ⟨extendPacket0 0x190019000a00140012000800080008, extendPacket0 0x210021001600140002000200020002, extendPacket0 0xa410a41018648480000000000000000⟩,
      ⟨extendPacket0 0xa000a001b00080012000800080008, extendPacket0 0x260026000700020002000200020002, extendPacket0 0x1860186000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1be11be1523f4e59200741250a11444c⟩,
      ⟨0, 2, extendPacket0 0x2710271486b605b000008e2421c004a⟩,
      ⟨0, 3, extendPacket0 0x24a00000439862d6⟩,
      ⟨0, 4, extendPacket0 0x531f605b04d6425200000000⟩,
      ⟨0, 5, extendPacket0 0x2170217123600000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x189a189a08040c38000000000942242b⟩,
      ⟨1, 3, extendPacket0 0x6601ca000009422206⟩,
      ⟨1, 4, extendPacket0 0xc000c013162206051c094200000066⟩,
      ⟨1, 5, extendPacket0 0x2d702d710e100000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x8ee00000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x6600660146005a0000000000000000⟩,
      ⟨2, 5, extendPacket0 0x2170217000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x942094202d700000000000000000000⟩]⟩]⟩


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
theorem packet0_ok : packet0.valid 4 5804 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5804 ledger0.rates packet0 = true)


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
def block0 : Section.Block 4 5804 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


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
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5804

import Levine.ChartWalshData.SignedPivot5_2818Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2818 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2818


namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2818 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2818


namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1fa01fa01fa01fa01fa01a901c601a601c201e1016100d100c101a6007201e2,
  0x16b01d40044]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x91009100910091009101220122002200340122012201220122002201880188, fill 0x524152415241524152413442344266427848344234423442344266422a802a80⟩,
  ⟨fill 0x34003400340034003401340188018801220134013401b4003401c000220120, fill 0x784878487848784878482a482a802a8034422a482a482d487848554466425224⟩,
  ⟨fill 0x2200220022002200220091014000340180014000880011010801b400340022, fill 0x6642664266426642664252415244784855005244788055412d802d4878486642⟩,
  ⟨fill 0x134000000000000000000000000000000000154, fill 0x2a48000000000000000000000000000000002a28⟩], [
  ⟨0, 1, fill 0x22f222f222f222f222f213f52249287d550013f5389413f52cb421c928786302⟩,
  ⟨0, 2, fill 0x3178317831783178317822dc22492aa014432268287d2158287d415522524b00⟩,
  ⟨0, 3, fill 0x20f5000000000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x13f513f513f513f513f5315622492257507d31e2306332d2244360e32aa02228⟩,
  ⟨1, 3, fill 0x2236000000000000000000000000000000000000⟩,
  ⟨2, 3, fill 0x2c30000000000000000000000000000000008b4⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2818


namespace Levine.ChartWalshPrice.SignedPivot5_2818

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2818 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2818

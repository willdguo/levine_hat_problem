import Levine.ChartWalshData.SignedPivot5_112HistoricalSplit.Part003Shard00

namespace Levine.ChartWalshPrice.SignedPivot5_112

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

theorem planes0_ok : Section.scoreCheck 5 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 5 8 ![0x80000000000000000000000000000000000000000000000000000000000000002000000000000000000, 0x0, 0x0, 0x0, 0x80000000000000000000000000000000000000000000000000000000000000002000000000000000000, 0x0, 0x0, 0x80000000000000000000000000000000000000000000000000000000000000002000000000000000000, 0x0, 0x0, 0x0, 0x80000000000000000000000000000000000000000000000000000000000000002000000000000000000, 0x0, 0x0, 0x0]

theorem rate0_0_ok : Section.Common.valid 5 112 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 112 exterior0 rate0_0 = true)

def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0xa000000000000000a20080002a00202000, 0xc0000080000884000000, 0x220000002200000000, 0xa0000000000000c0a00010002000900000, 0xa100008, 0x10002008302008, 0x86900000, 0xe000210000008d00bc00, 0xa00080000801a01428, 0x800000000000002000218000080180314c, 0x2000000000000080000000000009009964, 0x10000000a00010002002100d60, 0x100000a002210000028500a540, 0x20000000100000c0200010002003308024, 0x8000000010000020022100000200002804]

end Representatives
end Levine.ChartWalshPrice.SignedPivot5_112

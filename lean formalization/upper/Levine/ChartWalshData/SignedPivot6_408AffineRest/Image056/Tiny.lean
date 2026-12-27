import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image056
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(1, [21078, 23221, 25237, 27165, 27254, 27547, 40630, 41585, 42853, 44079, 44709, 44739, 50914, 51287, 51807, 52895, 53193, 53662, 54554, 54558, 54572, 54575, 54664, 54745, 55862, 56815, 57811, 57949, 58649, 58842, 58970, 59509, 70826, 83375, 84937, 85651, 85725, 93164, 93881, 98671, 99129, 100081, 100430, 100931, 101507, 101533, 111417, 145007, 146905, 147092, 160343, 160407, 162420, 162484, 162842, 162873, 163472, 171055, 172857, 209343, 210855, 217914, 218105, 222009, 222202, 226474, 227417, 231339, 232410, 233909, 235437, 236450, 237295, 253614, 255703, 257531]), (3, [22448, 58586, 89278, 147020, 163006, 235440]), (9, [56954, 83085, 83135, 90523, 90559, 169189]), (24, [56820, 146394]), (5, [162494])]
theorem tiny_ok : Payments.tinyCheck 6 scheme56 (pool.extend plan 56) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image056

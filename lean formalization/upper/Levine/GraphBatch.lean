import Levine.OrderedGraphIndex
import Levine.ChartWalshData.Mixed5_798
import Levine.ChartWalshData.SignedPivot4_1446
import Levine.ChartWalshData.SignedPivot4_1528
import Levine.ChartWalshData.SignedPivot4_1553
import Levine.ChartWalshData.SignedPivot4_1712
import Levine.ChartWalshData.SignedPivot4_1969
import Levine.ChartWalshData.SignedPivot4_362
import Levine.ChartWalshData.StarBatch4_1549
import Levine.ChartWalshData.StarBatch4_1758
import Levine.ChartWalshData.StarBatch4_1771
import Levine.ChartWalshData.StarBatch4_1879
import Levine.ChartWalshData.StarBatch4_1963
import Levine.ChartWalshData.StarBatch4_1996
import Levine.ChartWalshData.StarBatch4_2049
import Levine.ChartWalshData.StarBatch4_2058
import Levine.ChartWalshData.StarBatch4_2077
import Levine.ChartWalshData.StarBatch4_2148
import Levine.ChartWalshData.StarBatch4_2292
import Levine.ChartWalshData.StarBatch4_2305
import Levine.ChartWalshData.StarBatch4_2367
import Levine.ChartWalshData.StarBatch4_2413
import Levine.ChartWalshData.StarBatch4_2448
import Levine.ChartWalshData.StarBatch4_2452
import Levine.ChartWalshData.StarBatch4_2536
import Levine.ChartWalshData.StarBatch4_2596
import Levine.ChartWalshData.StarBatch4_2658
import Levine.ChartWalshData.StarBatch4_2764
import Levine.ChartWalshData.StarBatch4_2785
import Levine.ChartWalshData.StarBatch4_2808
import Levine.ChartWalshData.StarBatch4_3357
import Levine.ChartWalshData.StarBatch4_3799
import Levine.ChartWalshData.StarBatch4_3875
import Levine.ChartWalshData.StarBatch4_3954
import Levine.ChartWalshData.StarBatch4_4074
import Levine.ChartWalshData.StarBatch4_414
import Levine.ChartWalshData.StarBatch4_436
import Levine.ChartWalshData.StarBatch4_4415
import Levine.ChartWalshData.StarBatch4_4431
import Levine.ChartWalshData.StarBatch4_4531
import Levine.ChartWalshData.StarBatch4_4644
import Levine.ChartWalshData.StarBatch4_4649
import Levine.ChartWalshData.StarBatch4_4661
import Levine.ChartWalshData.StarBatch4_48
import Levine.ChartWalshData.StarBatch4_4802
import Levine.ChartWalshData.StarBatch4_4838
import Levine.ChartWalshData.StarBatch4_4971
import Levine.ChartWalshData.StarBatch4_5020
import Levine.ChartWalshData.StarBatch4_5023
import Levine.ChartWalshData.StarBatch4_5030
import Levine.ChartWalshData.StarBatch4_5031
import Levine.ChartWalshData.StarBatch4_5132
import Levine.ChartWalshData.StarBatch4_5249
import Levine.ChartWalshData.StarBatch4_5380
import Levine.ChartWalshData.StarBatch4_5741
import Levine.ChartWalshData.StarBatch4_59
import Levine.ChartWalshData.StarBatch5_1660
import Levine.ChartWalshData.StarBatch5_2999
import Levine.ChartWalshData.StarBatch5_3390
import Levine.ChartWalshData.StarBatch5_3560
import Levine.ChartWalshData.StarBatch5_3680
import Levine.ChartWalshData.StarBatch5_3683
import Levine.ChartWalshData.StarBatch5_3759
import Levine.ChartWalshData.StarBatch5_3850
import Levine.ChartWalshData.StarBatch5_3851
import Levine.ChartWalshData.StarBatch5_4150
import Levine.ChartWalshData.StarBatch5_4234
import Levine.ChartWalshData.StarBatch5_4246
import Levine.ChartWalshData.StarBatch5_4251
import Levine.ChartWalshData.StarBatch6_28
import Levine.ChartWalshData.StarBatch6_322
import Levine.ChartWalshData.StarBatch6_53

/-! New physical graph cases after the December 26 index. Each entry
must prove the exact graph statement at its indicated archive ID. -/
namespace Levine.GraphBatch
open MiddleRankIndex ChartWalshPrice
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def rank4 : Verified 4 := Verified.ordered [
  ⟨6, SignedPivot4_6.checked⟩,
  ⟨20, SignedPivot4_20.checked⟩,
  ⟨24, SignedPivot4_24.checked⟩,
  ⟨28, SignedPivot4_28.checked⟩,
  ⟨30, SignedPivot4_30.checked⟩,
  ⟨47, SignedPivot4_47.checked⟩,
  ⟨48, SignedPivot4_48.checked⟩,
  ⟨59, SignedPivot4_59.checked⟩,
  ⟨64, SignedPivot4_64.checked⟩,
  ⟨156, SignedPivot4_156.checked⟩,
  ⟨236, SignedPivot4_236.checked⟩,
  ⟨319, SignedPivot4_319.checked⟩,
  ⟨362, SignedPivot4_362.checked⟩,
  ⟨403, SignedPivot4_403.checked⟩,
  ⟨406, SignedPivot4_406.checked⟩,
  ⟨414, SignedPivot4_414.checked⟩,
  ⟨436, SignedPivot4_436.checked⟩,
  ⟨438, SignedPivot4_438.checked⟩,
  ⟨784, SignedPivot4_784.checked⟩,
  ⟨846, SignedPivot4_846.checked⟩,
  ⟨1342, SignedPivot4_1342.checked⟩,
  ⟨1359, SignedPivot4_1359.checked⟩,
  ⟨1389, SignedPivot4_1389.checked⟩,
  ⟨1446, SignedPivot4_1446.checked⟩,
  ⟨1493, SignedPivot4_1493.checked⟩,
  ⟨1498, SignedPivot4_1498.checked⟩,
  ⟨1504, SignedPivot4_1504.checked⟩,
  ⟨1513, SignedPivot4_1513.checked⟩,
  ⟨1528, SignedPivot4_1528.checked⟩,
  ⟨1529, SignedPivot4_1529.checked⟩,
  ⟨1536, SignedPivot4_1536.checked⟩,
  ⟨1540, SignedPivot4_1540.checked⟩,
  ⟨1549, SignedPivot4_1549.checked⟩,
  ⟨1553, SignedPivot4_1553.checked⟩,
  ⟨1568, SignedPivot4_1568.checked⟩,
  ⟨1582, SignedPivot4_1582.checked⟩,
  ⟨1587, SignedPivot4_1587.checked⟩,
  ⟨1649, SignedPivot4_1649.checked⟩,
  ⟨1650, SignedPivot4_1650.checked⟩,
  ⟨1670, SignedPivot4_1670.checked⟩,
  ⟨1691, SignedPivot4_1691.checked⟩,
  ⟨1712, SignedPivot4_1712.checked⟩,
  ⟨1752, SignedPivot4_1752.checked⟩,
  ⟨1753, SignedPivot4_1753.checked⟩,
  ⟨1754, SignedPivot4_1754.checked⟩,
  ⟨1756, SignedPivot4_1756.checked⟩,
  ⟨1757, SignedPivot4_1757.checked⟩,
  ⟨1758, SignedPivot4_1758.checked⟩,
  ⟨1771, SignedPivot4_1771.checked⟩,
  ⟨1852, SignedPivot4_1852.checked⟩,
  ⟨1879, SignedPivot4_1879.checked⟩,
  ⟨1880, SignedPivot4_1880.checked⟩,
  ⟨1912, SignedPivot4_1912.checked⟩,
  ⟨1914, SignedPivot4_1914.checked⟩,
  ⟨1918, SignedPivot4_1918.checked⟩,
  ⟨1962, SignedPivot4_1962.checked⟩,
  ⟨1963, SignedPivot4_1963.checked⟩,
  ⟨1969, SignedPivot4_1969.checked⟩,
  ⟨1971, SignedPivot4_1971.checked⟩,
  ⟨1996, SignedPivot4_1996.checked⟩,
  ⟨2002, SignedPivot4_2002.checked⟩,
  ⟨2014, SignedPivot4_2014.checked⟩,
  ⟨2030, SignedPivot4_2030.checked⟩,
  ⟨2044, SignedPivot4_2044.checked⟩,
  ⟨2045, SignedPivot4_2045.checked⟩,
  ⟨2049, SignedPivot4_2049.checked⟩,
  ⟨2053, SignedPivot4_2053.checked⟩,
  ⟨2058, SignedPivot4_2058.checked⟩,
  ⟨2059, SignedPivot4_2059.checked⟩,
  ⟨2077, SignedPivot4_2077.checked⟩,
  ⟨2083, SignedPivot4_2083.checked⟩,
  ⟨2098, SignedPivot4_2098.checked⟩,
  ⟨2109, SignedPivot4_2109.checked⟩,
  ⟨2117, SignedPivot4_2117.checked⟩,
  ⟨2148, SignedPivot4_2148.checked⟩,
  ⟨2155, SignedPivot4_2155.checked⟩,
  ⟨2159, SignedPivot4_2159.checked⟩,
  ⟨2187, SignedPivot4_2187.checked⟩,
  ⟨2190, SignedPivot4_2190.checked⟩,
  ⟨2228, SignedPivot4_2228.checked⟩,
  ⟨2292, SignedPivot4_2292.checked⟩,
  ⟨2305, SignedPivot4_2305.checked⟩,
  ⟨2360, SignedPivot4_2360.checked⟩,
  ⟨2362, SignedPivot4_2362.checked⟩,
  ⟨2367, SignedPivot4_2367.checked⟩,
  ⟨2395, SignedPivot4_2395.checked⟩,
  ⟨2401, SignedPivot4_2401.checked⟩,
  ⟨2413, SignedPivot4_2413.checked⟩,
  ⟨2421, SignedPivot4_2421.checked⟩,
  ⟨2422, SignedPivot4_2422.checked⟩,
  ⟨2425, SignedPivot4_2425.checked⟩,
  ⟨2444, SignedPivot4_2444.checked⟩,
  ⟨2448, SignedPivot4_2448.checked⟩,
  ⟨2452, SignedPivot4_2452.checked⟩,
  ⟨2527, SignedPivot4_2527.checked⟩,
  ⟨2536, SignedPivot4_2536.checked⟩,
  ⟨2589, SignedPivot4_2589.checked⟩,
  ⟨2596, SignedPivot4_2596.checked⟩,
  ⟨2614, SignedPivot4_2614.checked⟩,
  ⟨2658, SignedPivot4_2658.checked⟩,
  ⟨2659, SignedPivot4_2659.checked⟩,
  ⟨2660, SignedPivot4_2660.checked⟩,
  ⟨2703, SignedPivot4_2703.checked⟩,
  ⟨2741, SignedPivot4_2741.checked⟩,
  ⟨2743, SignedPivot4_2743.checked⟩,
  ⟨2764, SignedPivot4_2764.checked⟩,
  ⟨2785, SignedPivot4_2785.checked⟩,
  ⟨2802, SignedPivot4_2802.checked⟩,
  ⟨2804, SignedPivot4_2804.checked⟩,
  ⟨2805, SignedPivot4_2805.checked⟩,
  ⟨2808, SignedPivot4_2808.checked⟩,
  ⟨2997, SignedPivot4_2997.checked⟩,
  ⟨3031, SignedPivot4_3031.checked⟩,
  ⟨3032, SignedPivot4_3032.checked⟩,
  ⟨3050, SignedPivot4_3050.checked⟩,
  ⟨3095, SignedPivot4_3095.checked⟩,
  ⟨3222, SignedPivot4_3222.checked⟩,
  ⟨3357, SignedPivot4_3357.checked⟩,
  ⟨3374, SignedPivot4_3374.checked⟩,
  ⟨3406, SignedPivot4_3406.checked⟩,
  ⟨3544, SignedPivot4_3544.checked⟩,
  ⟨3799, SignedPivot4_3799.checked⟩,
  ⟨3869, SignedPivot4_3869.checked⟩,
  ⟨3875, SignedPivot4_3875.checked⟩,
  ⟨3954, SignedPivot4_3954.checked⟩,
  ⟨4074, SignedPivot4_4074.checked⟩,
  ⟨4090, SignedPivot4_4090.checked⟩,
  ⟨4154, SignedPivot4_4154.checked⟩,
  ⟨4168, SignedPivot4_4168.checked⟩,
  ⟨4178, SignedPivot4_4178.checked⟩,
  ⟨4211, SignedPivot4_4211.checked⟩,
  ⟨4334, SignedPivot4_4334.checked⟩,
  ⟨4346, SignedPivot4_4346.checked⟩,
  ⟨4374, SignedPivot4_4374.checked⟩,
  ⟨4415, SignedPivot4_4415.checked⟩,
  ⟨4431, SignedPivot4_4431.checked⟩,
  ⟨4500, SignedPivot4_4500.checked⟩,
  ⟨4531, SignedPivot4_4531.checked⟩,
  ⟨4581, SignedPivot4_4581.checked⟩,
  ⟨4644, SignedPivot4_4644.checked⟩,
  ⟨4649, SignedPivot4_4649.checked⟩,
  ⟨4661, SignedPivot4_4661.checked⟩,
  ⟨4665, SignedPivot4_4665.checked⟩,
  ⟨4671, SignedPivot4_4671.checked⟩,
  ⟨4693, SignedPivot4_4693.checked⟩,
  ⟨4802, SignedPivot4_4802.checked⟩,
  ⟨4838, SignedPivot4_4838.checked⟩,
  ⟨4970, SignedPivot4_4970.checked⟩,
  ⟨4971, SignedPivot4_4971.checked⟩,
  ⟨4978, SignedPivot4_4978.checked⟩,
  ⟨5016, SignedPivot4_5016.checked⟩,
  ⟨5020, SignedPivot4_5020.checked⟩,
  ⟨5023, SignedPivot4_5023.checked⟩,
  ⟨5030, SignedPivot4_5030.checked⟩,
  ⟨5031, SignedPivot4_5031.checked⟩,
  ⟨5067, SignedPivot4_5067.checked⟩,
  ⟨5132, SignedPivot4_5132.checked⟩,
  ⟨5153, SignedPivot4_5153.checked⟩,
  ⟨5244, SignedPivot4_5244.checked⟩,
  ⟨5247, SignedPivot4_5247.checked⟩,
  ⟨5249, SignedPivot4_5249.checked⟩,
  ⟨5283, SignedPivot4_5283.checked⟩,
  ⟨5296, SignedPivot4_5296.checked⟩,
  ⟨5380, SignedPivot4_5380.checked⟩,
  ⟨5741, SignedPivot4_5741.checked⟩,
  ⟨5745, SignedPivot4_5745.checked⟩,
  ⟨5747, SignedPivot4_5747.checked⟩,
  ⟨5845, SignedPivot4_5845.checked⟩]

def rank5 : Verified 5 := Verified.ordered [
  ⟨798, Mixed5_798.checked⟩,
  ⟨1660, SignedPivot5_1660.checked⟩,
  ⟨1873, SignedPivot5_1873.checked⟩,
  ⟨1968, SignedPivot5_1968.checked⟩,
  ⟨2264, SignedPivot5_2264.checked⟩,
  ⟨2267, SignedPivot5_2267.checked⟩,
  ⟨2873, SignedPivot5_2873.checked⟩,
  ⟨2881, SignedPivot5_2881.checked⟩,
  ⟨2999, SignedPivot5_2999.checked⟩,
  ⟨3225, SignedPivot5_3225.checked⟩,
  ⟨3361, SignedPivot5_3361.checked⟩,
  ⟨3375, SignedPivot5_3375.checked⟩,
  ⟨3390, SignedPivot5_3390.checked⟩,
  ⟨3559, SignedPivot5_3559.checked⟩,
  ⟨3560, SignedPivot5_3560.checked⟩,
  ⟨3655, SignedPivot5_3655.checked⟩,
  ⟨3680, SignedPivot5_3680.checked⟩,
  ⟨3683, SignedPivot5_3683.checked⟩,
  ⟨3691, SignedPivot5_3691.checked⟩,
  ⟨3723, SignedPivot5_3723.checked⟩,
  ⟨3743, SignedPivot5_3743.checked⟩,
  ⟨3759, SignedPivot5_3759.checked⟩,
  ⟨3771, SignedPivot5_3771.checked⟩,
  ⟨3800, SignedPivot5_3800.checked⟩,
  ⟨3830, SignedPivot5_3830.checked⟩,
  ⟨3836, SignedPivot5_3836.checked⟩,
  ⟨3850, SignedPivot5_3850.checked⟩,
  ⟨3851, SignedPivot5_3851.checked⟩,
  ⟨3919, SignedPivot5_3919.checked⟩,
  ⟨4052, SignedPivot5_4052.checked⟩,
  ⟨4058, SignedPivot5_4058.checked⟩,
  ⟨4112, SignedPivot5_4112.checked⟩,
  ⟨4116, SignedPivot5_4116.checked⟩,
  ⟨4150, SignedPivot5_4150.checked⟩,
  ⟨4234, SignedPivot5_4234.checked⟩,
  ⟨4241, SignedPivot5_4241.checked⟩,
  ⟨4246, SignedPivot5_4246.checked⟩,
  ⟨4251, SignedPivot5_4251.checked⟩,
  ⟨4252, SignedPivot5_4252.checked⟩,
  ⟨4339, SignedPivot5_4339.checked⟩]

def rank6 : Verified 6 := Verified.ordered [
  ⟨28, SignedPivot6_28.checked⟩,
  ⟨53, SignedPivot6_53.checked⟩,
  ⟨322, SignedPivot6_322.checked⟩]

def index : (r : ℕ) → Verified r
  | 4 => rank4
  | 5 => rank5
  | 6 => rank6
  | r => Verified.empty r

def mask : ℕ → ℕ
  | 4 => 0x2000000000000000000000000a2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000001000800000002900000000000000000000002000010000000000000000800000000c09100000000040c0000000000000000000000000000000040000000040000000000000000000000000020000082200210000000000000002000000000000800000010000000000000000080008000000000400000040040000000000000000000000000000008000000040100040000000000000004000400000000000000000000000000000400000000000000000008200000000000000000800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000004000000040002000000000000000000000000000000000400000000000000000000000000000008000000000040001800000002000000000000000000000000000000000000000000000013400020000100000a00000000080000000001c00000000004000102000000000000100800000000000000000111000026020020800000085000000000000020010000000000000001000000000480000008810000000202004000820000c223000400040041000000a0c0000000000450000000180000010000000000000000000080077000000000100000800004000060000000000000008400100022011030002010420000000000040000000000000200000008000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000040480000000004000000000080000000000000000000100000000000000000001000000000000000000000010801800051100040
  | 5 => 0x80000000000000000000018420400000000000000000000400000001100000000000004100000000000000000000000000000000080000000000000000c00104000000100000008008000800008000000080900000080000000000000000000000180000000000000000000000000000000000000000040008002000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000800000000000000000000000000002020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000002000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
  | 6 => 0x400000000000000000000000000000000000000000000000000000000000000000020000010000000
  | _ => 0

theorem bits_eq (r : ℕ) : (index r).bits = mask r := by
  match r with
  | 4 => decide +kernel
  | 5 => decide +kernel
  | 6 => decide +kernel
  | 0 | 1 | 2 | 3 | _ + 7 => rfl

end Levine.GraphBatch

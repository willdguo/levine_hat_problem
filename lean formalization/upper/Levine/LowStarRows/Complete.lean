import Levine.LowStarRows.Chart000
import Levine.LowStarRows.Chart001
import Levine.LowStarRows.Chart129
import Levine.LowStarRows.ChartBatch00
import Levine.LowStarRows.ChartBatch01
import Levine.LowStarRows.ChartBatch02
import Levine.LowStarRows.ChartBatch03
import Levine.LowStarRows.ChartBatch04
import Levine.LowStarRows.ChartBatch05
import Levine.LowStarRows.ChartBatch06
import Levine.LowStarRows.ChartBatch07
import Levine.LowStarRows.ChartBatch08
import Levine.LowStarRows.ChartBatch09

namespace Levine.LowStarRows

open SpaceCensus LowStarTable

set_option maxHeartbeats 3000000

theorem all_charts (i : Fin (Archive.count 2)) : ChartCovered (Archive.basis 2 i.val) := by
  have size : i.val<130 := i.isLt
  match i.val,size with
  | 0, _ => exact @Chart000.covered
  | 1, _ => exact @Chart001.covered
  | 2, _ => exact @Chart002.covered
  | 3, _ => exact @Chart003.covered
  | 4, _ => exact @Chart004.covered
  | 5, _ => exact @Chart005.covered
  | 6, _ => exact @Chart006.covered
  | 7, _ => exact @Chart007.covered
  | 8, _ => exact @Chart008.covered
  | 9, _ => exact @Chart009.covered
  | 10, _ => exact @Chart010.covered
  | 11, _ => exact @Chart011.covered
  | 12, _ => exact @Chart012.covered
  | 13, _ => exact @Chart013.covered
  | 14, _ => exact @Chart014.covered
  | 15, _ => exact @Chart015.covered
  | 16, _ => exact @Chart016.covered
  | 17, _ => exact @Chart017.covered
  | 18, _ => exact @Chart018.covered
  | 19, _ => exact @Chart019.covered
  | 20, _ => exact @Chart020.covered
  | 21, _ => exact @Chart021.covered
  | 22, _ => exact @Chart022.covered
  | 23, _ => exact @Chart023.covered
  | 24, _ => exact @Chart024.covered
  | 25, _ => exact @Chart025.covered
  | 26, _ => exact @Chart026.covered
  | 27, _ => exact @Chart027.covered
  | 28, _ => exact @Chart028.covered
  | 29, _ => exact @Chart029.covered
  | 30, _ => exact @Chart030.covered
  | 31, _ => exact @Chart031.covered
  | 32, _ => exact @Chart032.covered
  | 33, _ => exact @Chart033.covered
  | 34, _ => exact @Chart034.covered
  | 35, _ => exact @Chart035.covered
  | 36, _ => exact @Chart036.covered
  | 37, _ => exact @Chart037.covered
  | 38, _ => exact @Chart038.covered
  | 39, _ => exact @Chart039.covered
  | 40, _ => exact @Chart040.covered
  | 41, _ => exact @Chart041.covered
  | 42, _ => exact @Chart042.covered
  | 43, _ => exact @Chart043.covered
  | 44, _ => exact @Chart044.covered
  | 45, _ => exact @Chart045.covered
  | 46, _ => exact @Chart046.covered
  | 47, _ => exact @Chart047.covered
  | 48, _ => exact @Chart048.covered
  | 49, _ => exact @Chart049.covered
  | 50, _ => exact @Chart050.covered
  | 51, _ => exact @Chart051.covered
  | 52, _ => exact @Chart052.covered
  | 53, _ => exact @Chart053.covered
  | 54, _ => exact @Chart054.covered
  | 55, _ => exact @Chart055.covered
  | 56, _ => exact @Chart056.covered
  | 57, _ => exact @Chart057.covered
  | 58, _ => exact @Chart058.covered
  | 59, _ => exact @Chart059.covered
  | 60, _ => exact @Chart060.covered
  | 61, _ => exact @Chart061.covered
  | 62, _ => exact @Chart062.covered
  | 63, _ => exact @Chart063.covered
  | 64, _ => exact @Chart064.covered
  | 65, _ => exact @Chart065.covered
  | 66, _ => exact @Chart066.covered
  | 67, _ => exact @Chart067.covered
  | 68, _ => exact @Chart068.covered
  | 69, _ => exact @Chart069.covered
  | 70, _ => exact @Chart070.covered
  | 71, _ => exact @Chart071.covered
  | 72, _ => exact @Chart072.covered
  | 73, _ => exact @Chart073.covered
  | 74, _ => exact @Chart074.covered
  | 75, _ => exact @Chart075.covered
  | 76, _ => exact @Chart076.covered
  | 77, _ => exact @Chart077.covered
  | 78, _ => exact @Chart078.covered
  | 79, _ => exact @Chart079.covered
  | 80, _ => exact @Chart080.covered
  | 81, _ => exact @Chart081.covered
  | 82, _ => exact @Chart082.covered
  | 83, _ => exact @Chart083.covered
  | 84, _ => exact @Chart084.covered
  | 85, _ => exact @Chart085.covered
  | 86, _ => exact @Chart086.covered
  | 87, _ => exact @Chart087.covered
  | 88, _ => exact @Chart088.covered
  | 89, _ => exact @Chart089.covered
  | 90, _ => exact @Chart090.covered
  | 91, _ => exact @Chart091.covered
  | 92, _ => exact @Chart092.covered
  | 93, _ => exact @Chart093.covered
  | 94, _ => exact @Chart094.covered
  | 95, _ => exact @Chart095.covered
  | 96, _ => exact @Chart096.covered
  | 97, _ => exact @Chart097.covered
  | 98, _ => exact @Chart098.covered
  | 99, _ => exact @Chart099.covered
  | 100, _ => exact @Chart100.covered
  | 101, _ => exact @Chart101.covered
  | 102, _ => exact @Chart102.covered
  | 103, _ => exact @Chart103.covered
  | 104, _ => exact @Chart104.covered
  | 105, _ => exact @Chart105.covered
  | 106, _ => exact @Chart106.covered
  | 107, _ => exact @Chart107.covered
  | 108, _ => exact @Chart108.covered
  | 109, _ => exact @Chart109.covered
  | 110, _ => exact @Chart110.covered
  | 111, _ => exact @Chart111.covered
  | 112, _ => exact @Chart112.covered
  | 113, _ => exact @Chart113.covered
  | 114, _ => exact @Chart114.covered
  | 115, _ => exact @Chart115.covered
  | 116, _ => exact @Chart116.covered
  | 117, _ => exact @Chart117.covered
  | 118, _ => exact @Chart118.covered
  | 119, _ => exact @Chart119.covered
  | 120, _ => exact @Chart120.covered
  | 121, _ => exact @Chart121.covered
  | 122, _ => exact @Chart122.covered
  | 123, _ => exact @Chart123.covered
  | 124, _ => exact @Chart124.covered
  | 125, _ => exact @Chart125.covered
  | 126, _ => exact @Chart126.covered
  | 127, _ => exact @Chart127.covered
  | 128, _ => exact @Chart128.covered
  | 129, _ => exact @Chart129.covered
  | n+130, h => omega

end Levine.LowStarRows

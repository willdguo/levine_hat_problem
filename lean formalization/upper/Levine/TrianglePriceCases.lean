import Levine.TrianglePrices.Group00
import Levine.TrianglePrices.Group01
import Levine.TrianglePrices.Group02
import Levine.TrianglePrices.Group03
import Levine.TrianglePrices.Group04
import Levine.TrianglePrices.Group05
import Levine.TrianglePrices.Group06
import Levine.TrianglePrices.Group07
import Levine.TrianglePrices.Group08
import Levine.TrianglePrices.Group09
import Levine.TrianglePrices.Group10
import Levine.TrianglePrices.Group11
import Levine.TrianglePrices.Group12
import Levine.TrianglePrices.Group13
import Levine.TrianglePrices.Group14
import Levine.TrianglePrices.Group15
import Levine.TrianglePrices.Group16
import Levine.TrianglePrices.Group17
import Levine.TrianglePrices.Group18
import Levine.TrianglePrices.Group19
import Levine.TrianglePrices.Group20
import Levine.TrianglePrices.Group21
import Levine.TrianglePrices.Group22
import Levine.TrianglePrices.Group23
import Levine.TrianglePrices.Group24
import Levine.TrianglePrices.Group25

namespace Levine.Triangle.Price

set_option maxRecDepth 32768

/-- Each record supplies the primary error price and all the secondary
prices required for its class. -/
def records : List Record := [
  Data.Row000.record, Data.Row001.record, Data.Row002.record, Data.Row003.record, Data.Row004.record,
  Data.Row005.record, Data.Row006.record, Data.Row007.record, Data.Row008.record, Data.Row009.record,
  Data.Row010.record, Data.Row011.record, Data.Row012.record, Data.Row013.record, Data.Row014.record,
  Data.Row015.record, Data.Row016.record, Data.Row017.record, Data.Row018.record, Data.Row019.record,
  Data.Row020.record, Data.Row021.record, Data.Row022.record, Data.Row023.record, Data.Row024.record,
  Data.Row025.record, Data.Row026.record, Data.Row027.record, Data.Row028.record, Data.Row029.record,
  Data.Row030.record, Data.Row031.record, Data.Row032.record, Data.Row033.record, Data.Row034.record,
  Data.Row035.record, Data.Row036.record, Data.Row037.record, Data.Row038.record, Data.Row039.record,
  Data.Row040.record, Data.Row041.record, Data.Row042.record, Data.Row043.record, Data.Row044.record,
  Data.Row045.record, Data.Row046.record, Data.Row047.record, Data.Row048.record, Data.Row049.record,
  Data.Row050.record, Data.Row051.record, Data.Row052.record, Data.Row053.record, Data.Row054.record,
  Data.Row055.record, Data.Row056.record, Data.Row057.record, Data.Row058.record, Data.Row059.record,
  Data.Row060.record, Data.Row061.record, Data.Row062.record, Data.Row063.record, Data.Row064.record,
  Data.Row065.record, Data.Row066.record, Data.Row067.record, Data.Row068.record, Data.Row069.record,
  Data.Row070.record, Data.Row071.record, Data.Row072.record, Data.Row073.record, Data.Row074.record,
  Data.Row075.record, Data.Row076.record, Data.Row077.record, Data.Row078.record, Data.Row079.record,
  Data.Row080.record, Data.Row081.record, Data.Row082.record, Data.Row083.record, Data.Row084.record,
  Data.Row085.record, Data.Row086.record, Data.Row087.record, Data.Row088.record, Data.Row089.record,
  Data.Row090.record, Data.Row091.record, Data.Row092.record, Data.Row093.record, Data.Row094.record,
  Data.Row095.record, Data.Row096.record, Data.Row097.record, Data.Row098.record, Data.Row099.record,
  Data.Row100.record, Data.Row101.record]

theorem same_records : records.map Record.row = Roster.records := by rfl

theorem record_count : records.length = 102 := rfl

theorem secondary_count : (records.map (fun c => c.secondary.length)).sum = 708 := by rfl

theorem class_sizes :
    (records.filter (fun r => decide (r.kind = .first))).length = 11 ∧
    (records.filter (fun r => decide (r.kind = .second))).length = 48 ∧
    (records.filter (fun r => decide (r.kind = .third))).length = 43 := by decide

theorem for_roster {r : Roster.Record} (hr : r ∈ Roster.records) :
    ∃ c ∈ records, c.row = r := by
  rw [← same_records] at hr
  exact List.mem_map.mp hr

end Levine.Triangle.Price

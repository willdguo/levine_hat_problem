import Levine.SevenProductEquivariant
import Levine.SevenProductSymmetryData
import Levine.SevenProductPriceCheck
import Levine.SevenProductPrices.Check00
import Levine.SevenProductPrices.Check02
import Levine.SevenProductPrices.Check04
import Levine.SevenProductPrices.Check06
import Levine.SevenProductPrices.Check08
import Levine.SevenProductPrices.Check10
import Levine.SevenProductPrices.Check12
import Levine.SevenProductPrices.Check16
import Levine.SevenProductPrices.Check20
import Levine.SevenProductPrices.Check24
import Levine.SevenProductPrices.Check28

/-! Eleven checked price ledgers cover the thirty signed chart placements. -/

namespace Levine.SevenProduct.Representatives

private theorem checked {k : Fin 30} {L : Ledger} (prices : L.rows.all (Ticket.fastValid k)=true)
    (order : L.order.Perm (List.finRange 8)) (link : L.singleLink=true)
    (singles : L.search.singles=true) (coverage : L.search.check L.order 7 [] 0=true) : L.Verified k :=
  ⟨fun t ht => t.fastValid_sound k (Array.all_eq_true'.mp prices t ht),order,link,singles,coverage⟩

open Prices.Case00 in
private theorem case00 : table.Verified 0 := checked validated order link singles coverage

open Prices.Case02 in
private theorem case02 : table.Verified 2 := checked validated order link singles coverage

open Prices.Case04 in
private theorem case04 : table.Verified 4 := checked validated order link singles coverage

open Prices.Case06 in
private theorem case06 : table.Verified 6 := checked validated order link singles coverage

open Prices.Case08 in
private theorem case08 : table.Verified 8 := checked validated order link singles coverage

open Prices.Case10 in
private theorem case10 : table.Verified 10 := checked validated order link singles coverage

open Prices.Case12 in
private theorem case12 : table.Verified 12 := checked validated order link singles coverage

open Prices.Case16 in
private theorem case16 : table.Verified 16 := checked validated order link singles coverage

open Prices.Case20 in
private theorem case20 : table.Verified 20 := checked validated order link singles coverage

open Prices.Case24 in
private theorem case24 : table.Verified 24 := checked validated order link singles coverage

open Prices.Case28 in
private theorem case28 : table.Verified 28 := checked validated order link singles coverage


noncomputable def transport (k : Fin 30) : CostTransport (SymmetryData.prototype k) k where
  hats := Equiv.ofBijective (SymmetryData.hat k) (SymmetryData.bijective_hat k)
  slots := Equiv.ofBijective (SymmetryData.slot k) (SymmetryData.bijective_slot k)
  frequency := SymmetryData.frequency k
  phases := SymmetryData.preserves_sign k
  coefficients := SymmetryData.preserves_coefficient k

def table : Fin 30 → Ledger := ![
  Prices.Case00.table, Prices.Case00.table, Prices.Case02.table, Prices.Case02.table, Prices.Case04.table, Prices.Case04.table, Prices.Case06.table, Prices.Case06.table, Prices.Case08.table, Prices.Case08.table, Prices.Case10.table, Prices.Case10.table, Prices.Case12.table, Prices.Case12.table, Prices.Case00.table, Prices.Case00.table, Prices.Case16.table, Prices.Case16.table, Prices.Case04.table, Prices.Case04.table, Prices.Case20.table, Prices.Case20.table, Prices.Case08.table, Prices.Case08.table, Prices.Case24.table, Prices.Case24.table, Prices.Case12.table, Prices.Case12.table, Prices.Case28.table, Prices.Case28.table]

theorem verified (k : Fin 30) : (table k).Verified (SymmetryData.prototype k) := by
  fin_cases k
  · exact case00
  · exact case00
  · exact case02
  · exact case02
  · exact case04
  · exact case04
  · exact case06
  · exact case06
  · exact case08
  · exact case08
  · exact case10
  · exact case10
  · exact case12
  · exact case12
  · exact case00
  · exact case00
  · exact case16
  · exact case16
  · exact case04
  · exact case04
  · exact case20
  · exact case20
  · exact case08
  · exact case08
  · exact case24
  · exact case24
  · exact case12
  · exact case12
  · exact case28
  · exact case28

end Levine.SevenProduct.Representatives

import Levine.BookPairPriceRouting.Part05
import Levine.BookPairPriceRouting.Part11
import Levine.BookPairPriceRouting.Part17
import Levine.BookPairPriceRouting.Part23
import Levine.BookPairPriceRouting.Part29
import Levine.BookPairPriceRouting.Part35
import Levine.BookPairPriceRouting.Part41
import Levine.BookPairPriceRouting.Part47
import Levine.BookPairPriceRouting.Part48
import Levine.BookPairLossRouting
import Levine.BookPairPriceDispatch
import Levine.BookPairCoverage

namespace Levine.BookPair
set_option maxRecDepth 65536

private theorem positivePriced (i : Fin 779) : (catalogue (Disposition.positive i)).Priced := by
  apply PriceDispatch.all_of_blocks (P:=fun j => (catalogue (Disposition.positive j)).Priced) _ i
  intro k
  fin_cases k
  · exact pricePart00
  · exact pricePart01
  · exact pricePart02
  · exact pricePart03
  · exact pricePart04
  · exact pricePart05
  · exact pricePart06
  · exact pricePart07
  · exact pricePart08
  · exact pricePart09
  · exact pricePart10
  · exact pricePart11
  · exact pricePart12
  · exact pricePart13
  · exact pricePart14
  · exact pricePart15
  · exact pricePart16
  · exact pricePart17
  · exact pricePart18
  · exact pricePart19
  · exact pricePart20
  · exact pricePart21
  · exact pricePart22
  · exact pricePart23
  · exact pricePart24
  · exact pricePart25
  · exact pricePart26
  · exact pricePart27
  · exact pricePart28
  · exact pricePart29
  · exact pricePart30
  · exact pricePart31
  · exact pricePart32
  · exact pricePart33
  · exact pricePart34
  · exact pricePart35
  · exact pricePart36
  · exact pricePart37
  · exact pricePart38
  · exact pricePart39
  · exact pricePart40
  · exact pricePart41
  · exact pricePart42
  · exact pricePart43
  · exact pricePart44
  · exact pricePart45
  · exact pricePart46
  · exact pricePart47
  · exact pricePart48

/-- Every one of the 8,371 normalized placements either fails the common
baseline or supplies a joint price for all physical directed edges. -/
theorem checked_prices : PriceChecks := by
  intro j
  rcases Disposition.low_or_positive j with low | ⟨i,rfl⟩
  · exact Or.inl low
  · exact Or.inr (positivePriced i)

end Levine.BookPair

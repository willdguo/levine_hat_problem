import Levine.LowSignedPrices.Part00
import Levine.LowSignedPrices.Part01

namespace Levine.LowSigned

def price (i : Nat) : PriceProfile :=
  let tables := #[Prices.table00,Prices.table01]
  (tables[i/32]?.getD #[])[i%32]?.getD (Prices.table00[0]'(by decide +kernel))

end Levine.LowSigned

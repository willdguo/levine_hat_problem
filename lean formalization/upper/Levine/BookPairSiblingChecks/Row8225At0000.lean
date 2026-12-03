import Levine.BookPairSiblingChecks.Row8225At0000Part00
import Levine.BookPairSiblingChecks.Row8225At0000Part01
import Levine.BookPairSiblingChecks.Row8225At0000Part02
import Levine.BookPairSiblingChecks.Row8225At0000Part03
import Levine.BookPairSiblingChecks.Row8225At0000Part04
import Levine.BookPairSiblingChecks.Row8225At0000Part05
import Levine.BookPairSiblingChecks.Row8225At0000Part06

namespace Levine.BookPair.SiblingChecks
open PriceSearch
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
set_option exponentiation.threshold 16384

theorem windowsRow8225At0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 8225) PriceData.ledger8225 96 (0+k.val) :=
  @Sibling.windows (catalogue 8225) PriceData.ledger8225 96 0 96 ((Sibling.unite (Sibling.unite paidRow8225At0000Part00 (Sibling.unite paidRow8225At0000Part01 paidRow8225At0000Part02)) (Sibling.unite (Sibling.unite paidRow8225At0000Part03 paidRow8225At0000Part04) (Sibling.unite paidRow8225At0000Part05 paidRow8225At0000Part06)))) k

end Levine.BookPair.SiblingChecks

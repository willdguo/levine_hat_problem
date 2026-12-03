import Levine.BookPairLoss
import Levine.BookPairCatalogue
import Levine.BookPairShapes

namespace Levine.BookPair

structure LossEntry where
  index : Fin 8371
  left : Fin 100
  right : Fin 100
  leftHats : ℕ
  rightHats : ℕ
  samples : Losses

def LossEntry.valid (r : LossEntry) : Bool :=
  verifyLosses (catalogue r.index) (shape r.left) (shape r.right) r.leftHats r.rightHats r.samples

theorem LossEntry.low (r : LossEntry) (hl : (shape r.left).valid=true) (hr : (shape r.right).valid=true)
    (checked : r.valid=true) : (catalogue r.index).Low :=
  low_of_losses _ _ _ _ _ _ hl hr checked

end Levine.BookPair

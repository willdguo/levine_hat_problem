import Levine.LowUnsignedBudgetFast

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem rowAtFrom5376 : Covers rowAt 5376 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5384 : Covers rowAt 5384 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5392 : Covers rowAt 5392 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5400 : Covers rowAt 5400 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5408 : Covers rowAt 5408 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5416 : Covers rowAt 5416 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5424 : Covers rowAt 5424 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5432 : Covers rowAt 5432 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5440 : Covers rowAt 5440 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5448 : Covers rowAt 5448 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5456 : Covers rowAt 5456 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5464 : Covers rowAt 5464 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5472 : Covers rowAt 5472 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5480 : Covers rowAt 5480 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5488 : Covers rowAt 5488 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5496 : Covers rowAt 5496 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5504 : Covers rowAt 5504 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5512 : Covers rowAt 5512 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5520 : Covers rowAt 5520 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5528 : Covers rowAt 5528 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5536 : Covers rowAt 5536 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5544 : Covers rowAt 5544 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5552 : Covers rowAt 5552 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5560 : Covers rowAt 5560 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5568 : Covers rowAt 5568 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5576 : Covers rowAt 5576 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5584 : Covers rowAt 5584 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5592 : Covers rowAt 5592 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5600 : Covers rowAt 5600 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5608 : Covers rowAt 5608 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5616 : Covers rowAt 5616 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5624 : Covers rowAt 5624 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5632 : Covers rowAt 5632 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5640 : Covers rowAt 5640 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5648 : Covers rowAt 5648 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5656 : Covers rowAt 5656 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5664 : Covers rowAt 5664 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5672 : Covers rowAt 5672 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5680 : Covers rowAt 5680 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5688 : Covers rowAt 5688 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5696 : Covers rowAt 5696 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5704 : Covers rowAt 5704 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5712 : Covers rowAt 5712 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5720 : Covers rowAt 5720 8 :=
  starBudget_window (by decide +kernel)

private theorem rowAtFrom5728 : Covers rowAt 5728 4 :=
  starBudget_window (by decide +kernel)

theorem rowAtPart007 : Covers rowAt 5376 356 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join rowAtFrom5376 rowAtFrom5384) (covers_join rowAtFrom5392 (covers_join rowAtFrom5400 rowAtFrom5408))) (covers_join (covers_join rowAtFrom5416 (covers_join rowAtFrom5424 rowAtFrom5432)) (covers_join rowAtFrom5440 (covers_join rowAtFrom5448 rowAtFrom5456)))) (covers_join (covers_join (covers_join rowAtFrom5464 rowAtFrom5472) (covers_join rowAtFrom5480 (covers_join rowAtFrom5488 rowAtFrom5496))) (covers_join (covers_join rowAtFrom5504 (covers_join rowAtFrom5512 rowAtFrom5520)) (covers_join rowAtFrom5528 (covers_join rowAtFrom5536 rowAtFrom5544))))) (covers_join (covers_join (covers_join (covers_join rowAtFrom5552 rowAtFrom5560) (covers_join rowAtFrom5568 (covers_join rowAtFrom5576 rowAtFrom5584))) (covers_join (covers_join rowAtFrom5592 (covers_join rowAtFrom5600 rowAtFrom5608)) (covers_join rowAtFrom5616 (covers_join rowAtFrom5624 rowAtFrom5632)))) (covers_join (covers_join (covers_join rowAtFrom5640 (covers_join rowAtFrom5648 rowAtFrom5656)) (covers_join rowAtFrom5664 (covers_join rowAtFrom5672 rowAtFrom5680))) (covers_join (covers_join rowAtFrom5688 (covers_join rowAtFrom5696 rowAtFrom5704)) (covers_join rowAtFrom5712 (covers_join rowAtFrom5720 rowAtFrom5728))))))

end Levine.LowUnsigned

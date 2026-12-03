import Levine.LowUnsignedBudgetChecks.Part000
import Levine.LowUnsignedBudgetChecks.Part001
import Levine.LowUnsignedBudgetChecks.Part002
import Levine.LowUnsignedBudgetChecks.Part003
import Levine.LowUnsignedBudgetChecks.Part004
import Levine.LowUnsignedBudgetChecks.Part005
import Levine.LowUnsignedBudgetChecks.Part006
import Levine.LowUnsignedBudgetChecks.Part007

namespace Levine.LowUnsigned
theorem rowAt_all : Covers rowAt 0 5732 :=
  (covers_join (covers_join (covers_join rowAtPart000 rowAtPart001) (covers_join rowAtPart002 rowAtPart003)) (covers_join (covers_join rowAtPart004 rowAtPart005) (covers_join rowAtPart006 rowAtPart007)))
end Levine.LowUnsigned

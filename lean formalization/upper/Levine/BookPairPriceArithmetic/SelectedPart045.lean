import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part041B00
import Levine.BookPairInteger.Part041B01
import Levine.BookPairInteger.Part041B02
import Levine.BookPairInteger.Part042B00
import Levine.BookPairInteger.Part042B01
import Levine.BookPairInteger.Part043B00
import Levine.BookPairInteger.Part043B01
import Levine.BookPairInteger.Part043B02
import Levine.BookPairInteger.Part043B03
import Levine.BookPairInteger.Part044B00
import Levine.BookPairInteger.Part044B01
import Levine.BookPairInteger.Part044B02
import Levine.BookPairInteger.Part044B03
import Levine.BookPairInteger.Part045B00
import Levine.BookPairInteger.Part045B01
import Levine.BookPairInteger.Part045B02
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0969 : (catalogue 969).count=9 ∧ (catalogue 969).axis=0 ∧
    Numbers.base0969=Block.rawMatrix (catalogue 969).count (catalogue 969) := by decide +kernel

private theorem windows0969_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 969) PriceData.ledger0969 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 969) PriceData.ledger0969 9 0 Numbers.base0969
    (core0969).1 (core0969).2.1 (core0969).2.2 96 0 15 IntegerChecks.batch0969_0000 k

theorem numeric0969 (i : Fin PriceData.ledger0969.ticketCount) :
    Supported (catalogue 969) (PriceData.ledger0969.ticket i).terms
      (PriceData.ledger0969.ticket i).price (PriceData.ledger0969.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0969_0000 k

private theorem core0970 : (catalogue 970).count=9 ∧ (catalogue 970).axis=0 ∧
    Numbers.base0970=Block.rawMatrix (catalogue 970).count (catalogue 970) := by decide +kernel

private theorem windows0970_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 970) PriceData.ledger0970 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 970) PriceData.ledger0970 9 0 Numbers.base0970
    (core0970).1 (core0970).2.1 (core0970).2.2 96 0 15 IntegerChecks.batch0970_0000 k

theorem numeric0970 (i : Fin PriceData.ledger0970.ticketCount) :
    Supported (catalogue 970) (PriceData.ledger0970.ticket i).terms
      (PriceData.ledger0970.ticket i).price (PriceData.ledger0970.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0970_0000 k

private theorem core0972 : (catalogue 972).count=8 ∧ (catalogue 972).axis=0 ∧
    Numbers.base0972=Block.rawMatrix (catalogue 972).count (catalogue 972) := by decide +kernel

private theorem windows0972_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 972) PriceData.ledger0972 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 972) PriceData.ledger0972 8 0 Numbers.base0972
    (core0972).1 (core0972).2.1 (core0972).2.2 96 0 13 IntegerChecks.batch0972_0000 k

theorem numeric0972 (i : Fin PriceData.ledger0972.ticketCount) :
    Supported (catalogue 972) (PriceData.ledger0972.ticket i).terms
      (PriceData.ledger0972.ticket i).price (PriceData.ledger0972.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0972_0000 k

private theorem core0973 : (catalogue 973).count=9 ∧ (catalogue 973).axis=0 ∧
    Numbers.base0973=Block.rawMatrix (catalogue 973).count (catalogue 973) := by decide +kernel

private theorem windows0973_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 973) PriceData.ledger0973 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 973) PriceData.ledger0973 9 0 Numbers.base0973
    (core0973).1 (core0973).2.1 (core0973).2.2 96 0 16 IntegerChecks.batch0973_0000 k

theorem numeric0973 (i : Fin PriceData.ledger0973.ticketCount) :
    Supported (catalogue 973) (PriceData.ledger0973.ticket i).terms
      (PriceData.ledger0973.ticket i).price (PriceData.ledger0973.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0973_0000 k

private theorem core0974 : (catalogue 974).count=8 ∧ (catalogue 974).axis=0 ∧
    Numbers.base0974=Block.rawMatrix (catalogue 974).count (catalogue 974) := by decide +kernel

private theorem windows0974_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 974) PriceData.ledger0974 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 974) PriceData.ledger0974 8 0 Numbers.base0974
    (core0974).1 (core0974).2.1 (core0974).2.2 96 0 13 IntegerChecks.batch0974_0000 k

theorem numeric0974 (i : Fin PriceData.ledger0974.ticketCount) :
    Supported (catalogue 974) (PriceData.ledger0974.ticket i).terms
      (PriceData.ledger0974.ticket i).price (PriceData.ledger0974.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0974_0000 k

private theorem core0975 : (catalogue 975).count=9 ∧ (catalogue 975).axis=0 ∧
    Numbers.base0975=Block.rawMatrix (catalogue 975).count (catalogue 975) := by decide +kernel

private theorem windows0975_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 975) PriceData.ledger0975 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 975) PriceData.ledger0975 9 0 Numbers.base0975
    (core0975).1 (core0975).2.1 (core0975).2.2 96 0 9 IntegerChecks.batch0975_0000 k

theorem numeric0975 (i : Fin PriceData.ledger0975.ticketCount) :
    Supported (catalogue 975) (PriceData.ledger0975.ticket i).terms
      (PriceData.ledger0975.ticket i).price (PriceData.ledger0975.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0975_0000 k

private theorem core0976 : (catalogue 976).count=9 ∧ (catalogue 976).axis=0 ∧
    Numbers.base0976=Block.rawMatrix (catalogue 976).count (catalogue 976) := by decide +kernel

private theorem windows0976_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 976) PriceData.ledger0976 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 976) PriceData.ledger0976 9 0 Numbers.base0976
    (core0976).1 (core0976).2.1 (core0976).2.2 96 0 16 IntegerChecks.batch0976_0000 k

theorem numeric0976 (i : Fin PriceData.ledger0976.ticketCount) :
    Supported (catalogue 976) (PriceData.ledger0976.ticket i).terms
      (PriceData.ledger0976.ticket i).price (PriceData.ledger0976.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0976_0000 k

private theorem core0982 : (catalogue 982).count=9 ∧ (catalogue 982).axis=0 ∧
    Numbers.base0982=Block.rawMatrix (catalogue 982).count (catalogue 982) := by decide +kernel

private theorem windows0982_0000 (k : Fin 28) :
    Arithmetic.window (catalogue 982) PriceData.ledger0982 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 982) PriceData.ledger0982 9 0 Numbers.base0982
    (core0982).1 (core0982).2.1 (core0982).2.2 96 0 28 IntegerChecks.batch0982_0000 k

theorem numeric0982 (i : Fin PriceData.ledger0982.ticketCount) :
    Supported (catalogue 982) (PriceData.ledger0982.ticket i).terms
      (PriceData.ledger0982.ticket i).price (PriceData.ledger0982.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 28 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0982_0000 k

private theorem core0987 : (catalogue 987).count=8 ∧ (catalogue 987).axis=0 ∧
    Numbers.base0987=Block.rawMatrix (catalogue 987).count (catalogue 987) := by decide +kernel

private theorem windows0987_0000 (k : Fin 72) :
    Arithmetic.window (catalogue 987) PriceData.ledger0987 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 987) PriceData.ledger0987 8 0 Numbers.base0987
    (core0987).1 (core0987).2.1 (core0987).2.2 96 0 72 IntegerChecks.batch0987_0000 k

theorem numeric0987 (i : Fin PriceData.ledger0987.ticketCount) :
    Supported (catalogue 987) (PriceData.ledger0987.ticket i).terms
      (PriceData.ledger0987.ticket i).price (PriceData.ledger0987.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 72 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0987_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0989 : (catalogue 989).count=10 ∧ (catalogue 989).axis=0 ∧
    Numbers.base0989=Block.rawMatrix (catalogue 989).count (catalogue 989) := by decide +kernel

private theorem windows0989_0000 (k : Fin 32) :
    Arithmetic.window (catalogue 989) PriceData.ledger0989 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 989) PriceData.ledger0989 10 0 Numbers.base0989
    (core0989).1 (core0989).2.1 (core0989).2.2 96 0 32 IntegerChecks.batch0989_0000 k

theorem numeric0989 (i : Fin PriceData.ledger0989.ticketCount) :
    Supported (catalogue 989) (PriceData.ledger0989.ticket i).terms
      (PriceData.ledger0989.ticket i).price (PriceData.ledger0989.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 32 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0989_0000 k

private theorem core0991 : (catalogue 991).count=9 ∧ (catalogue 991).axis=0 ∧
    Numbers.base0991=Block.rawMatrix (catalogue 991).count (catalogue 991) := by decide +kernel

private theorem windows0991_0000 (k : Fin 21) :
    Arithmetic.window (catalogue 991) PriceData.ledger0991 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 991) PriceData.ledger0991 9 0 Numbers.base0991
    (core0991).1 (core0991).2.1 (core0991).2.2 96 0 21 IntegerChecks.batch0991_0000 k

theorem numeric0991 (i : Fin PriceData.ledger0991.ticketCount) :
    Supported (catalogue 991) (PriceData.ledger0991.ticket i).terms
      (PriceData.ledger0991.ticket i).price (PriceData.ledger0991.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 21 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0991_0000 k

private theorem core0992 : (catalogue 992).count=8 ∧ (catalogue 992).axis=0 ∧
    Numbers.base0992=Block.rawMatrix (catalogue 992).count (catalogue 992) := by decide +kernel

private theorem windows0992_0000 (k : Fin 89) :
    Arithmetic.window (catalogue 992) PriceData.ledger0992 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 992) PriceData.ledger0992 8 0 Numbers.base0992
    (core0992).1 (core0992).2.1 (core0992).2.2 96 0 89 IntegerChecks.batch0992_0000 k

theorem numeric0992 (i : Fin PriceData.ledger0992.ticketCount) :
    Supported (catalogue 992) (PriceData.ledger0992.ticket i).terms
      (PriceData.ledger0992.ticket i).price (PriceData.ledger0992.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 89 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0992_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0993 : (catalogue 993).count=9 ∧ (catalogue 993).axis=0 ∧
    Numbers.base0993=Block.rawMatrix (catalogue 993).count (catalogue 993) := by decide +kernel

private theorem windows0993_0000 (k : Fin 31) :
    Arithmetic.window (catalogue 993) PriceData.ledger0993 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 993) PriceData.ledger0993 9 0 Numbers.base0993
    (core0993).1 (core0993).2.1 (core0993).2.2 96 0 31 IntegerChecks.batch0993_0000 k

theorem numeric0993 (i : Fin PriceData.ledger0993.ticketCount) :
    Supported (catalogue 993) (PriceData.ledger0993.ticket i).terms
      (PriceData.ledger0993.ticket i).price (PriceData.ledger0993.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 31 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0993_0000 k

private theorem core0994 : (catalogue 994).count=8 ∧ (catalogue 994).axis=0 ∧
    Numbers.base0994=Block.rawMatrix (catalogue 994).count (catalogue 994) := by decide +kernel

private theorem windows0994_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 994) PriceData.ledger0994 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 994) PriceData.ledger0994 8 0 Numbers.base0994
    (core0994).1 (core0994).2.1 (core0994).2.2 96 0 17 IntegerChecks.batch0994_0000 k

theorem numeric0994 (i : Fin PriceData.ledger0994.ticketCount) :
    Supported (catalogue 994) (PriceData.ledger0994.ticket i).terms
      (PriceData.ledger0994.ticket i).price (PriceData.ledger0994.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0994_0000 k

private theorem core0995 : (catalogue 995).count=9 ∧ (catalogue 995).axis=0 ∧
    Numbers.base0995=Block.rawMatrix (catalogue 995).count (catalogue 995) := by decide +kernel

private theorem windows0995_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 995) PriceData.ledger0995 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 995) PriceData.ledger0995 9 0 Numbers.base0995
    (core0995).1 (core0995).2.1 (core0995).2.2 96 0 11 IntegerChecks.batch0995_0000 k

theorem numeric0995 (i : Fin PriceData.ledger0995.ticketCount) :
    Supported (catalogue 995) (PriceData.ledger0995.ticket i).terms
      (PriceData.ledger0995.ticket i).price (PriceData.ledger0995.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0995_0000 k

private theorem core0996 : (catalogue 996).count=10 ∧ (catalogue 996).axis=0 ∧
    Numbers.base0996=Block.rawMatrix (catalogue 996).count (catalogue 996) := by decide +kernel

private theorem windows0996_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 996) PriceData.ledger0996 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 996) PriceData.ledger0996 10 0 Numbers.base0996
    (core0996).1 (core0996).2.1 (core0996).2.2 96 0 13 IntegerChecks.batch0996_0000 k

theorem numeric0996 (i : Fin PriceData.ledger0996.ticketCount) :
    Supported (catalogue 996) (PriceData.ledger0996.ticket i).terms
      (PriceData.ledger0996.ticket i).price (PriceData.ledger0996.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0996_0000 k

private theorem core0997 : (catalogue 997).count=9 ∧ (catalogue 997).axis=0 ∧
    Numbers.base0997=Block.rawMatrix (catalogue 997).count (catalogue 997) := by decide +kernel

private theorem windows0997_0000 (k : Fin 37) :
    Arithmetic.window (catalogue 997) PriceData.ledger0997 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 997) PriceData.ledger0997 9 0 Numbers.base0997
    (core0997).1 (core0997).2.1 (core0997).2.2 96 0 37 IntegerChecks.batch0997_0000 k

theorem numeric0997 (i : Fin PriceData.ledger0997.ticketCount) :
    Supported (catalogue 997) (PriceData.ledger0997.ticket i).terms
      (PriceData.ledger0997.ticket i).price (PriceData.ledger0997.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 37 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0997_0000 k

private theorem core0998 : (catalogue 998).count=9 ∧ (catalogue 998).axis=0 ∧
    Numbers.base0998=Block.rawMatrix (catalogue 998).count (catalogue 998) := by decide +kernel

private theorem windows0998_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 998) PriceData.ledger0998 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 998) PriceData.ledger0998 9 0 Numbers.base0998
    (core0998).1 (core0998).2.1 (core0998).2.2 96 0 19 IntegerChecks.batch0998_0000 k

theorem numeric0998 (i : Fin PriceData.ledger0998.ticketCount) :
    Supported (catalogue 998) (PriceData.ledger0998.ticket i).terms
      (PriceData.ledger0998.ticket i).price (PriceData.ledger0998.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0998_0000 k

private theorem core1000 : (catalogue 1000).count=10 ∧ (catalogue 1000).axis=0 ∧
    Numbers.base1000=Block.rawMatrix (catalogue 1000).count (catalogue 1000) := by decide +kernel

private theorem windows1000_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1000) PriceData.ledger1000 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1000) PriceData.ledger1000 10 0 Numbers.base1000
    (core1000).1 (core1000).2.1 (core1000).2.2 96 0 11 IntegerChecks.batch1000_0000 k

theorem numeric1000 (i : Fin PriceData.ledger1000.ticketCount) :
    Supported (catalogue 1000) (PriceData.ledger1000.ticket i).terms
      (PriceData.ledger1000.ticket i).price (PriceData.ledger1000.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1000_0000 k

private theorem core1001 : (catalogue 1001).count=9 ∧ (catalogue 1001).axis=0 ∧
    Numbers.base1001=Block.rawMatrix (catalogue 1001).count (catalogue 1001) := by decide +kernel

private theorem windows1001_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1001) PriceData.ledger1001 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1001) PriceData.ledger1001 9 0 Numbers.base1001
    (core1001).1 (core1001).2.1 (core1001).2.2 96 0 11 IntegerChecks.batch1001_0000 k

theorem numeric1001 (i : Fin PriceData.ledger1001.ticketCount) :
    Supported (catalogue 1001) (PriceData.ledger1001.ticket i).terms
      (PriceData.ledger1001.ticket i).price (PriceData.ledger1001.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1001_0000 k

private theorem core1002 : (catalogue 1002).count=10 ∧ (catalogue 1002).axis=0 ∧
    Numbers.base1002=Block.rawMatrix (catalogue 1002).count (catalogue 1002) := by decide +kernel

private theorem windows1002_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1002) PriceData.ledger1002 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1002) PriceData.ledger1002 10 0 Numbers.base1002
    (core1002).1 (core1002).2.1 (core1002).2.2 96 0 11 IntegerChecks.batch1002_0000 k

theorem numeric1002 (i : Fin PriceData.ledger1002.ticketCount) :
    Supported (catalogue 1002) (PriceData.ledger1002.ticket i).terms
      (PriceData.ledger1002.ticket i).price (PriceData.ledger1002.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1002_0000 k

private theorem core1003 : (catalogue 1003).count=9 ∧ (catalogue 1003).axis=0 ∧
    Numbers.base1003=Block.rawMatrix (catalogue 1003).count (catalogue 1003) := by decide +kernel

private theorem windows1003_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 1003) PriceData.ledger1003 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1003) PriceData.ledger1003 9 0 Numbers.base1003
    (core1003).1 (core1003).2.1 (core1003).2.2 96 0 19 IntegerChecks.batch1003_0000 k

theorem numeric1003 (i : Fin PriceData.ledger1003.ticketCount) :
    Supported (catalogue 1003) (PriceData.ledger1003.ticket i).terms
      (PriceData.ledger1003.ticket i).price (PriceData.ledger1003.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1003_0000 k

private theorem core1008 : (catalogue 1008).count=10 ∧ (catalogue 1008).axis=0 ∧
    Numbers.base1008=Block.rawMatrix (catalogue 1008).count (catalogue 1008) := by decide +kernel

private theorem windows1008_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1008) PriceData.ledger1008 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1008) PriceData.ledger1008 10 0 Numbers.base1008
    (core1008).1 (core1008).2.1 (core1008).2.2 96 0 12 IntegerChecks.batch1008_0000 k

theorem numeric1008 (i : Fin PriceData.ledger1008.ticketCount) :
    Supported (catalogue 1008) (PriceData.ledger1008.ticket i).terms
      (PriceData.ledger1008.ticket i).price (PriceData.ledger1008.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1008_0000 k

private theorem core1011 : (catalogue 1011).count=10 ∧ (catalogue 1011).axis=0 ∧
    Numbers.base1011=Block.rawMatrix (catalogue 1011).count (catalogue 1011) := by decide +kernel

private theorem windows1011_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1011) PriceData.ledger1011 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1011) PriceData.ledger1011 10 0 Numbers.base1011
    (core1011).1 (core1011).2.1 (core1011).2.2 96 0 10 IntegerChecks.batch1011_0000 k

theorem numeric1011 (i : Fin PriceData.ledger1011.ticketCount) :
    Supported (catalogue 1011) (PriceData.ledger1011.ticket i).terms
      (PriceData.ledger1011.ticket i).price (PriceData.ledger1011.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1011_0000 k

private theorem core1012 : (catalogue 1012).count=10 ∧ (catalogue 1012).axis=0 ∧
    Numbers.base1012=Block.rawMatrix (catalogue 1012).count (catalogue 1012) := by decide +kernel

private theorem windows1012_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1012) PriceData.ledger1012 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1012) PriceData.ledger1012 10 0 Numbers.base1012
    (core1012).1 (core1012).2.1 (core1012).2.2 96 0 10 IntegerChecks.batch1012_0000 k

theorem numeric1012 (i : Fin PriceData.ledger1012.ticketCount) :
    Supported (catalogue 1012) (PriceData.ledger1012.ticket i).terms
      (PriceData.ledger1012.ticket i).price (PriceData.ledger1012.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1012_0000 k

private theorem core1013 : (catalogue 1013).count=10 ∧ (catalogue 1013).axis=0 ∧
    Numbers.base1013=Block.rawMatrix (catalogue 1013).count (catalogue 1013) := by decide +kernel

private theorem windows1013_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1013) PriceData.ledger1013 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1013) PriceData.ledger1013 10 0 Numbers.base1013
    (core1013).1 (core1013).2.1 (core1013).2.2 96 0 10 IntegerChecks.batch1013_0000 k

theorem numeric1013 (i : Fin PriceData.ledger1013.ticketCount) :
    Supported (catalogue 1013) (PriceData.ledger1013.ticket i).terms
      (PriceData.ledger1013.ticket i).price (PriceData.ledger1013.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1013_0000 k

private theorem core1016 : (catalogue 1016).count=10 ∧ (catalogue 1016).axis=0 ∧
    Numbers.base1016=Block.rawMatrix (catalogue 1016).count (catalogue 1016) := by decide +kernel

private theorem windows1016_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1016) PriceData.ledger1016 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1016) PriceData.ledger1016 10 0 Numbers.base1016
    (core1016).1 (core1016).2.1 (core1016).2.2 96 0 10 IntegerChecks.batch1016_0000 k

theorem numeric1016 (i : Fin PriceData.ledger1016.ticketCount) :
    Supported (catalogue 1016) (PriceData.ledger1016.ticket i).terms
      (PriceData.ledger1016.ticket i).price (PriceData.ledger1016.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1016_0000 k

private theorem core1018 : (catalogue 1018).count=10 ∧ (catalogue 1018).axis=0 ∧
    Numbers.base1018=Block.rawMatrix (catalogue 1018).count (catalogue 1018) := by decide +kernel

private theorem windows1018_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1018) PriceData.ledger1018 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1018) PriceData.ledger1018 10 0 Numbers.base1018
    (core1018).1 (core1018).2.1 (core1018).2.2 96 0 10 IntegerChecks.batch1018_0000 k

theorem numeric1018 (i : Fin PriceData.ledger1018.ticketCount) :
    Supported (catalogue 1018) (PriceData.ledger1018.ticket i).terms
      (PriceData.ledger1018.ticket i).price (PriceData.ledger1018.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1018_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1020 : (catalogue 1020).count=10 ∧ (catalogue 1020).axis=0 ∧
    Numbers.base1020=Block.rawMatrix (catalogue 1020).count (catalogue 1020) := by decide +kernel

private theorem windows1020_0000 (k : Fin 27) :
    Arithmetic.window (catalogue 1020) PriceData.ledger1020 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1020) PriceData.ledger1020 10 0 Numbers.base1020
    (core1020).1 (core1020).2.1 (core1020).2.2 96 0 27 IntegerChecks.batch1020_0000 k

theorem numeric1020 (i : Fin PriceData.ledger1020.ticketCount) :
    Supported (catalogue 1020) (PriceData.ledger1020.ticket i).terms
      (PriceData.ledger1020.ticket i).price (PriceData.ledger1020.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 27 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1020_0000 k

private theorem core1021 : (catalogue 1021).count=10 ∧ (catalogue 1021).axis=0 ∧
    Numbers.base1021=Block.rawMatrix (catalogue 1021).count (catalogue 1021) := by decide +kernel

private theorem windows1021_0000 (k : Fin 27) :
    Arithmetic.window (catalogue 1021) PriceData.ledger1021 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1021) PriceData.ledger1021 10 0 Numbers.base1021
    (core1021).1 (core1021).2.1 (core1021).2.2 96 0 27 IntegerChecks.batch1021_0000 k

theorem numeric1021 (i : Fin PriceData.ledger1021.ticketCount) :
    Supported (catalogue 1021) (PriceData.ledger1021.ticket i).terms
      (PriceData.ledger1021.ticket i).price (PriceData.ledger1021.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 27 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1021_0000 k

private theorem core1022 : (catalogue 1022).count=11 ∧ (catalogue 1022).axis=0 ∧
    Numbers.base1022=Block.rawMatrix (catalogue 1022).count (catalogue 1022) := by decide +kernel

private theorem windows1022_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1022) PriceData.ledger1022 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1022) PriceData.ledger1022 11 0 Numbers.base1022
    (core1022).1 (core1022).2.1 (core1022).2.2 96 0 12 IntegerChecks.batch1022_0000 k

theorem numeric1022 (i : Fin PriceData.ledger1022.ticketCount) :
    Supported (catalogue 1022) (PriceData.ledger1022.ticket i).terms
      (PriceData.ledger1022.ticket i).price (PriceData.ledger1022.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1022_0000 k

private theorem core1023 : (catalogue 1023).count=10 ∧ (catalogue 1023).axis=0 ∧
    Numbers.base1023=Block.rawMatrix (catalogue 1023).count (catalogue 1023) := by decide +kernel

private theorem windows1023_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1023) PriceData.ledger1023 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1023) PriceData.ledger1023 10 0 Numbers.base1023
    (core1023).1 (core1023).2.1 (core1023).2.2 96 0 11 IntegerChecks.batch1023_0000 k

theorem numeric1023 (i : Fin PriceData.ledger1023.ticketCount) :
    Supported (catalogue 1023) (PriceData.ledger1023.ticket i).terms
      (PriceData.ledger1023.ticket i).price (PriceData.ledger1023.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1023_0000 k

private theorem core1024 : (catalogue 1024).count=11 ∧ (catalogue 1024).axis=0 ∧
    Numbers.base1024=Block.rawMatrix (catalogue 1024).count (catalogue 1024) := by decide +kernel

private theorem windows1024_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1024) PriceData.ledger1024 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1024) PriceData.ledger1024 11 0 Numbers.base1024
    (core1024).1 (core1024).2.1 (core1024).2.2 96 0 12 IntegerChecks.batch1024_0000 k

theorem numeric1024 (i : Fin PriceData.ledger1024.ticketCount) :
    Supported (catalogue 1024) (PriceData.ledger1024.ticket i).terms
      (PriceData.ledger1024.ticket i).price (PriceData.ledger1024.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1024_0000 k

private theorem core1025 : (catalogue 1025).count=11 ∧ (catalogue 1025).axis=0 ∧
    Numbers.base1025=Block.rawMatrix (catalogue 1025).count (catalogue 1025) := by decide +kernel

private theorem windows1025_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1025) PriceData.ledger1025 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1025) PriceData.ledger1025 11 0 Numbers.base1025
    (core1025).1 (core1025).2.1 (core1025).2.2 96 0 12 IntegerChecks.batch1025_0000 k

theorem numeric1025 (i : Fin PriceData.ledger1025.ticketCount) :
    Supported (catalogue 1025) (PriceData.ledger1025.ticket i).terms
      (PriceData.ledger1025.ticket i).price (PriceData.ledger1025.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1025_0000 k

private theorem core1027 : (catalogue 1027).count=10 ∧ (catalogue 1027).axis=0 ∧
    Numbers.base1027=Block.rawMatrix (catalogue 1027).count (catalogue 1027) := by decide +kernel

private theorem windows1027_0000 (k : Fin 24) :
    Arithmetic.window (catalogue 1027) PriceData.ledger1027 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1027) PriceData.ledger1027 10 0 Numbers.base1027
    (core1027).1 (core1027).2.1 (core1027).2.2 96 0 24 IntegerChecks.batch1027_0000 k

theorem numeric1027 (i : Fin PriceData.ledger1027.ticketCount) :
    Supported (catalogue 1027) (PriceData.ledger1027.ticket i).terms
      (PriceData.ledger1027.ticket i).price (PriceData.ledger1027.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 24 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1027_0000 k

private theorem core1028 : (catalogue 1028).count=11 ∧ (catalogue 1028).axis=0 ∧
    Numbers.base1028=Block.rawMatrix (catalogue 1028).count (catalogue 1028) := by decide +kernel

private theorem windows1028_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1028) PriceData.ledger1028 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1028) PriceData.ledger1028 11 0 Numbers.base1028
    (core1028).1 (core1028).2.1 (core1028).2.2 96 0 12 IntegerChecks.batch1028_0000 k

theorem numeric1028 (i : Fin PriceData.ledger1028.ticketCount) :
    Supported (catalogue 1028) (PriceData.ledger1028.ticket i).terms
      (PriceData.ledger1028.ticket i).price (PriceData.ledger1028.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1028_0000 k

private theorem core1030 : (catalogue 1030).count=10 ∧ (catalogue 1030).axis=0 ∧
    Numbers.base1030=Block.rawMatrix (catalogue 1030).count (catalogue 1030) := by decide +kernel

private theorem windows1030_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1030) PriceData.ledger1030 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1030) PriceData.ledger1030 10 0 Numbers.base1030
    (core1030).1 (core1030).2.1 (core1030).2.2 96 0 10 IntegerChecks.batch1030_0000 k

theorem numeric1030 (i : Fin PriceData.ledger1030.ticketCount) :
    Supported (catalogue 1030) (PriceData.ledger1030.ticket i).terms
      (PriceData.ledger1030.ticket i).price (PriceData.ledger1030.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1030_0000 k

private theorem core1031 : (catalogue 1031).count=10 ∧ (catalogue 1031).axis=0 ∧
    Numbers.base1031=Block.rawMatrix (catalogue 1031).count (catalogue 1031) := by decide +kernel

private theorem windows1031_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1031) PriceData.ledger1031 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1031) PriceData.ledger1031 10 0 Numbers.base1031
    (core1031).1 (core1031).2.1 (core1031).2.2 96 0 10 IntegerChecks.batch1031_0000 k

theorem numeric1031 (i : Fin PriceData.ledger1031.ticketCount) :
    Supported (catalogue 1031) (PriceData.ledger1031.ticket i).terms
      (PriceData.ledger1031.ticket i).price (PriceData.ledger1031.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1031_0000 k

private theorem core1033 : (catalogue 1033).count=10 ∧ (catalogue 1033).axis=0 ∧
    Numbers.base1033=Block.rawMatrix (catalogue 1033).count (catalogue 1033) := by decide +kernel

private theorem windows1033_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1033) PriceData.ledger1033 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1033) PriceData.ledger1033 10 0 Numbers.base1033
    (core1033).1 (core1033).2.1 (core1033).2.2 96 0 10 IntegerChecks.batch1033_0000 k

theorem numeric1033 (i : Fin PriceData.ledger1033.ticketCount) :
    Supported (catalogue 1033) (PriceData.ledger1033.ticket i).terms
      (PriceData.ledger1033.ticket i).price (PriceData.ledger1033.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1033_0000 k

private theorem core1035 : (catalogue 1035).count=10 ∧ (catalogue 1035).axis=0 ∧
    Numbers.base1035=Block.rawMatrix (catalogue 1035).count (catalogue 1035) := by decide +kernel

private theorem windows1035_0000 (k : Fin 32) :
    Arithmetic.window (catalogue 1035) PriceData.ledger1035 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1035) PriceData.ledger1035 10 0 Numbers.base1035
    (core1035).1 (core1035).2.1 (core1035).2.2 96 0 32 IntegerChecks.batch1035_0000 k

theorem numeric1035 (i : Fin PriceData.ledger1035.ticketCount) :
    Supported (catalogue 1035) (PriceData.ledger1035.ticket i).terms
      (PriceData.ledger1035.ticket i).price (PriceData.ledger1035.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 32 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1035_0000 k

private theorem core1036 : (catalogue 1036).count=11 ∧ (catalogue 1036).axis=0 ∧
    Numbers.base1036=Block.rawMatrix (catalogue 1036).count (catalogue 1036) := by decide +kernel

private theorem windows1036_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1036) PriceData.ledger1036 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1036) PriceData.ledger1036 11 0 Numbers.base1036
    (core1036).1 (core1036).2.1 (core1036).2.2 96 0 12 IntegerChecks.batch1036_0000 k

theorem numeric1036 (i : Fin PriceData.ledger1036.ticketCount) :
    Supported (catalogue 1036) (PriceData.ledger1036.ticket i).terms
      (PriceData.ledger1036.ticket i).price (PriceData.ledger1036.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1036_0000 k

private theorem core1038 : (catalogue 1038).count=10 ∧ (catalogue 1038).axis=0 ∧
    Numbers.base1038=Block.rawMatrix (catalogue 1038).count (catalogue 1038) := by decide +kernel

private theorem windows1038_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1038) PriceData.ledger1038 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1038) PriceData.ledger1038 10 0 Numbers.base1038
    (core1038).1 (core1038).2.1 (core1038).2.2 96 0 10 IntegerChecks.batch1038_0000 k

theorem numeric1038 (i : Fin PriceData.ledger1038.ticketCount) :
    Supported (catalogue 1038) (PriceData.ledger1038.ticket i).terms
      (PriceData.ledger1038.ticket i).price (PriceData.ledger1038.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1038_0000 k

private theorem core1039 : (catalogue 1039).count=10 ∧ (catalogue 1039).axis=0 ∧
    Numbers.base1039=Block.rawMatrix (catalogue 1039).count (catalogue 1039) := by decide +kernel

private theorem windows1039_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1039) PriceData.ledger1039 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1039) PriceData.ledger1039 10 0 Numbers.base1039
    (core1039).1 (core1039).2.1 (core1039).2.2 96 0 10 IntegerChecks.batch1039_0000 k

theorem numeric1039 (i : Fin PriceData.ledger1039.ticketCount) :
    Supported (catalogue 1039) (PriceData.ledger1039.ticket i).terms
      (PriceData.ledger1039.ticket i).price (PriceData.ledger1039.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1039_0000 k

private theorem core1041 : (catalogue 1041).count=10 ∧ (catalogue 1041).axis=0 ∧
    Numbers.base1041=Block.rawMatrix (catalogue 1041).count (catalogue 1041) := by decide +kernel

private theorem windows1041_0000 (k : Fin 31) :
    Arithmetic.window (catalogue 1041) PriceData.ledger1041 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1041) PriceData.ledger1041 10 0 Numbers.base1041
    (core1041).1 (core1041).2.1 (core1041).2.2 96 0 31 IntegerChecks.batch1041_0000 k

theorem numeric1041 (i : Fin PriceData.ledger1041.ticketCount) :
    Supported (catalogue 1041) (PriceData.ledger1041.ticket i).terms
      (PriceData.ledger1041.ticket i).price (PriceData.ledger1041.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 31 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1041_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1042 : (catalogue 1042).count=11 ∧ (catalogue 1042).axis=0 ∧
    Numbers.base1042=Block.rawMatrix (catalogue 1042).count (catalogue 1042) := by decide +kernel

private theorem windows1042_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1042) PriceData.ledger1042 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1042) PriceData.ledger1042 11 0 Numbers.base1042
    (core1042).1 (core1042).2.1 (core1042).2.2 96 0 12 IntegerChecks.batch1042_0000 k

theorem numeric1042 (i : Fin PriceData.ledger1042.ticketCount) :
    Supported (catalogue 1042) (PriceData.ledger1042.ticket i).terms
      (PriceData.ledger1042.ticket i).price (PriceData.ledger1042.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1042_0000 k

private theorem core1043 : (catalogue 1043).count=11 ∧ (catalogue 1043).axis=0 ∧
    Numbers.base1043=Block.rawMatrix (catalogue 1043).count (catalogue 1043) := by decide +kernel

private theorem windows1043_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1043) PriceData.ledger1043 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1043) PriceData.ledger1043 11 0 Numbers.base1043
    (core1043).1 (core1043).2.1 (core1043).2.2 96 0 12 IntegerChecks.batch1043_0000 k

theorem numeric1043 (i : Fin PriceData.ledger1043.ticketCount) :
    Supported (catalogue 1043) (PriceData.ledger1043.ticket i).terms
      (PriceData.ledger1043.ticket i).price (PriceData.ledger1043.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1043_0000 k

private theorem core1044 : (catalogue 1044).count=10 ∧ (catalogue 1044).axis=0 ∧
    Numbers.base1044=Block.rawMatrix (catalogue 1044).count (catalogue 1044) := by decide +kernel

private theorem windows1044_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1044) PriceData.ledger1044 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1044) PriceData.ledger1044 10 0 Numbers.base1044
    (core1044).1 (core1044).2.1 (core1044).2.2 96 0 10 IntegerChecks.batch1044_0000 k

theorem numeric1044 (i : Fin PriceData.ledger1044.ticketCount) :
    Supported (catalogue 1044) (PriceData.ledger1044.ticket i).terms
      (PriceData.ledger1044.ticket i).price (PriceData.ledger1044.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1044_0000 k

private theorem core1046 : (catalogue 1046).count=11 ∧ (catalogue 1046).axis=0 ∧
    Numbers.base1046=Block.rawMatrix (catalogue 1046).count (catalogue 1046) := by decide +kernel

private theorem windows1046_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1046) PriceData.ledger1046 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1046) PriceData.ledger1046 11 0 Numbers.base1046
    (core1046).1 (core1046).2.1 (core1046).2.2 96 0 12 IntegerChecks.batch1046_0000 k

theorem numeric1046 (i : Fin PriceData.ledger1046.ticketCount) :
    Supported (catalogue 1046) (PriceData.ledger1046.ticket i).terms
      (PriceData.ledger1046.ticket i).price (PriceData.ledger1046.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1046_0000 k

private theorem core1049 : (catalogue 1049).count=11 ∧ (catalogue 1049).axis=0 ∧
    Numbers.base1049=Block.rawMatrix (catalogue 1049).count (catalogue 1049) := by decide +kernel

private theorem windows1049_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1049) PriceData.ledger1049 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1049) PriceData.ledger1049 11 0 Numbers.base1049
    (core1049).1 (core1049).2.1 (core1049).2.2 96 0 12 IntegerChecks.batch1049_0000 k

theorem numeric1049 (i : Fin PriceData.ledger1049.ticketCount) :
    Supported (catalogue 1049) (PriceData.ledger1049.ticket i).terms
      (PriceData.ledger1049.ticket i).price (PriceData.ledger1049.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1049_0000 k

private theorem core1060 : (catalogue 1060).count=9 ∧ (catalogue 1060).axis=0 ∧
    Numbers.base1060=Block.rawMatrix (catalogue 1060).count (catalogue 1060) := by decide +kernel

private theorem windows1060_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 1060) PriceData.ledger1060 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1060) PriceData.ledger1060 9 0 Numbers.base1060
    (core1060).1 (core1060).2.1 (core1060).2.2 96 0 15 IntegerChecks.batch1060_0000 k

theorem numeric1060 (i : Fin PriceData.ledger1060.ticketCount) :
    Supported (catalogue 1060) (PriceData.ledger1060.ticket i).terms
      (PriceData.ledger1060.ticket i).price (PriceData.ledger1060.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1060_0000 k

private theorem core1065 : (catalogue 1065).count=9 ∧ (catalogue 1065).axis=0 ∧
    Numbers.base1065=Block.rawMatrix (catalogue 1065).count (catalogue 1065) := by decide +kernel

private theorem windows1065_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1065) PriceData.ledger1065 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1065) PriceData.ledger1065 9 0 Numbers.base1065
    (core1065).1 (core1065).2.1 (core1065).2.2 96 0 13 IntegerChecks.batch1065_0000 k

theorem numeric1065 (i : Fin PriceData.ledger1065.ticketCount) :
    Supported (catalogue 1065) (PriceData.ledger1065.ticket i).terms
      (PriceData.ledger1065.ticket i).price (PriceData.ledger1065.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1065_0000 k

private theorem core1071 : (catalogue 1071).count=9 ∧ (catalogue 1071).axis=0 ∧
    Numbers.base1071=Block.rawMatrix (catalogue 1071).count (catalogue 1071) := by decide +kernel

private theorem windows1071_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1071) PriceData.ledger1071 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1071) PriceData.ledger1071 9 0 Numbers.base1071
    (core1071).1 (core1071).2.1 (core1071).2.2 96 0 12 IntegerChecks.batch1071_0000 k

theorem numeric1071 (i : Fin PriceData.ledger1071.ticketCount) :
    Supported (catalogue 1071) (PriceData.ledger1071.ticket i).terms
      (PriceData.ledger1071.ticket i).price (PriceData.ledger1071.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1071_0000 k

private theorem core1086 : (catalogue 1086).count=9 ∧ (catalogue 1086).axis=0 ∧
    Numbers.base1086=Block.rawMatrix (catalogue 1086).count (catalogue 1086) := by decide +kernel

private theorem windows1086_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1086) PriceData.ledger1086 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1086) PriceData.ledger1086 9 0 Numbers.base1086
    (core1086).1 (core1086).2.1 (core1086).2.2 96 0 12 IntegerChecks.batch1086_0000 k

theorem numeric1086 (i : Fin PriceData.ledger1086.ticketCount) :
    Supported (catalogue 1086) (PriceData.ledger1086.ticket i).terms
      (PriceData.ledger1086.ticket i).price (PriceData.ledger1086.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1086_0000 k

private theorem core1093 : (catalogue 1093).count=9 ∧ (catalogue 1093).axis=0 ∧
    Numbers.base1093=Block.rawMatrix (catalogue 1093).count (catalogue 1093) := by decide +kernel

private theorem windows1093_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1093) PriceData.ledger1093 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1093) PriceData.ledger1093 9 0 Numbers.base1093
    (core1093).1 (core1093).2.1 (core1093).2.2 96 0 12 IntegerChecks.batch1093_0000 k

theorem numeric1093 (i : Fin PriceData.ledger1093.ticketCount) :
    Supported (catalogue 1093) (PriceData.ledger1093.ticket i).terms
      (PriceData.ledger1093.ticket i).price (PriceData.ledger1093.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1093_0000 k

private theorem core1094 : (catalogue 1094).count=9 ∧ (catalogue 1094).axis=0 ∧
    Numbers.base1094=Block.rawMatrix (catalogue 1094).count (catalogue 1094) := by decide +kernel

private theorem windows1094_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1094) PriceData.ledger1094 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1094) PriceData.ledger1094 9 0 Numbers.base1094
    (core1094).1 (core1094).2.1 (core1094).2.2 96 0 11 IntegerChecks.batch1094_0000 k

theorem numeric1094 (i : Fin PriceData.ledger1094.ticketCount) :
    Supported (catalogue 1094) (PriceData.ledger1094.ticket i).terms
      (PriceData.ledger1094.ticket i).price (PriceData.ledger1094.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1094_0000 k

private theorem core1103 : (catalogue 1103).count=9 ∧ (catalogue 1103).axis=0 ∧
    Numbers.base1103=Block.rawMatrix (catalogue 1103).count (catalogue 1103) := by decide +kernel

private theorem windows1103_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1103) PriceData.ledger1103 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1103) PriceData.ledger1103 9 0 Numbers.base1103
    (core1103).1 (core1103).2.1 (core1103).2.2 96 0 10 IntegerChecks.batch1103_0000 k

theorem numeric1103 (i : Fin PriceData.ledger1103.ticketCount) :
    Supported (catalogue 1103) (PriceData.ledger1103.ticket i).terms
      (PriceData.ledger1103.ticket i).price (PriceData.ledger1103.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1103_0000 k

private theorem core1122 : (catalogue 1122).count=9 ∧ (catalogue 1122).axis=0 ∧
    Numbers.base1122=Block.rawMatrix (catalogue 1122).count (catalogue 1122) := by decide +kernel

private theorem windows1122_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1122) PriceData.ledger1122 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1122) PriceData.ledger1122 9 0 Numbers.base1122
    (core1122).1 (core1122).2.1 (core1122).2.2 96 0 10 IntegerChecks.batch1122_0000 k

theorem numeric1122 (i : Fin PriceData.ledger1122.ticketCount) :
    Supported (catalogue 1122) (PriceData.ledger1122.ticket i).terms
      (PriceData.ledger1122.ticket i).price (PriceData.ledger1122.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1122_0000 k

private theorem core1124 : (catalogue 1124).count=9 ∧ (catalogue 1124).axis=0 ∧
    Numbers.base1124=Block.rawMatrix (catalogue 1124).count (catalogue 1124) := by decide +kernel

private theorem windows1124_0000 (k : Fin 45) :
    Arithmetic.window (catalogue 1124) PriceData.ledger1124 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1124) PriceData.ledger1124 9 0 Numbers.base1124
    (core1124).1 (core1124).2.1 (core1124).2.2 96 0 45 IntegerChecks.batch1124_0000 k

theorem numeric1124 (i : Fin PriceData.ledger1124.ticketCount) :
    Supported (catalogue 1124) (PriceData.ledger1124.ticket i).terms
      (PriceData.ledger1124.ticket i).price (PriceData.ledger1124.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 45 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1124_0000 k

private theorem core1125 : (catalogue 1125).count=10 ∧ (catalogue 1125).axis=0 ∧
    Numbers.base1125=Block.rawMatrix (catalogue 1125).count (catalogue 1125) := by decide +kernel

private theorem windows1125_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1125) PriceData.ledger1125 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1125) PriceData.ledger1125 10 0 Numbers.base1125
    (core1125).1 (core1125).2.1 (core1125).2.2 96 0 13 IntegerChecks.batch1125_0000 k

theorem numeric1125 (i : Fin PriceData.ledger1125.ticketCount) :
    Supported (catalogue 1125) (PriceData.ledger1125.ticket i).terms
      (PriceData.ledger1125.ticket i).price (PriceData.ledger1125.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1125_0000 k

private theorem core1131 : (catalogue 1131).count=9 ∧ (catalogue 1131).axis=0 ∧
    Numbers.base1131=Block.rawMatrix (catalogue 1131).count (catalogue 1131) := by decide +kernel

private theorem windows1131_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1131) PriceData.ledger1131 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1131) PriceData.ledger1131 9 0 Numbers.base1131
    (core1131).1 (core1131).2.1 (core1131).2.2 96 0 11 IntegerChecks.batch1131_0000 k

theorem numeric1131 (i : Fin PriceData.ledger1131.ticketCount) :
    Supported (catalogue 1131) (PriceData.ledger1131.ticket i).terms
      (PriceData.ledger1131.ticket i).price (PriceData.ledger1131.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1131_0000 k

end Levine.BookPair.PriceArithmetic

import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part058B00
import Levine.BookPairInteger.Part058B01
import Levine.BookPairInteger.Part058B02
import Levine.BookPairInteger.Part058B03
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core2941 : (catalogue 2941).count=10 ∧ (catalogue 2941).axis=0 ∧
    Numbers.base2941=Block.rawMatrix (catalogue 2941).count (catalogue 2941) := by decide +kernel

private theorem windows2941_0000 (k : Fin 32) :
    Arithmetic.window (catalogue 2941) PriceData.ledger2941 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2941) PriceData.ledger2941 10 0 Numbers.base2941
    (core2941).1 (core2941).2.1 (core2941).2.2 96 0 32 IntegerChecks.batch2941_0000 k

theorem numeric2941 (i : Fin PriceData.ledger2941.ticketCount) :
    Supported (catalogue 2941) (PriceData.ledger2941.ticket i).terms
      (PriceData.ledger2941.ticket i).price (PriceData.ledger2941.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 32 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2941_0000 k

private theorem core2953 : (catalogue 2953).count=10 ∧ (catalogue 2953).axis=0 ∧
    Numbers.base2953=Block.rawMatrix (catalogue 2953).count (catalogue 2953) := by decide +kernel

private theorem windows2953_0000 (k : Fin 33) :
    Arithmetic.window (catalogue 2953) PriceData.ledger2953 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2953) PriceData.ledger2953 10 0 Numbers.base2953
    (core2953).1 (core2953).2.1 (core2953).2.2 96 0 33 IntegerChecks.batch2953_0000 k

theorem numeric2953 (i : Fin PriceData.ledger2953.ticketCount) :
    Supported (catalogue 2953) (PriceData.ledger2953.ticket i).terms
      (PriceData.ledger2953.ticket i).price (PriceData.ledger2953.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 33 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2953_0000 k

private theorem core2965 : (catalogue 2965).count=9 ∧ (catalogue 2965).axis=0 ∧
    Numbers.base2965=Block.rawMatrix (catalogue 2965).count (catalogue 2965) := by decide +kernel

private theorem windows2965_0000 (k : Fin 60) :
    Arithmetic.window (catalogue 2965) PriceData.ledger2965 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2965) PriceData.ledger2965 9 0 Numbers.base2965
    (core2965).1 (core2965).2.1 (core2965).2.2 96 0 60 IntegerChecks.batch2965_0000 k

theorem numeric2965 (i : Fin PriceData.ledger2965.ticketCount) :
    Supported (catalogue 2965) (PriceData.ledger2965.ticket i).terms
      (PriceData.ledger2965.ticket i).price (PriceData.ledger2965.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 60 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2965_0000 k

private theorem core3013 : (catalogue 3013).count=9 ∧ (catalogue 3013).axis=0 ∧
    Numbers.base3013=Block.rawMatrix (catalogue 3013).count (catalogue 3013) := by decide +kernel

private theorem windows3013_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 3013) PriceData.ledger3013 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3013) PriceData.ledger3013 9 0 Numbers.base3013
    (core3013).1 (core3013).2.1 (core3013).2.2 96 0 16 IntegerChecks.batch3013_0000 k

theorem numeric3013 (i : Fin PriceData.ledger3013.ticketCount) :
    Supported (catalogue 3013) (PriceData.ledger3013.ticket i).terms
      (PriceData.ledger3013.ticket i).price (PriceData.ledger3013.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3013_0000 k

private theorem core3014 : (catalogue 3014).count=10 ∧ (catalogue 3014).axis=0 ∧
    Numbers.base3014=Block.rawMatrix (catalogue 3014).count (catalogue 3014) := by decide +kernel

private theorem windows3014_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 3014) PriceData.ledger3014 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3014) PriceData.ledger3014 10 0 Numbers.base3014
    (core3014).1 (core3014).2.1 (core3014).2.2 96 0 12 IntegerChecks.batch3014_0000 k

theorem numeric3014 (i : Fin PriceData.ledger3014.ticketCount) :
    Supported (catalogue 3014) (PriceData.ledger3014.ticket i).terms
      (PriceData.ledger3014.ticket i).price (PriceData.ledger3014.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3014_0000 k

private theorem core3028 : (catalogue 3028).count=10 ∧ (catalogue 3028).axis=0 ∧
    Numbers.base3028=Block.rawMatrix (catalogue 3028).count (catalogue 3028) := by decide +kernel

private theorem windows3028_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 3028) PriceData.ledger3028 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3028) PriceData.ledger3028 10 0 Numbers.base3028
    (core3028).1 (core3028).2.1 (core3028).2.2 96 0 12 IntegerChecks.batch3028_0000 k

theorem numeric3028 (i : Fin PriceData.ledger3028.ticketCount) :
    Supported (catalogue 3028) (PriceData.ledger3028.ticket i).terms
      (PriceData.ledger3028.ticket i).price (PriceData.ledger3028.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3028_0000 k

private theorem core3067 : (catalogue 3067).count=9 ∧ (catalogue 3067).axis=0 ∧
    Numbers.base3067=Block.rawMatrix (catalogue 3067).count (catalogue 3067) := by decide +kernel

private theorem windows3067_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3067) PriceData.ledger3067 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3067) PriceData.ledger3067 9 0 Numbers.base3067
    (core3067).1 (core3067).2.1 (core3067).2.2 96 0 8 IntegerChecks.batch3067_0000 k

theorem numeric3067 (i : Fin PriceData.ledger3067.ticketCount) :
    Supported (catalogue 3067) (PriceData.ledger3067.ticket i).terms
      (PriceData.ledger3067.ticket i).price (PriceData.ledger3067.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3067_0000 k

private theorem core3164 : (catalogue 3164).count=9 ∧ (catalogue 3164).axis=0 ∧
    Numbers.base3164=Block.rawMatrix (catalogue 3164).count (catalogue 3164) := by decide +kernel

private theorem windows3164_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3164) PriceData.ledger3164 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3164) PriceData.ledger3164 9 0 Numbers.base3164
    (core3164).1 (core3164).2.1 (core3164).2.2 96 0 8 IntegerChecks.batch3164_0000 k

theorem numeric3164 (i : Fin PriceData.ledger3164.ticketCount) :
    Supported (catalogue 3164) (PriceData.ledger3164.ticket i).terms
      (PriceData.ledger3164.ticket i).price (PriceData.ledger3164.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3164_0000 k

private theorem core3210 : (catalogue 3210).count=9 ∧ (catalogue 3210).axis=0 ∧
    Numbers.base3210=Block.rawMatrix (catalogue 3210).count (catalogue 3210) := by decide +kernel

private theorem windows3210_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3210) PriceData.ledger3210 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3210) PriceData.ledger3210 9 0 Numbers.base3210
    (core3210).1 (core3210).2.1 (core3210).2.2 96 0 8 IntegerChecks.batch3210_0000 k

theorem numeric3210 (i : Fin PriceData.ledger3210.ticketCount) :
    Supported (catalogue 3210) (PriceData.ledger3210.ticket i).terms
      (PriceData.ledger3210.ticket i).price (PriceData.ledger3210.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3210_0000 k

private theorem core3337 : (catalogue 3337).count=9 ∧ (catalogue 3337).axis=0 ∧
    Numbers.base3337=Block.rawMatrix (catalogue 3337).count (catalogue 3337) := by decide +kernel

private theorem windows3337_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3337) PriceData.ledger3337 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3337) PriceData.ledger3337 9 0 Numbers.base3337
    (core3337).1 (core3337).2.1 (core3337).2.2 96 0 8 IntegerChecks.batch3337_0000 k

theorem numeric3337 (i : Fin PriceData.ledger3337.ticketCount) :
    Supported (catalogue 3337) (PriceData.ledger3337.ticket i).terms
      (PriceData.ledger3337.ticket i).price (PriceData.ledger3337.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3337_0000 k

private theorem core3357 : (catalogue 3357).count=9 ∧ (catalogue 3357).axis=0 ∧
    Numbers.base3357=Block.rawMatrix (catalogue 3357).count (catalogue 3357) := by decide +kernel

private theorem windows3357_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3357) PriceData.ledger3357 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3357) PriceData.ledger3357 9 0 Numbers.base3357
    (core3357).1 (core3357).2.1 (core3357).2.2 96 0 8 IntegerChecks.batch3357_0000 k

theorem numeric3357 (i : Fin PriceData.ledger3357.ticketCount) :
    Supported (catalogue 3357) (PriceData.ledger3357.ticket i).terms
      (PriceData.ledger3357.ticket i).price (PriceData.ledger3357.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3357_0000 k

private theorem core3364 : (catalogue 3364).count=9 ∧ (catalogue 3364).axis=0 ∧
    Numbers.base3364=Block.rawMatrix (catalogue 3364).count (catalogue 3364) := by decide +kernel

private theorem windows3364_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3364) PriceData.ledger3364 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3364) PriceData.ledger3364 9 0 Numbers.base3364
    (core3364).1 (core3364).2.1 (core3364).2.2 96 0 8 IntegerChecks.batch3364_0000 k

theorem numeric3364 (i : Fin PriceData.ledger3364.ticketCount) :
    Supported (catalogue 3364) (PriceData.ledger3364.ticket i).terms
      (PriceData.ledger3364.ticket i).price (PriceData.ledger3364.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3364_0000 k

private theorem core3371 : (catalogue 3371).count=9 ∧ (catalogue 3371).axis=0 ∧
    Numbers.base3371=Block.rawMatrix (catalogue 3371).count (catalogue 3371) := by decide +kernel

private theorem windows3371_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 3371) PriceData.ledger3371 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3371) PriceData.ledger3371 9 0 Numbers.base3371
    (core3371).1 (core3371).2.1 (core3371).2.2 96 0 9 IntegerChecks.batch3371_0000 k

theorem numeric3371 (i : Fin PriceData.ledger3371.ticketCount) :
    Supported (catalogue 3371) (PriceData.ledger3371.ticket i).terms
      (PriceData.ledger3371.ticket i).price (PriceData.ledger3371.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3371_0000 k

private theorem core3661 : (catalogue 3661).count=9 ∧ (catalogue 3661).axis=0 ∧
    Numbers.base3661=Block.rawMatrix (catalogue 3661).count (catalogue 3661) := by decide +kernel

private theorem windows3661_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 3661) PriceData.ledger3661 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3661) PriceData.ledger3661 9 0 Numbers.base3661
    (core3661).1 (core3661).2.1 (core3661).2.2 96 0 16 IntegerChecks.batch3661_0000 k

theorem numeric3661 (i : Fin PriceData.ledger3661.ticketCount) :
    Supported (catalogue 3661) (PriceData.ledger3661.ticket i).terms
      (PriceData.ledger3661.ticket i).price (PriceData.ledger3661.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3661_0000 k

private theorem core3720 : (catalogue 3720).count=9 ∧ (catalogue 3720).axis=0 ∧
    Numbers.base3720=Block.rawMatrix (catalogue 3720).count (catalogue 3720) := by decide +kernel

private theorem windows3720_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 3720) PriceData.ledger3720 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 3720) PriceData.ledger3720 9 0 Numbers.base3720
    (core3720).1 (core3720).2.1 (core3720).2.2 96 0 8 IntegerChecks.batch3720_0000 k

theorem numeric3720 (i : Fin PriceData.ledger3720.ticketCount) :
    Supported (catalogue 3720) (PriceData.ledger3720.ticket i).terms
      (PriceData.ledger3720.ticket i).price (PriceData.ledger3720.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows3720_0000 k

end Levine.BookPair.PriceArithmetic

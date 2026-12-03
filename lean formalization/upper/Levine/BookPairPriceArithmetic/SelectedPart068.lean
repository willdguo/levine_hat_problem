import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Part061B00
import Levine.BookPairInteger.Part061B01
import Levine.BookPairInteger.Part061B02
import Levine.BookPairInteger.Part061B03
import Levine.BookPairInteger.Part063B00
import Levine.BookPairInteger.Part063B01
import Levine.BookPairInteger.Part063B02
import Levine.BookPairInteger.Part068B00
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core5836 : (catalogue 5836).count=9 ∧ (catalogue 5836).axis=0 ∧
    Numbers.base5836=Block.rawMatrix (catalogue 5836).count (catalogue 5836) := by decide +kernel

private theorem windows5836_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5836) PriceData.ledger5836 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5836) PriceData.ledger5836 9 0 Numbers.base5836
    (core5836).1 (core5836).2.1 (core5836).2.2 96 0 8 IntegerChecks.batch5836_0000 k

theorem numeric5836 (i : Fin PriceData.ledger5836.ticketCount) :
    Supported (catalogue 5836) (PriceData.ledger5836.ticket i).terms
      (PriceData.ledger5836.ticket i).price (PriceData.ledger5836.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5836_0000 k

private theorem core5838 : (catalogue 5838).count=9 ∧ (catalogue 5838).axis=0 ∧
    Numbers.base5838=Block.rawMatrix (catalogue 5838).count (catalogue 5838) := by decide +kernel

private theorem windows5838_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 5838) PriceData.ledger5838 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5838) PriceData.ledger5838 9 0 Numbers.base5838
    (core5838).1 (core5838).2.1 (core5838).2.2 96 0 10 IntegerChecks.batch5838_0000 k

theorem numeric5838 (i : Fin PriceData.ledger5838.ticketCount) :
    Supported (catalogue 5838) (PriceData.ledger5838.ticket i).terms
      (PriceData.ledger5838.ticket i).price (PriceData.ledger5838.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5838_0000 k

private theorem core5852 : (catalogue 5852).count=9 ∧ (catalogue 5852).axis=0 ∧
    Numbers.base5852=Block.rawMatrix (catalogue 5852).count (catalogue 5852) := by decide +kernel

private theorem windows5852_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5852) PriceData.ledger5852 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5852) PriceData.ledger5852 9 0 Numbers.base5852
    (core5852).1 (core5852).2.1 (core5852).2.2 96 0 8 IntegerChecks.batch5852_0000 k

theorem numeric5852 (i : Fin PriceData.ledger5852.ticketCount) :
    Supported (catalogue 5852) (PriceData.ledger5852.ticket i).terms
      (PriceData.ledger5852.ticket i).price (PriceData.ledger5852.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5852_0000 k

private theorem core5904 : (catalogue 5904).count=9 ∧ (catalogue 5904).axis=0 ∧
    Numbers.base5904=Block.rawMatrix (catalogue 5904).count (catalogue 5904) := by decide +kernel

private theorem windows5904_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5904) PriceData.ledger5904 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5904) PriceData.ledger5904 9 0 Numbers.base5904
    (core5904).1 (core5904).2.1 (core5904).2.2 96 0 8 IntegerChecks.batch5904_0000 k

theorem numeric5904 (i : Fin PriceData.ledger5904.ticketCount) :
    Supported (catalogue 5904) (PriceData.ledger5904.ticket i).terms
      (PriceData.ledger5904.ticket i).price (PriceData.ledger5904.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5904_0000 k

private theorem core5950 : (catalogue 5950).count=9 ∧ (catalogue 5950).axis=0 ∧
    Numbers.base5950=Block.rawMatrix (catalogue 5950).count (catalogue 5950) := by decide +kernel

private theorem windows5950_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5950) PriceData.ledger5950 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5950) PriceData.ledger5950 9 0 Numbers.base5950
    (core5950).1 (core5950).2.1 (core5950).2.2 96 0 8 IntegerChecks.batch5950_0000 k

theorem numeric5950 (i : Fin PriceData.ledger5950.ticketCount) :
    Supported (catalogue 5950) (PriceData.ledger5950.ticket i).terms
      (PriceData.ledger5950.ticket i).price (PriceData.ledger5950.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5950_0000 k

private theorem core5952 : (catalogue 5952).count=9 ∧ (catalogue 5952).axis=0 ∧
    Numbers.base5952=Block.rawMatrix (catalogue 5952).count (catalogue 5952) := by decide +kernel

private theorem windows5952_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 5952) PriceData.ledger5952 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5952) PriceData.ledger5952 9 0 Numbers.base5952
    (core5952).1 (core5952).2.1 (core5952).2.2 96 0 10 IntegerChecks.batch5952_0000 k

theorem numeric5952 (i : Fin PriceData.ledger5952.ticketCount) :
    Supported (catalogue 5952) (PriceData.ledger5952.ticket i).terms
      (PriceData.ledger5952.ticket i).price (PriceData.ledger5952.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5952_0000 k

private theorem core5975 : (catalogue 5975).count=9 ∧ (catalogue 5975).axis=0 ∧
    Numbers.base5975=Block.rawMatrix (catalogue 5975).count (catalogue 5975) := by decide +kernel

private theorem windows5975_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5975) PriceData.ledger5975 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5975) PriceData.ledger5975 9 0 Numbers.base5975
    (core5975).1 (core5975).2.1 (core5975).2.2 96 0 8 IntegerChecks.batch5975_0000 k

theorem numeric5975 (i : Fin PriceData.ledger5975.ticketCount) :
    Supported (catalogue 5975) (PriceData.ledger5975.ticket i).terms
      (PriceData.ledger5975.ticket i).price (PriceData.ledger5975.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5975_0000 k

private theorem core6019 : (catalogue 6019).count=9 ∧ (catalogue 6019).axis=0 ∧
    Numbers.base6019=Block.rawMatrix (catalogue 6019).count (catalogue 6019) := by decide +kernel

private theorem windows6019_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6019) PriceData.ledger6019 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6019) PriceData.ledger6019 9 0 Numbers.base6019
    (core6019).1 (core6019).2.1 (core6019).2.2 96 0 8 IntegerChecks.batch6019_0000 k

theorem numeric6019 (i : Fin PriceData.ledger6019.ticketCount) :
    Supported (catalogue 6019) (PriceData.ledger6019.ticket i).terms
      (PriceData.ledger6019.ticket i).price (PriceData.ledger6019.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6019_0000 k

private theorem core6061 : (catalogue 6061).count=9 ∧ (catalogue 6061).axis=0 ∧
    Numbers.base6061=Block.rawMatrix (catalogue 6061).count (catalogue 6061) := by decide +kernel

private theorem windows6061_0000 (k : Fin 23) :
    Arithmetic.window (catalogue 6061) PriceData.ledger6061 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6061) PriceData.ledger6061 9 0 Numbers.base6061
    (core6061).1 (core6061).2.1 (core6061).2.2 96 0 23 IntegerChecks.batch6061_0000 k

theorem numeric6061 (i : Fin PriceData.ledger6061.ticketCount) :
    Supported (catalogue 6061) (PriceData.ledger6061.ticket i).terms
      (PriceData.ledger6061.ticket i).price (PriceData.ledger6061.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 23 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6061_0000 k

private theorem core6084 : (catalogue 6084).count=9 ∧ (catalogue 6084).axis=0 ∧
    Numbers.base6084=Block.rawMatrix (catalogue 6084).count (catalogue 6084) := by decide +kernel

private theorem windows6084_0000 (k : Fin 60) :
    Arithmetic.window (catalogue 6084) PriceData.ledger6084 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6084) PriceData.ledger6084 9 0 Numbers.base6084
    (core6084).1 (core6084).2.1 (core6084).2.2 96 0 60 IntegerChecks.batch6084_0000 k

theorem numeric6084 (i : Fin PriceData.ledger6084.ticketCount) :
    Supported (catalogue 6084) (PriceData.ledger6084.ticket i).terms
      (PriceData.ledger6084.ticket i).price (PriceData.ledger6084.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 60 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6084_0000 k

private theorem core6112 : (catalogue 6112).count=9 ∧ (catalogue 6112).axis=0 ∧
    Numbers.base6112=Block.rawMatrix (catalogue 6112).count (catalogue 6112) := by decide +kernel

private theorem windows6112_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 6112) PriceData.ledger6112 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6112) PriceData.ledger6112 9 0 Numbers.base6112
    (core6112).1 (core6112).2.1 (core6112).2.2 96 0 16 IntegerChecks.batch6112_0000 k

theorem numeric6112 (i : Fin PriceData.ledger6112.ticketCount) :
    Supported (catalogue 6112) (PriceData.ledger6112.ticket i).terms
      (PriceData.ledger6112.ticket i).price (PriceData.ledger6112.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6112_0000 k

private theorem core6113 : (catalogue 6113).count=10 ∧ (catalogue 6113).axis=0 ∧
    Numbers.base6113=Block.rawMatrix (catalogue 6113).count (catalogue 6113) := by decide +kernel

private theorem windows6113_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 6113) PriceData.ledger6113 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6113) PriceData.ledger6113 10 0 Numbers.base6113
    (core6113).1 (core6113).2.1 (core6113).2.2 96 0 12 IntegerChecks.batch6113_0000 k

theorem numeric6113 (i : Fin PriceData.ledger6113.ticketCount) :
    Supported (catalogue 6113) (PriceData.ledger6113.ticket i).terms
      (PriceData.ledger6113.ticket i).price (PriceData.ledger6113.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6113_0000 k

private theorem core6127 : (catalogue 6127).count=10 ∧ (catalogue 6127).axis=0 ∧
    Numbers.base6127=Block.rawMatrix (catalogue 6127).count (catalogue 6127) := by decide +kernel

private theorem windows6127_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 6127) PriceData.ledger6127 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6127) PriceData.ledger6127 10 0 Numbers.base6127
    (core6127).1 (core6127).2.1 (core6127).2.2 96 0 12 IntegerChecks.batch6127_0000 k

theorem numeric6127 (i : Fin PriceData.ledger6127.ticketCount) :
    Supported (catalogue 6127) (PriceData.ledger6127.ticket i).terms
      (PriceData.ledger6127.ticket i).price (PriceData.ledger6127.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6127_0000 k

private theorem core6171 : (catalogue 6171).count=9 ∧ (catalogue 6171).axis=0 ∧
    Numbers.base6171=Block.rawMatrix (catalogue 6171).count (catalogue 6171) := by decide +kernel

private theorem windows6171_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6171) PriceData.ledger6171 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6171) PriceData.ledger6171 9 0 Numbers.base6171
    (core6171).1 (core6171).2.1 (core6171).2.2 96 0 8 IntegerChecks.batch6171_0000 k

theorem numeric6171 (i : Fin PriceData.ledger6171.ticketCount) :
    Supported (catalogue 6171) (PriceData.ledger6171.ticket i).terms
      (PriceData.ledger6171.ticket i).price (PriceData.ledger6171.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6171_0000 k

private theorem core6178 : (catalogue 6178).count=9 ∧ (catalogue 6178).axis=0 ∧
    Numbers.base6178=Block.rawMatrix (catalogue 6178).count (catalogue 6178) := by decide +kernel

private theorem windows6178_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6178) PriceData.ledger6178 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6178) PriceData.ledger6178 9 0 Numbers.base6178
    (core6178).1 (core6178).2.1 (core6178).2.2 96 0 8 IntegerChecks.batch6178_0000 k

theorem numeric6178 (i : Fin PriceData.ledger6178.ticketCount) :
    Supported (catalogue 6178) (PriceData.ledger6178.ticket i).terms
      (PriceData.ledger6178.ticket i).price (PriceData.ledger6178.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6178_0000 k

private theorem core6183 : (catalogue 6183).count=9 ∧ (catalogue 6183).axis=0 ∧
    Numbers.base6183=Block.rawMatrix (catalogue 6183).count (catalogue 6183) := by decide +kernel

private theorem windows6183_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 6183) PriceData.ledger6183 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 6183) PriceData.ledger6183 9 0 Numbers.base6183
    (core6183).1 (core6183).2.1 (core6183).2.2 96 0 8 IntegerChecks.batch6183_0000 k

theorem numeric6183 (i : Fin PriceData.ledger6183.ticketCount) :
    Supported (catalogue 6183) (PriceData.ledger6183.ticket i).terms
      (PriceData.ledger6183.ticket i).price (PriceData.ledger6183.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows6183_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core7067 : (catalogue 7067).count=9 ∧ (catalogue 7067).axis=0 ∧
    Numbers.base7067=Block.rawMatrix (catalogue 7067).count (catalogue 7067) := by decide +kernel

private theorem windows7067_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7067) PriceData.ledger7067 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7067) PriceData.ledger7067 9 0 Numbers.base7067
    (core7067).1 (core7067).2.1 (core7067).2.2 96 0 8 IntegerChecks.batch7067_0000 k

theorem numeric7067 (i : Fin PriceData.ledger7067.ticketCount) :
    Supported (catalogue 7067) (PriceData.ledger7067.ticket i).terms
      (PriceData.ledger7067.ticket i).price (PriceData.ledger7067.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7067_0000 k

private theorem core7069 : (catalogue 7069).count=9 ∧ (catalogue 7069).axis=0 ∧
    Numbers.base7069=Block.rawMatrix (catalogue 7069).count (catalogue 7069) := by decide +kernel

private theorem windows7069_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 7069) PriceData.ledger7069 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7069) PriceData.ledger7069 9 0 Numbers.base7069
    (core7069).1 (core7069).2.1 (core7069).2.2 96 0 9 IntegerChecks.batch7069_0000 k

theorem numeric7069 (i : Fin PriceData.ledger7069.ticketCount) :
    Supported (catalogue 7069) (PriceData.ledger7069.ticket i).terms
      (PriceData.ledger7069.ticket i).price (PriceData.ledger7069.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7069_0000 k

private theorem core7260 : (catalogue 7260).count=10 ∧ (catalogue 7260).axis=0 ∧
    Numbers.base7260=Block.rawMatrix (catalogue 7260).count (catalogue 7260) := by decide +kernel

private theorem windows7260_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 7260) PriceData.ledger7260 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7260) PriceData.ledger7260 10 0 Numbers.base7260
    (core7260).1 (core7260).2.1 (core7260).2.2 96 0 10 IntegerChecks.batch7260_0000 k

theorem numeric7260 (i : Fin PriceData.ledger7260.ticketCount) :
    Supported (catalogue 7260) (PriceData.ledger7260.ticket i).terms
      (PriceData.ledger7260.ticket i).price (PriceData.ledger7260.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7260_0000 k

private theorem core7366 : (catalogue 7366).count=9 ∧ (catalogue 7366).axis=0 ∧
    Numbers.base7366=Block.rawMatrix (catalogue 7366).count (catalogue 7366) := by decide +kernel

private theorem windows7366_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7366) PriceData.ledger7366 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7366) PriceData.ledger7366 9 0 Numbers.base7366
    (core7366).1 (core7366).2.1 (core7366).2.2 96 0 8 IntegerChecks.batch7366_0000 k

theorem numeric7366 (i : Fin PriceData.ledger7366.ticketCount) :
    Supported (catalogue 7366) (PriceData.ledger7366.ticket i).terms
      (PriceData.ledger7366.ticket i).price (PriceData.ledger7366.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7366_0000 k

private theorem core7641 : (catalogue 7641).count=9 ∧ (catalogue 7641).axis=0 ∧
    Numbers.base7641=Block.rawMatrix (catalogue 7641).count (catalogue 7641) := by decide +kernel

private theorem windows7641_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 7641) PriceData.ledger7641 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7641) PriceData.ledger7641 9 0 Numbers.base7641
    (core7641).1 (core7641).2.1 (core7641).2.2 96 0 10 IntegerChecks.batch7641_0000 k

theorem numeric7641 (i : Fin PriceData.ledger7641.ticketCount) :
    Supported (catalogue 7641) (PriceData.ledger7641.ticket i).terms
      (PriceData.ledger7641.ticket i).price (PriceData.ledger7641.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7641_0000 k

private theorem core7655 : (catalogue 7655).count=9 ∧ (catalogue 7655).axis=0 ∧
    Numbers.base7655=Block.rawMatrix (catalogue 7655).count (catalogue 7655) := by decide +kernel

private theorem windows7655_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7655) PriceData.ledger7655 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7655) PriceData.ledger7655 9 0 Numbers.base7655
    (core7655).1 (core7655).2.1 (core7655).2.2 96 0 8 IntegerChecks.batch7655_0000 k

theorem numeric7655 (i : Fin PriceData.ledger7655.ticketCount) :
    Supported (catalogue 7655) (PriceData.ledger7655.ticket i).terms
      (PriceData.ledger7655.ticket i).price (PriceData.ledger7655.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7655_0000 k

private theorem core7707 : (catalogue 7707).count=9 ∧ (catalogue 7707).axis=0 ∧
    Numbers.base7707=Block.rawMatrix (catalogue 7707).count (catalogue 7707) := by decide +kernel

private theorem windows7707_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7707) PriceData.ledger7707 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7707) PriceData.ledger7707 9 0 Numbers.base7707
    (core7707).1 (core7707).2.1 (core7707).2.2 96 0 8 IntegerChecks.batch7707_0000 k

theorem numeric7707 (i : Fin PriceData.ledger7707.ticketCount) :
    Supported (catalogue 7707) (PriceData.ledger7707.ticket i).terms
      (PriceData.ledger7707.ticket i).price (PriceData.ledger7707.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7707_0000 k

private theorem core7755 : (catalogue 7755).count=9 ∧ (catalogue 7755).axis=0 ∧
    Numbers.base7755=Block.rawMatrix (catalogue 7755).count (catalogue 7755) := by decide +kernel

private theorem windows7755_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 7755) PriceData.ledger7755 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7755) PriceData.ledger7755 9 0 Numbers.base7755
    (core7755).1 (core7755).2.1 (core7755).2.2 96 0 9 IntegerChecks.batch7755_0000 k

theorem numeric7755 (i : Fin PriceData.ledger7755.ticketCount) :
    Supported (catalogue 7755) (PriceData.ledger7755.ticket i).terms
      (PriceData.ledger7755.ticket i).price (PriceData.ledger7755.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7755_0000 k

private theorem core7778 : (catalogue 7778).count=9 ∧ (catalogue 7778).axis=0 ∧
    Numbers.base7778=Block.rawMatrix (catalogue 7778).count (catalogue 7778) := by decide +kernel

private theorem windows7778_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7778) PriceData.ledger7778 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7778) PriceData.ledger7778 9 0 Numbers.base7778
    (core7778).1 (core7778).2.1 (core7778).2.2 96 0 8 IntegerChecks.batch7778_0000 k

theorem numeric7778 (i : Fin PriceData.ledger7778.ticketCount) :
    Supported (catalogue 7778) (PriceData.ledger7778.ticket i).terms
      (PriceData.ledger7778.ticket i).price (PriceData.ledger7778.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7778_0000 k

private theorem core7822 : (catalogue 7822).count=9 ∧ (catalogue 7822).axis=0 ∧
    Numbers.base7822=Block.rawMatrix (catalogue 7822).count (catalogue 7822) := by decide +kernel

private theorem windows7822_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 7822) PriceData.ledger7822 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7822) PriceData.ledger7822 9 0 Numbers.base7822
    (core7822).1 (core7822).2.1 (core7822).2.2 96 0 8 IntegerChecks.batch7822_0000 k

theorem numeric7822 (i : Fin PriceData.ledger7822.ticketCount) :
    Supported (catalogue 7822) (PriceData.ledger7822.ticket i).terms
      (PriceData.ledger7822.ticket i).price (PriceData.ledger7822.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7822_0000 k

private theorem core7864 : (catalogue 7864).count=9 ∧ (catalogue 7864).axis=0 ∧
    Numbers.base7864=Block.rawMatrix (catalogue 7864).count (catalogue 7864) := by decide +kernel

private theorem windows7864_0000 (k : Fin 26) :
    Arithmetic.window (catalogue 7864) PriceData.ledger7864 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7864) PriceData.ledger7864 9 0 Numbers.base7864
    (core7864).1 (core7864).2.1 (core7864).2.2 96 0 26 IntegerChecks.batch7864_0000 k

theorem numeric7864 (i : Fin PriceData.ledger7864.ticketCount) :
    Supported (catalogue 7864) (PriceData.ledger7864.ticket i).terms
      (PriceData.ledger7864.ticket i).price (PriceData.ledger7864.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 26 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7864_0000 k

private theorem core7887 : (catalogue 7887).count=8 ∧ (catalogue 7887).axis=0 ∧
    Numbers.base7887=Block.rawMatrix (catalogue 7887).count (catalogue 7887) := by decide +kernel

private theorem windows7887_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 7887) PriceData.ledger7887 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7887) PriceData.ledger7887 8 0 Numbers.base7887
    (core7887).1 (core7887).2.1 (core7887).2.2 96 0 11 IntegerChecks.batch7887_0000 k

theorem numeric7887 (i : Fin PriceData.ledger7887.ticketCount) :
    Supported (catalogue 7887) (PriceData.ledger7887.ticket i).terms
      (PriceData.ledger7887.ticket i).price (PriceData.ledger7887.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7887_0000 k

private theorem core7892 : (catalogue 7892).count=8 ∧ (catalogue 7892).axis=0 ∧
    Numbers.base7892=Block.rawMatrix (catalogue 7892).count (catalogue 7892) := by decide +kernel

private theorem windows7892_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 7892) PriceData.ledger7892 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7892) PriceData.ledger7892 8 0 Numbers.base7892
    (core7892).1 (core7892).2.1 (core7892).2.2 96 0 13 IntegerChecks.batch7892_0000 k

theorem numeric7892 (i : Fin PriceData.ledger7892.ticketCount) :
    Supported (catalogue 7892) (PriceData.ledger7892.ticket i).terms
      (PriceData.ledger7892.ticket i).price (PriceData.ledger7892.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7892_0000 k

private theorem core7893 : (catalogue 7893).count=9 ∧ (catalogue 7893).axis=0 ∧
    Numbers.base7893=Block.rawMatrix (catalogue 7893).count (catalogue 7893) := by decide +kernel

private theorem windows7893_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 7893) PriceData.ledger7893 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7893) PriceData.ledger7893 9 0 Numbers.base7893
    (core7893).1 (core7893).2.1 (core7893).2.2 96 0 10 IntegerChecks.batch7893_0000 k

theorem numeric7893 (i : Fin PriceData.ledger7893.ticketCount) :
    Supported (catalogue 7893) (PriceData.ledger7893.ticket i).terms
      (PriceData.ledger7893.ticket i).price (PriceData.ledger7893.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7893_0000 k

private theorem core7919 : (catalogue 7919).count=8 ∧ (catalogue 7919).axis=0 ∧
    Numbers.base7919=Block.rawMatrix (catalogue 7919).count (catalogue 7919) := by decide +kernel

private theorem windows7919_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 7919) PriceData.ledger7919 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7919) PriceData.ledger7919 8 0 Numbers.base7919
    (core7919).1 (core7919).2.1 (core7919).2.2 96 0 10 IntegerChecks.batch7919_0000 k

theorem numeric7919 (i : Fin PriceData.ledger7919.ticketCount) :
    Supported (catalogue 7919) (PriceData.ledger7919.ticket i).terms
      (PriceData.ledger7919.ticket i).price (PriceData.ledger7919.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7919_0000 k

private theorem core7946 : (catalogue 7946).count=8 ∧ (catalogue 7946).axis=0 ∧
    Numbers.base7946=Block.rawMatrix (catalogue 7946).count (catalogue 7946) := by decide +kernel

private theorem windows7946_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 7946) PriceData.ledger7946 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7946) PriceData.ledger7946 8 0 Numbers.base7946
    (core7946).1 (core7946).2.1 (core7946).2.2 96 0 15 IntegerChecks.batch7946_0000 k

theorem numeric7946 (i : Fin PriceData.ledger7946.ticketCount) :
    Supported (catalogue 7946) (PriceData.ledger7946.ticket i).terms
      (PriceData.ledger7946.ticket i).price (PriceData.ledger7946.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7946_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8134 : (catalogue 8134).count=10 ∧ (catalogue 8134).axis=1 ∧
    Numbers.base8134=Block.rawMatrix (catalogue 8134).count (catalogue 8134) := by decide +kernel

private theorem windows8134_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8134) PriceData.ledger8134 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8134) PriceData.ledger8134 10 1 Numbers.base8134
    (core8134).1 (core8134).2.1 (core8134).2.2 96 0 10 IntegerChecks.batch8134_0000 k

theorem numeric8134 (i : Fin PriceData.ledger8134.ticketCount) :
    Supported (catalogue 8134) (PriceData.ledger8134.ticket i).terms
      (PriceData.ledger8134.ticket i).price (PriceData.ledger8134.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8134_0000 k

private theorem core8135 : (catalogue 8135).count=11 ∧ (catalogue 8135).axis=1 ∧
    Numbers.base8135=Block.rawMatrix (catalogue 8135).count (catalogue 8135) := by decide +kernel

private theorem windows8135_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8135) PriceData.ledger8135 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8135) PriceData.ledger8135 11 1 Numbers.base8135
    (core8135).1 (core8135).2.1 (core8135).2.2 96 0 12 IntegerChecks.batch8135_0000 k

theorem numeric8135 (i : Fin PriceData.ledger8135.ticketCount) :
    Supported (catalogue 8135) (PriceData.ledger8135.ticket i).terms
      (PriceData.ledger8135.ticket i).price (PriceData.ledger8135.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8135_0000 k

end Levine.BookPair.PriceArithmetic

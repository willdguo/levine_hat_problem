import GraphJoin.CIPartition
import GraphJoin.CIBridge
import Levine.RankThreeConditionalJoin
import GraphJoin.Earlier00
import GraphJoin.Earlier01
import GraphJoin.Earlier02
import GraphJoin.Earlier03
import GraphJoin.Earlier04
import GraphJoin.Earlier05
import GraphJoin.Earlier06
import GraphJoin.Earlier07
import GraphJoin.Earlier08
import GraphJoin.Earlier09
import GraphJoin.Earlier10
import GraphJoin.Earlier11
import GraphJoin.Earlier12
import GraphJoin.Earlier13
import GraphJoin.Earlier14
import GraphJoin.New00
import GraphJoin.New01
import GraphJoin.New02
import GraphJoin.New03
import GraphJoin.New04
import GraphJoin.New05
import GraphJoin.New06
import GraphJoin.New07
import GraphJoin.New08
import Levine.GraphBatch

namespace Levine.CI
open Plan
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem proof_batch4 : Covers 4 batch4 :=
  ofIndex (GraphBatch.index 4) (GraphBatch.bits_eq 4)

private theorem proof_Earlier00r4 : Covers 4 Earlier00r4 :=
  ofIndex Levine.CI.Earlier00.rank4 Levine.CI.Earlier00.bits4

private theorem proof_Earlier01r4 : Covers 4 Earlier01r4 :=
  ofIndex Levine.CI.Earlier01.rank4 Levine.CI.Earlier01.bits4

private theorem proof_Earlier02r4 : Covers 4 Earlier02r4 :=
  ofIndex Levine.CI.Earlier02.rank4 Levine.CI.Earlier02.bits4

private theorem proof_Earlier03r4 : Covers 4 Earlier03r4 :=
  ofIndex Levine.CI.Earlier03.rank4 Levine.CI.Earlier03.bits4

private theorem proof_Earlier04r4 : Covers 4 Earlier04r4 :=
  ofIndex Levine.CI.Earlier04.rank4 Levine.CI.Earlier04.bits4

private theorem proof_Earlier05r4 : Covers 4 Earlier05r4 :=
  ofIndex Levine.CI.Earlier05.rank4 Levine.CI.Earlier05.bits4

private theorem proof_Earlier06r4 : Covers 4 Earlier06r4 :=
  ofIndex Levine.CI.Earlier06.rank4 Levine.CI.Earlier06.bits4

private theorem proof_Earlier07r4 : Covers 4 Earlier07r4 :=
  ofIndex Levine.CI.Earlier07.rank4 Levine.CI.Earlier07.bits4

private theorem proof_New00r4 : Covers 4 New00r4 :=
  ofIndex Levine.CI.New00.rank4 Levine.CI.New00.bits4

private theorem proof_New01r4 : Covers 4 New01r4 :=
  ofIndex Levine.CI.New01.rank4 Levine.CI.New01.bits4

private theorem proof_New02r4 : Covers 4 New02r4 :=
  ofIndex Levine.CI.New02.rank4 Levine.CI.New02.bits4

private theorem proof_batch5 : Covers 5 batch5 :=
  ofIndex (GraphBatch.index 5) (GraphBatch.bits_eq 5)

private theorem proof_Earlier07r5 : Covers 5 Earlier07r5 :=
  ofIndex Levine.CI.Earlier07.rank5 Levine.CI.Earlier07.bits5

private theorem proof_Earlier08r5 : Covers 5 Earlier08r5 :=
  ofIndex Levine.CI.Earlier08.rank5 Levine.CI.Earlier08.bits5

private theorem proof_Earlier09r5 : Covers 5 Earlier09r5 :=
  ofIndex Levine.CI.Earlier09.rank5 Levine.CI.Earlier09.bits5

private theorem proof_Earlier10r5 : Covers 5 Earlier10r5 :=
  ofIndex Levine.CI.Earlier10.rank5 Levine.CI.Earlier10.bits5

private theorem proof_Earlier11r5 : Covers 5 Earlier11r5 :=
  ofIndex Levine.CI.Earlier11.rank5 Levine.CI.Earlier11.bits5

private theorem proof_Earlier12r5 : Covers 5 Earlier12r5 :=
  ofIndex Levine.CI.Earlier12.rank5 Levine.CI.Earlier12.bits5

private theorem proof_Earlier13r5 : Covers 5 Earlier13r5 :=
  ofIndex Levine.CI.Earlier13.rank5 Levine.CI.Earlier13.bits5

private theorem proof_New02r5 : Covers 5 New02r5 :=
  ofIndex Levine.CI.New02.rank5 Levine.CI.New02.bits5

private theorem proof_New03r5 : Covers 5 New03r5 :=
  ofIndex Levine.CI.New03.rank5 Levine.CI.New03.bits5

private theorem proof_New04r5 : Covers 5 New04r5 :=
  ofIndex Levine.CI.New04.rank5 Levine.CI.New04.bits5

private theorem proof_New05r5 : Covers 5 New05r5 :=
  ofIndex Levine.CI.New05.rank5 Levine.CI.New05.bits5

private theorem proof_New06r5 : Covers 5 New06r5 :=
  ofIndex Levine.CI.New06.rank5 Levine.CI.New06.bits5

private theorem proof_New07r5 : Covers 5 New07r5 :=
  ofIndex Levine.CI.New07.rank5 Levine.CI.New07.bits5

private theorem proof_batch6 : Covers 6 batch6 :=
  ofIndex (GraphBatch.index 6) (GraphBatch.bits_eq 6)

private theorem proof_Earlier14r6 : Covers 6 Earlier14r6 :=
  ofIndex Levine.CI.Earlier14.rank6 Levine.CI.Earlier14.bits6

private theorem proof_New07r6 : Covers 6 New07r6 :=
  ofIndex Levine.CI.New07.rank6 Levine.CI.New07.bits6

private theorem proof_New08r6 : Covers 6 New08r6 :=
  ofIndex Levine.CI.New08.rank6 Levine.CI.New08.bits6

theorem graphs : PhysicalRemainder.Required :=
  physical RankThreeConditionalCoverage.complete
    (combine4 proof_batch4 proof_Earlier00r4 proof_Earlier01r4 proof_Earlier02r4 proof_Earlier03r4 proof_Earlier04r4 proof_Earlier05r4 proof_Earlier06r4 proof_Earlier07r4 proof_New00r4 proof_New01r4 proof_New02r4)
    (combine5 proof_batch5 proof_Earlier07r5 proof_Earlier08r5 proof_Earlier09r5 proof_Earlier10r5 proof_Earlier11r5 proof_Earlier12r5 proof_Earlier13r5 proof_New02r5 proof_New03r5 proof_New04r5 proof_New05r5 proof_New06r5 proof_New07r5)
    (combine6 proof_batch6 proof_Earlier14r6 proof_New07r6 proof_New08r6)

theorem upper : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_physicalRemainder (graphs)

theorem value : gameValue = 7 / 20 :=
  gameValue_eq_of_unrestrictedUpperBound (upper)

end Levine.CI

#print axioms Levine.CI.total
#print axioms Levine.CI.Plan.exact4
#print axioms Levine.CI.Plan.exact5
#print axioms Levine.CI.Plan.exact6
#print axioms Levine.CI.graphs
#print axioms Levine.CI.upper
#print axioms Levine.CI.value

import Levine.MarkedCensusMiddle

/-! The rank-seven physical classification lists each excluded representative. -/
namespace Levine.MarkedCensus

open SpaceCensus

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
theorem seven_count : ((List.range (Archive.count 7)).filter (remaining 7)).length =
    CertifiedCensus.unresolvedSevenCount := by
  decide +kernel

/-- The five counts refer to exactly the predicate in `MarkedCensus.Required`. -/
theorem counts : [3,4,5,6,7].map (fun r =>
    ((List.range (Archive.count r)).filter (remaining r)).length) =
    [1218,3349,2523,315,CertifiedCensus.unresolvedSevenCount] := by
  have h := congrArg (fun xs : List ℕ => xs ++ [((List.range (Archive.count 7)).filter (remaining 7)).length])
    middle_counts
  simpa only [List.map_cons, List.map_nil, List.cons_append, List.nil_append, seven_count] using h

end Levine.MarkedCensus

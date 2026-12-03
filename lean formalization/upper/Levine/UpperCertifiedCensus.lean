import Levine.CertifiedCensusFilters
import Levine.RankTwoPhysical

/-! The physical classification in dimension two discharges the last
small-rank hypothesis in the census of surviving graph types. -/
namespace Levine.CertifiedCensus

theorem incidence (rest : Required) : IncidenceCensus.Required :=
  incidence_of_two RankTwoPhysical.chart rest

end Levine.CertifiedCensus

namespace Levine

/-- Any two almost-everywhere measurable selectors on the independent
infinite stacks obey the sharp upper bound if the remaining physical
graphs and aligned regular-book pairs satisfy the stated finite checks. -/
theorem unrestrictedUpperBound_of_certified_census_and_book_pairs (graphs : CertifiedCensus.Required)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_incidence_census_and_book_pairs (CertifiedCensus.incidence graphs) books

/-- Specialization to two ordinary measurable strategies on infinite stacks. -/
theorem winProbability_le_of_certified_census_and_book_pairs (graphs : CertifiedCensus.Required)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) (f g : Rule)
    (hf : Measurable f) (hg : Measurable g) : winProbability f g ≤ 7/20 :=
  unrestrictedUpperBound_of_certified_census_and_book_pairs graphs books f g hf.aemeasurable hg.aemeasurable

end Levine

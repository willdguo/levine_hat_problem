import Levine.Quotient.Archive.Cover8

/-! Completeness of the eight quotient-space rosters in the dimension range
left by the Hamming-distance estimate. The published supplemental archive
`census/raw-16-5.zip` contains the rows in
`catalogue_16_5/quotients/quotient-rank-{d}.data`. `Archive.Ranks` records
their basis vectors in order. `Archive.Model` computes the Hamming-distance
test from the quotient words and checks an explicit coordinate change for
each surviving one-dimensional extension. -/

namespace Levine.SpaceCensus.Archive

open Anchor

theorem complete (d : ℕ) (hlo : 1 ≤ d) (hhi : d ≤ 8) : Covers d ((roster d).map decode) := by
  interval_cases d
  · exact cover1
  · exact cover2
  · exact cover3
  · exact cover4
  · exact cover5
  · exact cover6
  · exact cover7
  · exact cover8

theorem representative (W : Space) (hlo : 1 ≤ Module.finrank Bit W)
    (hhi : Module.finrank Bit W ≤ 8) (hg : Admissible W) :
    ∃ i < count (Module.finrank Bit W), Orbit (decode (basis (Module.finrank Bit W) i)) W := by
  obtain ⟨V,hV,ho⟩ := complete _ hlo hhi W rfl hg
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hV
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hb
  exact ⟨i,List.mem_range.mp hi,ho⟩

end Levine.SpaceCensus.Archive

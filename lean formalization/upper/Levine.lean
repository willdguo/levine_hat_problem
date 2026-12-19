import Levine.Game
import Levine.Sharp
import Levine.Atlas
import Levine.Classification
import Levine.CensusOutputs
import Levine.CensusPruning
import Levine.WeightedCuts
import Levine.CutSpectrum
import Levine.GradientScreen
import Levine.TetrahedronScreen
import Levine.CorePriceData
import Levine.CoreProduct
import Levine.FiniteProducts
import Levine.BookPrototypes
import Levine.VisibleCensus
import Levine.SearchChecks
import Levine.Remaining
import Levine.Upper
import Levine.UpperCatalogue
import Levine.UpperPhysical
import Levine.UpperSeven
import Levine.UpperScreened
import Levine.UpperScreenedMixed
import Levine.CertifiedCensusCounts
import Levine.UpperBookRemainder
import Levine.UpperRemaining
import Levine.UpperGraphCases
import Levine.CurrentGraphCounts
import Levine.AffinePrefixEleven
import Levine.PhysicalFourierBounds
import Levine.PhysicalParallelClasses
import Levine.PhysicalWideMoves
import Levine.PhysicalSignedSheets
import Levine.PhysicalUniformPatterns
import Levine.RankThreeMass26Assemble
import Levine.RankThreeMass26Prices.Part00
import Levine.RankThreeCircuitPilot
import Levine.RankThreeTerminal
import Levine.PhysicalMaskRanks
import Levine.PhysicalStarSections
import Levine.AdmissibleStars
import Levine.PhysicalStarPatterns
import Levine.PhysicalCutMaskBatch
import Levine.PhysicalCutMaskCoordinates
import Levine.PhysicalCutMaskStars
import Levine.PhysicalCutMaskIndex
import Levine.PhysicalExteriorBounds
import Levine.PhysicalUniformRows
import Levine.PhysicalStarCircuitSearch
import Levine.PhysicalCutMaskColumns
import Levine.PhysicalLeafWitness
import Levine.PhysicalExteriorCertificates
import Levine.SingleCutMasks
import Levine.MarkedCutPrice
import Levine.MarkedMaskBudget
import Levine.MarkedCutTests
import Levine.SmallCutCharts
import Levine.RankFourMarked
import Levine.RankThreeSingleTest
import Levine.TwoCutTotals
import Levine.ArchiveRankedPrices
import Levine.BookAlignedAxes
import Levine.BookCommonSigns
import Levine.BookEdgeSearch
import Levine.BookOrbitMoves
import Levine.BookOrbitChecks
import Levine.BookOldEdges
import Levine.BookSeatedOrbit
import Levine.BookPlacementRoutes
import Levine.BookPairBulkCheck
import Levine.BookPairDisposition
import Levine.BookPairFirstPrice
import Levine.BookPairRoutedPrice
import Levine.BookPairPriceSearch
import Levine.BookPairMaximum
import Levine.BookPriceSigns
import Levine.BookRotationCodes
import Levine.BookSingleCharts
import Levine.BookSingles.Complete
import Levine.BookSeatings
import Levine.BookJointQuickCheck
import Levine.CutLiftFilters
import Levine.CutSectionDomains
import Levine.StarCutCompletions
import Levine.PartialStarCuts
import Levine.FourSeedAssignments
import Levine.FourSeedCharts
import Levine.LowStarTable
import Levine.LowStarRows.Complete
import Levine.LowTerminal
import Levine.LowUnsignedPriceSound
import Levine.LowSignedBrackets
import Levine.LowSignedRecord
import Levine.LowSignedProfiles
import Levine.LowUnsignedMoveChecked
import Levine.RawPhysical.Complete
import Levine.FourSeedCatalog
import Levine.RankSevenCoreStars
import Levine.RankSevenSections
import Levine.RankSevenWalsh
import Levine.RankSevenRowCover
import Levine.FourCutLifts
import Levine.GradientPrefix
import Levine.GraphicMinorPhysical
import Levine.GraphicMinorDual
import Levine.GraphicSystematic
import Levine.GraphicCriterion
import Levine.GraphicGradient
import Levine.GradientOrientation
import Levine.GradientCutIndex
import Levine.GradientColumn
import Levine.GradientPivotOptions
import Levine.GradientNative
import Levine.GradientMixture
import Levine.GradientCycle
import Levine.RankEightDoubledMean
import Levine.RankEightTetrahedronMean
import Levine.Catalogue
import Levine.Chart
import Levine.Competing
import Levine.FiveHatAnchorPhysical
import Levine.FiveHatExclusionPhysical
import Levine.FiveHatDistinctPhysical
import Levine.FiveHatFirstPhysical
import Levine.FiveHatPairedFirst
import Levine.FiveHatPairedSecond
import Levine.FiveHatInputLayout
import Levine.FiveHatOrientedSlices
import Levine.FiveHatPhysicalCuts
import Levine.FiveHatCycleFamily
import Levine.FiveHatMergedRouting
import Levine.FiveHatReferences
import Levine.ProductPhysical
import Levine.Quotient.Descent
import Levine.Quotient.CensusForest
import Levine.Quotient.CensusCosets
import Levine.Quotient.Archive.Cover2
import Levine.Quotient.Archive.Cover3
import Levine.Quotient.Archive.Cover4
import Levine.Quotient.Archive.Cover5
import Levine.Quotient.Archive.Model
import Levine.Quotient.RankOne
import Levine.SevenPhysical
import Levine.SevenProductCases
import Levine.SevenProductFresh
import Levine.SevenProductSearch
import Levine.SevenProductRouting
import Levine.SevenProductCertificate
import Levine.SevenProductLinks
import Levine.MixedFamilies
import Levine.MixedTightRoutes
import Levine.TerminalCatalogue
import Levine.TriangleAgreement
import Levine.TriangleBalance
import Levine.TriangleBudget
import Levine.TriangleCosts
import Levine.TriangleEnclosures
import Levine.TriangleExterior
import Levine.TriangleInterpolation
import Levine.TriangleMargins
import Levine.TriangleRoster
import Levine.TriangleChartPrice
import Levine.TriangleBranch

/-! The sharp bound for two independent infinite stacks is the proposition
`Levine.UnrestrictedUpperBound`.  The theorem below identifies the finite
classification still required to prove it. -/

namespace Levine

/-- A proof of the finite family cover implies the `7/20` upper bound for
every pair of almost-everywhere measurable rules on independent fair stacks. -/
theorem unrestrictedUpperBound_of_familyCover (cover : HighFamilyCover) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover cover)

/-- The geometric classification may supply a listed triangle realization
on each high extension. Its analytic bounds are proved inside Lean. -/
theorem unrestrictedUpperBound_of_atlas (atlas : AtlasClassification) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_familyCover (highFamilyCover_of_atlas atlas)

/-- The remaining finite checks after eliminating all priced graphs and
all mixed placements involving a repeated triangle. -/
theorem unrestrictedUpperBound_of_checks (coverage : Classification.TerminalCoverage)
    (mixed : Classification.MixedSevenExclusion)
    (books : Classification.ProductPrices (fun k => 4≤k.val))
    (seven : Classification.ProductPrices (fun k => k=0))
    (five : Classification.FiveHatAverages) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_atlas (Classification.atlas_of_checks coverage mixed books seven five)

/-- The first four hypotheses can instead be supplied by tests on the
visible vertices. The graph test uses at most thirty hats, the mixed test
uses at most eighteen, and the product placements use at most thirty-eight. -/
theorem unrestrictedUpperBound_of_certificate_checks
    (graphs : VisibleCensus.FiniteGraphCheck)
    (mixedBooks : ∀ k : Fin 10, 4≤k.val → Mixed.PriceAll k)
    (books : CorePrices.PairChecks (fun k => 4≤k.val))
    (seven : CorePrices.PairChecks (fun k => k=0))
    (five : Classification.FiveHatAverages) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_checks (VisibleCensus.terminalCoverage_of_visible graphs)
    (Mixed.mixedSevenExclusion_of_books mixedBooks) (CorePrices.productPrices_of_checks books)
    (CorePrices.productPrices_of_checks seven) five

end Levine

#!/bin/sh
# Replay the independent tables one file at a time to limit peak memory.
set -eu
cd "$(dirname "$0")"
for file in Levine/TriangleBalance/*.lean Levine/Terminal/Group*.lean \
  Levine/TrianglePrices/Group*.lean Levine/AnchorPrices/Row*.lean \
  Levine/FiveHatPairedFirstPrices.lean Levine/FiveHatPairedSecondPrices.lean \
  Levine/CoreGeometry.lean Levine/SevenProductCases.lean Levine/SevenProductRouteTable.lean \
  Levine/FiveHatOldBlocks/Group*.lean Levine/FiveHatJointBlocks/Group*.lean \
  Levine/FiveHatThirdBlocks/Group*.lean Levine/FiveHatThirdJointBlocks/Group*.lean \
  Levine/Quotient/Archive/Checks/maps_*.lean Levine/Quotient/Archive/Checks/rows[1-7]_*.lean \
  Levine/Quotient/Archive/Maps*.lean Levine/Quotient/Archive/Rows[1-7]*.lean \
  Levine/Quotient/Archive/Layer[1-7].lean \
  Levine/CoreTables/Core[0-3].lean Levine/MixedCertificates/K[1-3]G*.lean \
  Levine/MixedCertificates/Frames[1-3].lean Levine/MixedCertificates/Book[456789]Part*.lean \
  Levine/MixedCertificates/Book[456789]Normal*.lean Levine/SevenProductPrices/Data*.lean \
  Levine/BookSingles/Axis*Book*.lean Levine/BookJoint/Axis*.lean \
  Levine/BookPairLossChecks/*.lean Levine/BookPairLossRouting/Part*.lean \
  Levine/BookPairInteger/*.lean Levine/BookPairPriceArithmetic/*.lean \
  Levine/BookPairPriceChecks/*.lean Levine/BookPairShapeChecks/*.lean \
  Levine/SevenProductPrices/Check*.lean Levine/FourTableChecks/Group*.lean \
  Levine/RankEightDoubledTransform.lean Levine/RankEightTetrahedronTransform.lean \
  Levine/RankEightDoubledBounds.lean Levine/RankEightTetrahedronBounds.lean \
  Levine/GradientBracketData/Columns.lean Levine/RankSixMass.lean \
  Levine/PhysicalPlaneArchive.lean Levine/LowTerminal.lean Levine/UpperScreened.lean \
  Levine/RawPhysical/Rows*.lean Levine/FourSeedChecks/Group*.lean \
  Levine/LowUnsignedMoveChecks/Part*.lean Levine/LowUnsignedMoveTail/*.lean \
  Levine/LowSignedSheets/Part*.lean Levine/LowStarRows/Chart*.lean \
  Levine/LowUnsignedBudgetChecks/Part*.lean Levine/LowSignedRows/Part*.lean \
  Levine/RankFiveMass.lean Levine/SmallCutWeightTable.lean \
  Levine/MarkedCutChecks/Range*.lean Levine/SingleCutMatrix4.lean \
  Levine/RankThreeSingleMatrix.lean Levine/RankThreeSingleChecks/Range*.lean \
  Levine/RankFourMarkedData/Range*.lean Levine/RankFourMarkedData/All.lean \
  Levine/BookJoint/PackedTable*.lean Levine/BookJoint/PackedRight*.lean \
  Levine/BookPairProgress/EndpointGroup*.lean \
  Levine/BookPairProgress/ResidualTree*.lean Levine/BookPairProgress/ResidualEndpoint*.lean \
  Levine/BookPriceWindows/Row*.lean \
  Levine/BookPairProgress/ResidualArithmetic*.lean Levine/BookPairProgress/ResidualSupport*.lean \
  Levine/ResidualTransfers/Data*.lean Levine/ResidualTransfers/Tree*.lean \
  Levine/ResidualTransfers/Check*.lean Levine/ResidualTransfers/Row*.lean \
  Levine/RankFiveSigned/Cuts*.lean Levine/RankFiveSigned/ExtraCuts*.lean \
  Levine/RankFiveSigned/Terminals*.lean Levine/RankFiveSigned/Priced*.lean \
  Levine/RankFiveSigned/Leaf[0-9]*.lean \
  Levine/RankThreeMass26Prices/Part*.lean \
  Levine/SingleCutMatrix5.lean Levine/RankFourDoubleMarkedBounds.lean \
  Levine/RankFiveDoubleMarkedBounds.lean \
  Levine/RankSevenData/*.lean Levine/SmallCutData/*.lean Levine/WeightedStarData/*.lean
do
  [ -f "$file" ] || continue
  lake build "$file"
done
lake build

#!/bin/sh
# Replay the independent tables one file at a time to limit peak memory.
set -eu
cd "$(dirname "$0")"
for file in Levine/TriangleBalance/*.lean Levine/Terminal/Group*.lean \
  Levine/TrianglePrices/Group*.lean Levine/AnchorPrices/Row*.lean \
  Levine/FiveHatPairedFirstPrices.lean Levine/FiveHatPairedSecondPrices.lean \
  Levine/CoreGeometry.lean Levine/SevenProductCases.lean Levine/SevenProductRouteTable.lean \
  Levine/FiveHatOldBlocks/Group*.lean Levine/FiveHatJointBlocks/Group*.lean \
  Levine/Quotient/Archive/Maps*.lean Levine/Quotient/Archive/Rows1*.lean \
  Levine/Quotient/Archive/Layer[1-7].lean \
  Levine/CoreTables/Core[0-3].lean Levine/MixedCertificates/K[1-3]G*.lean \
  Levine/MixedCertificates/Frames[1-3].lean Levine/MixedCertificates/Book4Part*.lean \
  Levine/MixedCertificates/Book4Normal*.lean
do
  [ -f "$file" ] || continue
  lake build "$file"
done
lake build

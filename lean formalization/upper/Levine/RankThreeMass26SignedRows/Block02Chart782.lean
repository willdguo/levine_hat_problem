import Levine.RankThreeMass26SignedRows.Block02Chart782Price
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup000
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup001
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup002
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup003
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup004
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup005
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup006
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup007
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup008
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup009
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup010
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup011
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup012
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup013
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup014
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup015
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup016
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup017
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup018
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup019
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup020
import Levine.RankThreeMass26SignedRows.Block02Chart782cellGroup021

namespace Levine.RankThreeMass26Signed

def circuitBlock2Chart782 : Verified := ⟨Split782.receipt, by
  apply test_of_parts
  · exact Split782.price_ok
  · change (Split782.cellGroup000 ++ Split782.cellGroup001 ++ Split782.cellGroup002 ++ Split782.cellGroup003 ++ Split782.cellGroup004 ++ Split782.cellGroup005 ++ Split782.cellGroup006 ++ Split782.cellGroup007 ++ Split782.cellGroup008 ++ Split782.cellGroup009 ++ Split782.cellGroup010 ++ Split782.cellGroup011 ++ Split782.cellGroup012 ++ Split782.cellGroup013 ++ Split782.cellGroup014 ++ Split782.cellGroup015 ++ Split782.cellGroup016 ++ Split782.cellGroup017 ++ Split782.cellGroup018 ++ Split782.cellGroup019 ++ Split782.cellGroup020 ++ Split782.cellGroup021).all (cellPart Split782.receipt) = true
    simp only [List.all_append, Split782.cellGroup000_ok, Split782.cellGroup001_ok, Split782.cellGroup002_ok, Split782.cellGroup003_ok, Split782.cellGroup004_ok, Split782.cellGroup005_ok, Split782.cellGroup006_ok, Split782.cellGroup007_ok, Split782.cellGroup008_ok, Split782.cellGroup009_ok, Split782.cellGroup010_ok, Split782.cellGroup011_ok, Split782.cellGroup012_ok, Split782.cellGroup013_ok, Split782.cellGroup014_ok, Split782.cellGroup015_ok, Split782.cellGroup016_ok, Split782.cellGroup017_ok, Split782.cellGroup018_ok, Split782.cellGroup019_ok, Split782.cellGroup020_ok, Split782.cellGroup021_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed

import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8131_01

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0896 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,0,7),(3,0,3)],[0,4,5,6,7],640745472⟩

theorem verified8131_0896 : state8131_0896.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0896 (by kernel_check_true)

def state8131_0897 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,0,7),(3,0,4)],[0,4,5,6,7],599261184⟩

theorem verified8131_0897 : state8131_0897.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0897 (by kernel_check_true)

def state8131_0898 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,0,7),(3,0,9)],[0,4,5,6,7],594444288⟩

theorem verified8131_0898 : state8131_0898.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0898 (by kernel_check_true)

def state8131_0899 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,0,8),(3,0,3)],[0,4,5,6,7],637796352⟩

theorem verified8131_0899 : state8131_0899.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0899 (by kernel_check_true)

def state8131_0900 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,0,8),(3,0,9)],[0,4,5,6,7],591101952⟩

theorem verified8131_0900 : state8131_0900.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0900 (by kernel_check_true)

def state8131_0901 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,0,8),(3,0,4)],[0,4,5,6,7],597393408⟩

theorem verified8131_0901 : state8131_0901.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0901 (by kernel_check_true)

def state8131_0902 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,5)],[0,3,4,5,6,7],419561472⟩

private def saved8131_0902 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0892 verified8131_0892 (
    PriceSearch.Saved.insert state8131_0893 verified8131_0893 (
    PriceSearch.Saved.insert state8131_0894 verified8131_0894 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_0902 : state8131_0902.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0902 state8131_0902 (by kernel_check_true)

def state8131_0903 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,7)],[0,3,4,5,6,7],415629312⟩

private def saved8131_0903 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0896 verified8131_0896 (
    PriceSearch.Saved.insert state8131_0897 verified8131_0897 (
    PriceSearch.Saved.insert state8131_0898 verified8131_0898 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_0903 : state8131_0903.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0903 state8131_0903 (by kernel_check_true)

def state8131_0904 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,2)],[0,3,4,5,6,7],461832192⟩

private def saved8131_0904 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0867 verified8131_0867 (
    PriceSearch.Saved.insert state8131_0868 verified8131_0868 (
    PriceSearch.Saved.insert state8131_0869 verified8131_0869 (
    PriceSearch.Saved.insert state8131_0870 verified8131_0870 (
    PriceSearch.Saved.insert state8131_0871 verified8131_0871 (
    PriceSearch.Saved.insert state8131_0872 verified8131_0872 (
    PriceSearch.Saved.insert state8131_0873 verified8131_0873 (
    PriceSearch.Saved.insert state8131_0874 verified8131_0874 (
    PriceSearch.Saved.insert state8131_0875 verified8131_0875 (
    PriceSearch.Saved.insert state8131_0876 verified8131_0876 (
    PriceSearch.Saved.insert state8131_0877 verified8131_0877 (
    PriceSearch.Saved.insert state8131_0878 verified8131_0878 (
    PriceSearch.Saved.insert state8131_0879 verified8131_0879 (
    PriceSearch.Saved.insert state8131_0880 verified8131_0880 (
    PriceSearch.Saved.insert state8131_0881 verified8131_0881 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))

theorem verified8131_0904 : state8131_0904.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0904 state8131_0904 (by kernel_check_true)

def state8131_0905 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,4)],[0,3,4,5,6,7],415629312⟩

private def saved8131_0905 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0889 verified8131_0889 (
    PriceSearch.Saved.insert state8131_0890 verified8131_0890 (
    PriceSearch.Saved.insert state8131_0891 verified8131_0891 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_0905 : state8131_0905.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0905 state8131_0905 (by kernel_check_true)

def state8131_0906 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,0,9)],[0,3,4,5,6,7],414646272⟩

private def saved8131_0906 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0882 verified8131_0882 (
    PriceSearch.Saved.insert state8131_0883 verified8131_0883 (
    PriceSearch.Saved.insert state8131_0884 verified8131_0884 (
    PriceSearch.Saved.insert state8131_0885 verified8131_0885 (
    PriceSearch.Saved.insert state8131_0886 verified8131_0886 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_0906 : state8131_0906.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0906 state8131_0906 (by kernel_check_true)

def state8131_0907 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,8)],[0,3,4,5,6,7],413663232⟩

private def saved8131_0907 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0899 verified8131_0899 (
    PriceSearch.Saved.insert state8131_0900 verified8131_0900 (
    PriceSearch.Saved.insert state8131_0901 verified8131_0901 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_0907 : state8131_0907.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0907 state8131_0907 (by kernel_check_true)

def state8131_0908 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,6)],[0,3,4,5,6,7],407764992⟩

private def saved8131_0908 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0895 verified8131_0895 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_0908 : state8131_0908.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0908 state8131_0908 (by kernel_check_true)

def state8131_0909 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,3)],[0,3,4,5,6,7],392036352⟩

private def saved8131_0909 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0888 verified8131_0888 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_0909 : state8131_0909.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0909 state8131_0909 (by kernel_check_true)

def state8131_0910 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,0,1)],[0,3,4,5,6,7],408748032⟩

private def saved8131_0910 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0887 verified8131_0887 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_0910 : state8131_0910.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0910 state8131_0910 (by kernel_check_true)

def state8131_0911 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,2)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_0911 : state8131_0911.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0911 (by kernel_check_true)

def state8131_0912 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,3,2)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_0912 : state8131_0912.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0912 (by kernel_check_true)

def state8131_0913 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,2)],[0,3,4,5,6,7],357629952⟩

theorem verified8131_0913 : state8131_0913.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0913 (by kernel_check_true)

def state8131_0914 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,2)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_0914 : state8131_0914.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0914 (by kernel_check_true)

def state8131_0915 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,2)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_0915 : state8131_0915.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0915 (by kernel_check_true)

def state8131_0916 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,2)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_0916 : state8131_0916.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0916 (by kernel_check_true)

def state8131_0917 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,6,2)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_0917 : state8131_0917.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0917 (by kernel_check_true)

def state8131_0918 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,8,2)],[0,3,4,5,6,7],341901312⟩

theorem verified8131_0918 : state8131_0918.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0918 (by kernel_check_true)

def state8131_0919 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,3,5)],[0,3,4,5,6,7],317325312⟩

theorem verified8131_0919 : state8131_0919.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0919 (by kernel_check_true)

def state8131_0920 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,3,4)],[0,3,4,5,6,7],313393152⟩

theorem verified8131_0920 : state8131_0920.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0920 (by kernel_check_true)

def state8131_0921 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,3,9)],[0,3,4,5,6,7],311427072⟩

theorem verified8131_0921 : state8131_0921.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0921 (by kernel_check_true)

def state8131_0922 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,5)],[0,3,4,5,6,7],303562752⟩

theorem verified8131_0922 : state8131_0922.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0922 (by kernel_check_true)

def state8131_0923 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,7)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_0923 : state8131_0923.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0923 (by kernel_check_true)

def state8131_0924 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,3,6)],[0,3,4,5,6,7],310444032⟩

theorem verified8131_0924 : state8131_0924.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0924 (by kernel_check_true)

def state8131_0925 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,3,7)],[0,3,4,5,6,7],306511872⟩

theorem verified8131_0925 : state8131_0925.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0925 (by kernel_check_true)

def state8131_0926 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,1,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8131_0926 : state8131_0926.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0926 (by kernel_check_true)

def state8131_0927 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,3,1)],[0,3,4,5,6,7],312410112⟩

theorem verified8131_0927 : state8131_0927.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0927 (by kernel_check_true)

def state8131_0928 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,5)],[0,3,4,5,6,7],305528832⟩

theorem verified8131_0928 : state8131_0928.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0928 (by kernel_check_true)

def state8131_0929 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,4)],[0,3,4,5,6,7],299630592⟩

theorem verified8131_0929 : state8131_0929.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0929 (by kernel_check_true)

def state8131_0930 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,8)],[0,3,4,5,6,7],296681472⟩

theorem verified8131_0930 : state8131_0930.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0930 (by kernel_check_true)

def state8131_0931 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,3,8)],[0,3,4,5,6,7],306511872⟩

theorem verified8131_0931 : state8131_0931.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0931 (by kernel_check_true)

def state8131_0932 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,5)],[0,3,4,5,6,7],309460992⟩

theorem verified8131_0932 : state8131_0932.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0932 (by kernel_check_true)

def state8131_0933 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,6)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_0933 : state8131_0933.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0933 (by kernel_check_true)

def state8131_0934 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(2,9,10)],[0,3,4,5,6,7],294961152⟩

theorem verified8131_0934 : state8131_0934.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0934 (by kernel_check_true)

def state8131_0935 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,6,5)],[0,3,4,5,6,7],303562752⟩

theorem verified8131_0935 : state8131_0935.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0935 (by kernel_check_true)

def state8131_0936 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,4,9)],[0,3,4,5,6,7],291274752⟩

theorem verified8131_0936 : state8131_0936.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0936 (by kernel_check_true)

def state8131_0937 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,5,9)],[0,3,4,5,6,7],284393472⟩

theorem verified8131_0937 : state8131_0937.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0937 (by kernel_check_true)

def state8131_0938 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,6,9)],[0,3,4,5,6,7],294715392⟩

theorem verified8131_0938 : state8131_0938.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0938 (by kernel_check_true)

def state8131_0939 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,7,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8131_0939 : state8131_0939.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0939 (by kernel_check_true)

def state8131_0940 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,8)],[0,3,4,5,6,7],296189952⟩

theorem verified8131_0940 : state8131_0940.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0940 (by kernel_check_true)

def state8131_0941 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,8,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_0941 : state8131_0941.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0941 (by kernel_check_true)

def state8131_0942 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,1)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_0942 : state8131_0942.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0942 (by kernel_check_true)

def state8131_0943 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,3)],[0,3,4,5,6,7],278495232⟩

theorem verified8131_0943 : state8131_0943.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0943 (by kernel_check_true)

def state8131_0944 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,4)],[0,3,4,5,6,7],298647552⟩

theorem verified8131_0944 : state8131_0944.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0944 (by kernel_check_true)

def state8131_0945 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,6)],[0,3,4,5,6,7],295206912⟩

theorem verified8131_0945 : state8131_0945.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0945 (by kernel_check_true)

def state8131_0946 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,7)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_0946 : state8131_0946.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0946 (by kernel_check_true)

def state8131_0947 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,5)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_0947 : state8131_0947.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0947 (by kernel_check_true)

def state8131_0948 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,3)],[0,3,4,5,6,7],281935872⟩

theorem verified8131_0948 : state8131_0948.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0948 (by kernel_check_true)

def state8131_0949 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,6)],[0,3,4,5,6,7],292749312⟩

theorem verified8131_0949 : state8131_0949.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0949 (by kernel_check_true)

def state8131_0950 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,7)],[0,3,4,5,6,7],285868032⟩

theorem verified8131_0950 : state8131_0950.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0950 (by kernel_check_true)

def state8131_0951 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,6,4)],[0,3,4,5,6,7],299630592⟩

theorem verified8131_0951 : state8131_0951.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0951 (by kernel_check_true)

def state8131_0952 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,1)],[0,3,4,5,6,7],289800192⟩

theorem verified8131_0952 : state8131_0952.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0952 (by kernel_check_true)

def state8131_0953 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,3)],[0,3,4,5,6,7],273088512⟩

theorem verified8131_0953 : state8131_0953.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0953 (by kernel_check_true)

def state8131_0954 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,4,7)],[0,3,4,5,6,7],289800192⟩

theorem verified8131_0954 : state8131_0954.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0954 (by kernel_check_true)

def state8131_0955 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,1)],[0,3,4,5,6,7],279969792⟩

theorem verified8131_0955 : state8131_0955.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0955 (by kernel_check_true)

def state8131_0956 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,3)],[0,3,4,5,6,7],263258112⟩

theorem verified8131_0956 : state8131_0956.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0956 (by kernel_check_true)

def state8131_0957 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,4)],[0,3,4,5,6,7],279969792⟩

theorem verified8131_0957 : state8131_0957.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0957 (by kernel_check_true)

def state8131_0958 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,5,6)],[0,3,4,5,6,7],282918912⟩

theorem verified8131_0958 : state8131_0958.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0958 (by kernel_check_true)

def state8131_0959 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,0,2),(3,0,3),(4,0,4)],[0,5,6,7],906166272⟩

theorem verified8131_0959 : state8131_0959.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0959 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0960 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(2,0,2),(3,0,3),(4,0,9)],[0,5,6,7],854556672⟩

theorem verified8131_0960 : state8131_0960.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0960 (by kernel_check_true)

def state8131_0961 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,0,2),(3,0,3),(4,0,2)],[0,5,6,7],850132992⟩

theorem verified8131_0961 : state8131_0961.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0961 (by kernel_check_true)

def state8131_0962 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,0,2),(3,0,3),(4,0,3)],[0,5,6,7],846200832⟩

theorem verified8131_0962 : state8131_0962.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0962 (by kernel_check_true)

def state8131_0963 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,7),(2,0,2),(3,0,3),(4,0,6)],[0,5,6,7],839319552⟩

theorem verified8131_0963 : state8131_0963.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0963 (by kernel_check_true)

def state8131_0964 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,3)],[0,4,5,6,7],682033152⟩

private def saved8131_0964 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0959 verified8131_0959 (
    PriceSearch.Saved.insert state8131_0960 verified8131_0960 (
    PriceSearch.Saved.insert state8131_0961 verified8131_0961 (
    PriceSearch.Saved.insert state8131_0962 verified8131_0962 (
    PriceSearch.Saved.insert state8131_0963 verified8131_0963 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_0964 : state8131_0964.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0964 state8131_0964 (by kernel_check_true)

def state8131_0965 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,2),(3,0,9)],[0,4,5,6,7],638779392⟩

theorem verified8131_0965 : state8131_0965.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0965 (by kernel_check_true)

def state8131_0966 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,5)],[0,4,5,6,7],643694592⟩

theorem verified8131_0966 : state8131_0966.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0966 (by kernel_check_true)

def state8131_0967 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,4)],[0,4,5,6,7],640745472⟩

theorem verified8131_0967 : state8131_0967.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0967 (by kernel_check_true)

def state8131_0968 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,8)],[0,4,5,6,7],637796352⟩

theorem verified8131_0968 : state8131_0968.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0968 (by kernel_check_true)

def state8131_0969 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,6)],[0,4,5,6,7],640745472⟩

theorem verified8131_0969 : state8131_0969.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0969 (by kernel_check_true)

def state8131_0970 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,1)],[0,4,5,6,7],620101632⟩

theorem verified8131_0970 : state8131_0970.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0970 (by kernel_check_true)

def state8131_0971 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,7)],[0,4,5,6,7],624033792⟩

theorem verified8131_0971 : state8131_0971.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0971 (by kernel_check_true)

def state8131_0972 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,2)],[0,4,5,6,7],603389952⟩

theorem verified8131_0972 : state8131_0972.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0972 (by kernel_check_true)

def state8131_0973 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,1,3)],[0,4,5,6,7],590610432⟩

theorem verified8131_0973 : state8131_0973.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0973 (by kernel_check_true)

def state8131_0974 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,2),(3,9,3)],[0,4,5,6,7],583237632⟩

theorem verified8131_0974 : state8131_0974.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0974 (by kernel_check_true)

def state8131_0975 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,2,3)],[0,4,5,6,7],585695232⟩

theorem verified8131_0975 : state8131_0975.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0975 (by kernel_check_true)

def state8131_0976 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,4,3)],[0,4,5,6,7],580780032⟩

theorem verified8131_0976 : state8131_0976.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0976 (by kernel_check_true)

def state8131_0977 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,5,3)],[0,4,5,6,7],567017472⟩

theorem verified8131_0977 : state8131_0977.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0977 (by kernel_check_true)

def state8131_0978 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,6,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0978 : state8131_0978.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0978 (by kernel_check_true)

def state8131_0979 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,9),(3,0,3)],[0,4,5,6,7],638779392⟩

theorem verified8131_0979 : state8131_0979.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0979 (by kernel_check_true)

def state8131_0980 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,9),(3,0,6)],[0,4,5,6,7],594444288⟩

theorem verified8131_0980 : state8131_0980.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0980 (by kernel_check_true)

def state8131_0981 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(2,0,9),(3,0,10)],[0,4,5,6,7],590856192⟩

theorem verified8131_0981 : state8131_0981.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0981 (by kernel_check_true)

def state8131_0982 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,9),(3,0,5)],[0,4,5,6,7],598376448⟩

theorem verified8131_0982 : state8131_0982.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0982 (by kernel_check_true)

def state8131_0983 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,9),(3,0,4)],[0,4,5,6,7],594444288⟩

theorem verified8131_0983 : state8131_0983.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0983 (by kernel_check_true)

def state8131_0984 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,1),(3,0,3)],[0,4,5,6,7],620101632⟩

theorem verified8131_0984 : state8131_0984.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0984 (by kernel_check_true)

def state8131_0985 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,3),(3,0,3)],[0,4,5,6,7],603389952⟩

theorem verified8131_0985 : state8131_0985.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0985 (by kernel_check_true)

def state8131_0986 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,4),(3,0,3)],[0,4,5,6,7],643694592⟩

theorem verified8131_0986 : state8131_0986.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0986 (by kernel_check_true)

def state8131_0987 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,4),(3,0,5)],[0,4,5,6,7],607125504⟩

theorem verified8131_0987 : state8131_0987.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0987 (by kernel_check_true)

def state8131_0988 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,4),(3,0,6)],[0,4,5,6,7],599261184⟩

theorem verified8131_0988 : state8131_0988.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0988 (by kernel_check_true)

def state8131_0989 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,4),(3,0,9)],[0,4,5,6,7],598376448⟩

theorem verified8131_0989 : state8131_0989.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0989 (by kernel_check_true)

def state8131_0990 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,5),(3,0,3)],[0,4,5,6,7],640745472⟩

theorem verified8131_0990 : state8131_0990.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0990 (by kernel_check_true)

def state8131_0991 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,5),(3,0,4)],[0,4,5,6,7],599261184⟩

theorem verified8131_0991 : state8131_0991.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0991 (by kernel_check_true)

def state8131_0992 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,5),(3,0,9)],[0,4,5,6,7],594444288⟩

theorem verified8131_0992 : state8131_0992.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0992 (by kernel_check_true)

def state8131_0993 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,6),(3,0,3)],[0,4,5,6,7],640745472⟩

theorem verified8131_0993 : state8131_0993.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0993 (by kernel_check_true)

def state8131_0994 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,6),(3,0,9)],[0,4,5,6,7],594444288⟩

theorem verified8131_0994 : state8131_0994.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0994 (by kernel_check_true)

def state8131_0995 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,7),(3,0,3)],[0,4,5,6,7],624033792⟩

theorem verified8131_0995 : state8131_0995.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0995 (by kernel_check_true)

def state8131_0996 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,8),(3,0,3)],[0,4,5,6,7],637796352⟩

theorem verified8131_0996 : state8131_0996.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0996 (by kernel_check_true)

def state8131_0997 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(2,0,8),(3,0,9)],[0,4,5,6,7],591101952⟩

theorem verified8131_0997 : state8131_0997.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0997 (by kernel_check_true)

def state8131_0998 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(2,0,8),(3,0,5)],[0,4,5,6,7],597393408⟩

theorem verified8131_0998 : state8131_0998.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0998 (by kernel_check_true)

def state8131_0999 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,6)],[0,3,4,5,6,7],415629312⟩

private def saved8131_0999 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0993 verified8131_0993 (
    PriceSearch.Saved.insert state8131_0994 verified8131_0994 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_0999 : state8131_0999.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0999 state8131_0999 (by kernel_check_true)

def state8131_1000 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,5)],[0,3,4,5,6,7],415629312⟩

private def saved8131_1000 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0990 verified8131_0990 (
    PriceSearch.Saved.insert state8131_0991 verified8131_0991 (
    PriceSearch.Saved.insert state8131_0992 verified8131_0992 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_1000 : state8131_1000.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1000 state8131_1000 (by kernel_check_true)

def state8131_1001 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,2)],[0,3,4,5,6,7],461832192⟩

private def saved8131_1001 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0964 verified8131_0964 (
    PriceSearch.Saved.insert state8131_0965 verified8131_0965 (
    PriceSearch.Saved.insert state8131_0966 verified8131_0966 (
    PriceSearch.Saved.insert state8131_0967 verified8131_0967 (
    PriceSearch.Saved.insert state8131_0968 verified8131_0968 (
    PriceSearch.Saved.insert state8131_0969 verified8131_0969 (
    PriceSearch.Saved.insert state8131_0970 verified8131_0970 (
    PriceSearch.Saved.insert state8131_0971 verified8131_0971 (
    PriceSearch.Saved.insert state8131_0972 verified8131_0972 (
    PriceSearch.Saved.insert state8131_0973 verified8131_0973 (
    PriceSearch.Saved.insert state8131_0974 verified8131_0974 (
    PriceSearch.Saved.insert state8131_0975 verified8131_0975 (
    PriceSearch.Saved.insert state8131_0976 verified8131_0976 (
    PriceSearch.Saved.insert state8131_0977 verified8131_0977 (
    PriceSearch.Saved.insert state8131_0978 verified8131_0978 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))

theorem verified8131_1001 : state8131_1001.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1001 state8131_1001 (by kernel_check_true)

def state8131_1002 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,0,9)],[0,3,4,5,6,7],414646272⟩

private def saved8131_1002 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0979 verified8131_0979 (
    PriceSearch.Saved.insert state8131_0980 verified8131_0980 (
    PriceSearch.Saved.insert state8131_0981 verified8131_0981 (
    PriceSearch.Saved.insert state8131_0982 verified8131_0982 (
    PriceSearch.Saved.insert state8131_0983 verified8131_0983 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_1002 : state8131_1002.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1002 state8131_1002 (by kernel_check_true)

def state8131_1003 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,8)],[0,3,4,5,6,7],413663232⟩

private def saved8131_1003 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0996 verified8131_0996 (
    PriceSearch.Saved.insert state8131_0997 verified8131_0997 (
    PriceSearch.Saved.insert state8131_0998 verified8131_0998 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_1003 : state8131_1003.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1003 state8131_1003 (by kernel_check_true)

def state8131_1004 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,4)],[0,3,4,5,6,7],419561472⟩

private def saved8131_1004 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0986 verified8131_0986 (
    PriceSearch.Saved.insert state8131_0987 verified8131_0987 (
    PriceSearch.Saved.insert state8131_0988 verified8131_0988 (
    PriceSearch.Saved.insert state8131_0989 verified8131_0989 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))

theorem verified8131_1004 : state8131_1004.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1004 state8131_1004 (by kernel_check_true)

def state8131_1005 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,7)],[0,3,4,5,6,7],407764992⟩

private def saved8131_1005 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0995 verified8131_0995 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1005 : state8131_1005.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1005 state8131_1005 (by kernel_check_true)

def state8131_1006 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,3)],[0,3,4,5,6,7],392036352⟩

private def saved8131_1006 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0985 verified8131_0985 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1006 : state8131_1006.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1006 state8131_1006 (by kernel_check_true)

def state8131_1007 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,0,1)],[0,3,4,5,6,7],408748032⟩

private def saved8131_1007 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0984 verified8131_0984 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1007 : state8131_1007.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1007 state8131_1007 (by kernel_check_true)

def state8131_1008 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,2)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1008 : state8131_1008.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1008 (by kernel_check_true)

def state8131_1009 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,3,2)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1009 : state8131_1009.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1009 (by kernel_check_true)

def state8131_1010 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,2)],[0,3,4,5,6,7],357629952⟩

theorem verified8131_1010 : state8131_1010.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1010 (by kernel_check_true)

def state8131_1011 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,6,2)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1011 : state8131_1011.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1011 (by kernel_check_true)

def state8131_1012 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,2)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1012 : state8131_1012.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1012 (by kernel_check_true)

def state8131_1013 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,2)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_1013 : state8131_1013.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1013 (by kernel_check_true)

def state8131_1014 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,2)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_1014 : state8131_1014.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1014 (by kernel_check_true)

def state8131_1015 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,8,2)],[0,3,4,5,6,7],341901312⟩

theorem verified8131_1015 : state8131_1015.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1015 (by kernel_check_true)

def state8131_1016 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,3,4)],[0,3,4,5,6,7],317325312⟩

theorem verified8131_1016 : state8131_1016.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1016 (by kernel_check_true)

def state8131_1017 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,3,5)],[0,3,4,5,6,7],313393152⟩

theorem verified8131_1017 : state8131_1017.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1017 (by kernel_check_true)

def state8131_1018 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,3,9)],[0,3,4,5,6,7],311427072⟩

theorem verified8131_1018 : state8131_1018.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1018 (by kernel_check_true)

def state8131_1019 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,4)],[0,3,4,5,6,7],303562752⟩

theorem verified8131_1019 : state8131_1019.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1019 (by kernel_check_true)

def state8131_1020 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,6)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_1020 : state8131_1020.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1020 (by kernel_check_true)

def state8131_1021 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,3,7)],[0,3,4,5,6,7],310444032⟩

theorem verified8131_1021 : state8131_1021.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1021 (by kernel_check_true)

def state8131_1022 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,3,6)],[0,3,4,5,6,7],306511872⟩

theorem verified8131_1022 : state8131_1022.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1022 (by kernel_check_true)

def state8131_1023 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,1,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8131_1023 : state8131_1023.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1023 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_1024 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,3,1)],[0,3,4,5,6,7],312410112⟩

theorem verified8131_1024 : state8131_1024.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1024 (by kernel_check_true)

def state8131_1025 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,4)],[0,3,4,5,6,7],305528832⟩

theorem verified8131_1025 : state8131_1025.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1025 (by kernel_check_true)

def state8131_1026 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,5)],[0,3,4,5,6,7],299630592⟩

theorem verified8131_1026 : state8131_1026.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1026 (by kernel_check_true)

def state8131_1027 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,8)],[0,3,4,5,6,7],296681472⟩

theorem verified8131_1027 : state8131_1027.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1027 (by kernel_check_true)

def state8131_1028 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,3,8)],[0,3,4,5,6,7],306511872⟩

theorem verified8131_1028 : state8131_1028.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1028 (by kernel_check_true)

def state8131_1029 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,6,4)],[0,3,4,5,6,7],309460992⟩

theorem verified8131_1029 : state8131_1029.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1029 (by kernel_check_true)

def state8131_1030 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,7)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1030 : state8131_1030.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1030 (by kernel_check_true)

def state8131_1031 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(2,9,10)],[0,3,4,5,6,7],294961152⟩

theorem verified8131_1031 : state8131_1031.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1031 (by kernel_check_true)

def state8131_1032 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,4,9)],[0,3,4,5,6,7],284393472⟩

theorem verified8131_1032 : state8131_1032.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1032 (by kernel_check_true)

def state8131_1033 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,5,9)],[0,3,4,5,6,7],291274752⟩

theorem verified8131_1033 : state8131_1033.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1033 (by kernel_check_true)

def state8131_1034 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,6,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8131_1034 : state8131_1034.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1034 (by kernel_check_true)

def state8131_1035 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,7,9)],[0,3,4,5,6,7],294715392⟩

theorem verified8131_1035 : state8131_1035.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1035 (by kernel_check_true)

def state8131_1036 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,8)],[0,3,4,5,6,7],296189952⟩

theorem verified8131_1036 : state8131_1036.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1036 (by kernel_check_true)

def state8131_1037 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,8,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1037 : state8131_1037.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1037 (by kernel_check_true)

def state8131_1038 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,1)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1038 : state8131_1038.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1038 (by kernel_check_true)

def state8131_1039 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,3)],[0,3,4,5,6,7],278495232⟩

theorem verified8131_1039 : state8131_1039.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1039 (by kernel_check_true)

def state8131_1040 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,5)],[0,3,4,5,6,7],298647552⟩

theorem verified8131_1040 : state8131_1040.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1040 (by kernel_check_true)

def state8131_1041 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,6)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1041 : state8131_1041.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1041 (by kernel_check_true)

def state8131_1042 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(2,9,7)],[0,3,4,5,6,7],295206912⟩

theorem verified8131_1042 : state8131_1042.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1042 (by kernel_check_true)

def state8131_1043 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1043 : state8131_1043.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1043 (by kernel_check_true)

def state8131_1044 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,4)],[0,3,4,5,6,7],303562752⟩

theorem verified8131_1044 : state8131_1044.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1044 (by kernel_check_true)

def state8131_1045 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,1,3)],[0,3,4,5,6,7],281935872⟩

theorem verified8131_1045 : state8131_1045.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1045 (by kernel_check_true)

def state8131_1046 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,6)],[0,3,4,5,6,7],285868032⟩

theorem verified8131_1046 : state8131_1046.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1046 (by kernel_check_true)

def state8131_1047 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,7)],[0,3,4,5,6,7],292749312⟩

theorem verified8131_1047 : state8131_1047.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1047 (by kernel_check_true)

def state8131_1048 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,7,5)],[0,3,4,5,6,7],299630592⟩

theorem verified8131_1048 : state8131_1048.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1048 (by kernel_check_true)

def state8131_1049 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,1)],[0,3,4,5,6,7],279969792⟩

theorem verified8131_1049 : state8131_1049.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1049 (by kernel_check_true)

def state8131_1050 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,3)],[0,3,4,5,6,7],263258112⟩

theorem verified8131_1050 : state8131_1050.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1050 (by kernel_check_true)

def state8131_1051 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,5)],[0,3,4,5,6,7],279969792⟩

theorem verified8131_1051 : state8131_1051.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1051 (by kernel_check_true)

def state8131_1052 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,4,7)],[0,3,4,5,6,7],282918912⟩

theorem verified8131_1052 : state8131_1052.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1052 (by kernel_check_true)

def state8131_1053 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,1)],[0,3,4,5,6,7],289800192⟩

theorem verified8131_1053 : state8131_1053.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1053 (by kernel_check_true)

def state8131_1054 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,3)],[0,3,4,5,6,7],273088512⟩

theorem verified8131_1054 : state8131_1054.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1054 (by kernel_check_true)

def state8131_1055 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(2,5,6)],[0,3,4,5,6,7],289800192⟩

theorem verified8131_1055 : state8131_1055.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1055 (by kernel_check_true)

def state8131_1056 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,8),(2,0,2),(3,0,3),(4,0,4)],[0,5,6,7],902234112⟩

theorem verified8131_1056 : state8131_1056.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1056 (by kernel_check_true)

def state8131_1057 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(2,0,2),(3,0,3),(4,0,9)],[0,5,6,7],851116032⟩

theorem verified8131_1057 : state8131_1057.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1057 (by kernel_check_true)

def state8131_1058 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,8),(2,0,2),(3,0,3),(4,0,2)],[0,5,6,7],844234752⟩

theorem verified8131_1058 : state8131_1058.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1058 (by kernel_check_true)

def state8131_1059 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,8),(2,0,2),(3,0,3),(4,0,3)],[0,5,6,7],844234752⟩

theorem verified8131_1059 : state8131_1059.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1059 (by kernel_check_true)

def state8131_1060 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,3)],[0,4,5,6,7],678100992⟩

private def saved8131_1060 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1056 verified8131_1056 (
    PriceSearch.Saved.insert state8131_1057 verified8131_1057 (
    PriceSearch.Saved.insert state8131_1058 verified8131_1058 (
    PriceSearch.Saved.insert state8131_1059 verified8131_1059 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))

theorem verified8131_1060 : state8131_1060.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1060 state8131_1060 (by kernel_check_true)

def state8131_1061 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,2),(3,0,9)],[0,4,5,6,7],635338752⟩

theorem verified8131_1061 : state8131_1061.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1061 (by kernel_check_true)

def state8131_1062 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,4)],[0,4,5,6,7],637796352⟩

theorem verified8131_1062 : state8131_1062.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1062 (by kernel_check_true)

def state8131_1063 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,5)],[0,4,5,6,7],637796352⟩

theorem verified8131_1063 : state8131_1063.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1063 (by kernel_check_true)

def state8131_1064 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,6)],[0,4,5,6,7],637796352⟩

theorem verified8131_1064 : state8131_1064.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1064 (by kernel_check_true)

def state8131_1065 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,7)],[0,4,5,6,7],637796352⟩

theorem verified8131_1065 : state8131_1065.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1065 (by kernel_check_true)

def state8131_1066 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,1)],[0,4,5,6,7],616169472⟩

theorem verified8131_1066 : state8131_1066.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1066 (by kernel_check_true)

def state8131_1067 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,8)],[0,4,5,6,7],617152512⟩

theorem verified8131_1067 : state8131_1067.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1067 (by kernel_check_true)

def state8131_1068 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,2)],[0,4,5,6,7],601423872⟩

theorem verified8131_1068 : state8131_1068.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1068 (by kernel_check_true)

def state8131_1069 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,2),(3,9,3)],[0,4,5,6,7],582746112⟩

theorem verified8131_1069 : state8131_1069.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1069 (by kernel_check_true)

def state8131_1070 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,1,3)],[0,4,5,6,7],587661312⟩

theorem verified8131_1070 : state8131_1070.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1070 (by kernel_check_true)

def state8131_1071 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,2,3)],[0,4,5,6,7],585695232⟩

theorem verified8131_1071 : state8131_1071.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1071 (by kernel_check_true)

def state8131_1072 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,4,3)],[0,4,5,6,7],571932672⟩

theorem verified8131_1072 : state8131_1072.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1072 (by kernel_check_true)

def state8131_1073 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,5,3)],[0,4,5,6,7],571932672⟩

theorem verified8131_1073 : state8131_1073.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1073 (by kernel_check_true)

def state8131_1074 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,9),(3,0,3)],[0,4,5,6,7],635338752⟩

theorem verified8131_1074 : state8131_1074.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1074 (by kernel_check_true)

def state8131_1075 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,9),(3,0,5)],[0,4,5,6,7],591101952⟩

theorem verified8131_1075 : state8131_1075.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1075 (by kernel_check_true)

def state8131_1076 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,9),(3,0,4)],[0,4,5,6,7],591101952⟩

theorem verified8131_1076 : state8131_1076.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1076 (by kernel_check_true)

def state8131_1077 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,9),(3,0,6)],[0,4,5,6,7],591101952⟩

theorem verified8131_1077 : state8131_1077.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1077 (by kernel_check_true)

def state8131_1078 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,9),(3,0,7)],[0,4,5,6,7],591101952⟩

theorem verified8131_1078 : state8131_1078.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1078 (by kernel_check_true)

def state8131_1079 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,1),(3,0,3)],[0,4,5,6,7],616169472⟩

theorem verified8131_1079 : state8131_1079.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1079 (by kernel_check_true)

def state8131_1080 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,4),(3,0,3)],[0,4,5,6,7],637796352⟩

theorem verified8131_1080 : state8131_1080.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1080 (by kernel_check_true)

def state8131_1081 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,4),(3,0,5)],[0,4,5,6,7],597393408⟩

theorem verified8131_1081 : state8131_1081.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1081 (by kernel_check_true)

def state8131_1082 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,5),(3,0,3)],[0,4,5,6,7],637796352⟩

theorem verified8131_1082 : state8131_1082.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1082 (by kernel_check_true)

def state8131_1083 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,5),(3,0,9)],[0,4,5,6,7],591101952⟩

theorem verified8131_1083 : state8131_1083.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1083 (by kernel_check_true)

def state8131_1084 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,5),(3,0,4)],[0,4,5,6,7],597393408⟩

theorem verified8131_1084 : state8131_1084.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1084 (by kernel_check_true)

def state8131_1085 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,6),(3,0,3)],[0,4,5,6,7],637796352⟩

theorem verified8131_1085 : state8131_1085.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1085 (by kernel_check_true)

def state8131_1086 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,6),(3,0,9)],[0,4,5,6,7],591101952⟩

theorem verified8131_1086 : state8131_1086.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1086 (by kernel_check_true)

def state8131_1087 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,7),(3,0,3)],[0,4,5,6,7],637796352⟩

theorem verified8131_1087 : state8131_1087.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1087 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_1088 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,0,7),(3,0,9)],[0,4,5,6,7],591101952⟩

theorem verified8131_1088 : state8131_1088.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1088 (by kernel_check_true)

def state8131_1089 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,0,8),(3,0,3)],[0,4,5,6,7],617152512⟩

theorem verified8131_1089 : state8131_1089.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1089 (by kernel_check_true)

def state8131_1090 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,7)],[0,3,4,5,6,7],413663232⟩

private def saved8131_1090 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1087 verified8131_1087 (
    PriceSearch.Saved.insert state8131_1088 verified8131_1088 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_1090 : state8131_1090.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1090 state8131_1090 (by kernel_check_true)

def state8131_1091 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,2)],[0,3,4,5,6,7],459866112⟩

private def saved8131_1091 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1060 verified8131_1060 (
    PriceSearch.Saved.insert state8131_1061 verified8131_1061 (
    PriceSearch.Saved.insert state8131_1062 verified8131_1062 (
    PriceSearch.Saved.insert state8131_1063 verified8131_1063 (
    PriceSearch.Saved.insert state8131_1064 verified8131_1064 (
    PriceSearch.Saved.insert state8131_1065 verified8131_1065 (
    PriceSearch.Saved.insert state8131_1066 verified8131_1066 (
    PriceSearch.Saved.insert state8131_1067 verified8131_1067 (
    PriceSearch.Saved.insert state8131_1068 verified8131_1068 (
    PriceSearch.Saved.insert state8131_1069 verified8131_1069 (
    PriceSearch.Saved.insert state8131_1070 verified8131_1070 (
    PriceSearch.Saved.insert state8131_1071 verified8131_1071 (
    PriceSearch.Saved.insert state8131_1072 verified8131_1072 (
    PriceSearch.Saved.insert state8131_1073 verified8131_1073 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))))

theorem verified8131_1091 : state8131_1091.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1091 state8131_1091 (by kernel_check_true)

def state8131_1092 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,6)],[0,3,4,5,6,7],413663232⟩

private def saved8131_1092 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1085 verified8131_1085 (
    PriceSearch.Saved.insert state8131_1086 verified8131_1086 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_1092 : state8131_1092.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1092 state8131_1092 (by kernel_check_true)

def state8131_1093 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,0,9)],[0,3,4,5,6,7],412188672⟩

private def saved8131_1093 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1074 verified8131_1074 (
    PriceSearch.Saved.insert state8131_1075 verified8131_1075 (
    PriceSearch.Saved.insert state8131_1076 verified8131_1076 (
    PriceSearch.Saved.insert state8131_1077 verified8131_1077 (
    PriceSearch.Saved.insert state8131_1078 verified8131_1078 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_1093 : state8131_1093.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1093 state8131_1093 (by kernel_check_true)

def state8131_1094 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,4)],[0,3,4,5,6,7],413663232⟩

private def saved8131_1094 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1080 verified8131_1080 (
    PriceSearch.Saved.insert state8131_1081 verified8131_1081 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_1094 : state8131_1094.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1094 state8131_1094 (by kernel_check_true)

def state8131_1095 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,5)],[0,3,4,5,6,7],413663232⟩

private def saved8131_1095 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1082 verified8131_1082 (
    PriceSearch.Saved.insert state8131_1083 verified8131_1083 (
    PriceSearch.Saved.insert state8131_1084 verified8131_1084 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_1095 : state8131_1095.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1095 state8131_1095 (by kernel_check_true)

def state8131_1096 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,3)],[0,3,4,5,6,7],390070272⟩

theorem verified8131_1096 : state8131_1096.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1096 (by kernel_check_true)

def state8131_1097 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,8)],[0,3,4,5,6,7],402849792⟩

private def saved8131_1097 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1089 verified8131_1089 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1097 : state8131_1097.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1097 state8131_1097 (by kernel_check_true)

def state8131_1098 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,0,1)],[0,3,4,5,6,7],406781952⟩

private def saved8131_1098 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1079 verified8131_1079 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1098 : state8131_1098.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1098 state8131_1098 (by kernel_check_true)

def state8131_1099 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,3,2)],[0,3,4,5,6,7],356646912⟩

theorem verified8131_1099 : state8131_1099.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1099 (by kernel_check_true)

def state8131_1100 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,2)],[0,3,4,5,6,7],359104512⟩

theorem verified8131_1100 : state8131_1100.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1100 (by kernel_check_true)

def state8131_1101 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,2)],[0,3,4,5,6,7],351731712⟩

theorem verified8131_1101 : state8131_1101.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1101 (by kernel_check_true)

def state8131_1102 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,2)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1102 : state8131_1102.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1102 (by kernel_check_true)

def state8131_1103 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,2)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1103 : state8131_1103.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1103 (by kernel_check_true)

def state8131_1104 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,2)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1104 : state8131_1104.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1104 (by kernel_check_true)

def state8131_1105 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,2)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1105 : state8131_1105.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1105 (by kernel_check_true)

def state8131_1106 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,8,2)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_1106 : state8131_1106.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1106 (by kernel_check_true)

def state8131_1107 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,3,4)],[0,3,4,5,6,7],315359232⟩

theorem verified8131_1107 : state8131_1107.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1107 (by kernel_check_true)

def state8131_1108 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,3,5)],[0,3,4,5,6,7],315359232⟩

theorem verified8131_1108 : state8131_1108.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1108 (by kernel_check_true)

def state8131_1109 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,3,6)],[0,3,4,5,6,7],315359232⟩

theorem verified8131_1109 : state8131_1109.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1109 (by kernel_check_true)

def state8131_1110 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,3,7)],[0,3,4,5,6,7],315359232⟩

theorem verified8131_1110 : state8131_1110.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1110 (by kernel_check_true)

def state8131_1111 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,3,9)],[0,3,4,5,6,7],313884672⟩

theorem verified8131_1111 : state8131_1111.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1111 (by kernel_check_true)

def state8131_1112 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,3,8)],[0,3,4,5,6,7],306511872⟩

theorem verified8131_1112 : state8131_1112.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1112 (by kernel_check_true)

def state8131_1113 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,1,9)],[0,3,4,5,6,7],294715392⟩

theorem verified8131_1113 : state8131_1113.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1113 (by kernel_check_true)

def state8131_1114 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,3,1)],[0,3,4,5,6,7],319291392⟩

theorem verified8131_1114 : state8131_1114.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1114 (by kernel_check_true)

def state8131_1115 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,4)],[0,3,4,5,6,7],297664512⟩

theorem verified8131_1115 : state8131_1115.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1115 (by kernel_check_true)

def state8131_1116 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,5)],[0,3,4,5,6,7],297664512⟩

theorem verified8131_1116 : state8131_1116.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1116 (by kernel_check_true)

def state8131_1117 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,6)],[0,3,4,5,6,7],297664512⟩

theorem verified8131_1117 : state8131_1117.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1117 (by kernel_check_true)

def state8131_1118 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,7)],[0,3,4,5,6,7],297664512⟩

theorem verified8131_1118 : state8131_1118.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1118 (by kernel_check_true)

def state8131_1119 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(2,9,10)],[0,3,4,5,6,7],296927232⟩

theorem verified8131_1119 : state8131_1119.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1119 (by kernel_check_true)

def state8131_1120 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,4,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1120 : state8131_1120.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1120 (by kernel_check_true)

def state8131_1121 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,5,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1121 : state8131_1121.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1121 (by kernel_check_true)

def state8131_1122 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,6,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1122 : state8131_1122.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1122 (by kernel_check_true)

def state8131_1123 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,7,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8131_1123 : state8131_1123.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1123 (by kernel_check_true)

def state8131_1124 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,8)],[0,3,4,5,6,7],295206912⟩

theorem verified8131_1124 : state8131_1124.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1124 (by kernel_check_true)

def state8131_1125 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,8,9)],[0,3,4,5,6,7],298647552⟩

theorem verified8131_1125 : state8131_1125.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1125 (by kernel_check_true)

def state8131_1126 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,1)],[0,3,4,5,6,7],299139072⟩

theorem verified8131_1126 : state8131_1126.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1126 (by kernel_check_true)

def state8131_1127 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,3)],[0,3,4,5,6,7],279969792⟩

theorem verified8131_1127 : state8131_1127.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1127 (by kernel_check_true)

def state8131_1128 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,4)],[0,3,4,5,6,7],300122112⟩

theorem verified8131_1128 : state8131_1128.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1128 (by kernel_check_true)

def state8131_1129 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,5)],[0,3,4,5,6,7],300122112⟩

theorem verified8131_1129 : state8131_1129.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1129 (by kernel_check_true)

def state8131_1130 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,6)],[0,3,4,5,6,7],300122112⟩

theorem verified8131_1130 : state8131_1130.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1130 (by kernel_check_true)

def state8131_1131 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,9,7)],[0,3,4,5,6,7],300122112⟩

theorem verified8131_1131 : state8131_1131.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1131 (by kernel_check_true)

def state8131_1132 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,3)],[0,3,4,5,6,7],280952832⟩

theorem verified8131_1132 : state8131_1132.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1132 (by kernel_check_true)

def state8131_1133 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,6)],[0,3,4,5,6,7],301596672⟩

theorem verified8131_1133 : state8131_1133.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1133 (by kernel_check_true)

def state8131_1134 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,7)],[0,3,4,5,6,7],301596672⟩

theorem verified8131_1134 : state8131_1134.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1134 (by kernel_check_true)

def state8131_1135 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,4)],[0,3,4,5,6,7],301596672⟩

theorem verified8131_1135 : state8131_1135.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1135 (by kernel_check_true)

def state8131_1136 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,7,5)],[0,3,4,5,6,7],301596672⟩

theorem verified8131_1136 : state8131_1136.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1136 (by kernel_check_true)

def state8131_1137 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,1)],[0,3,4,5,6,7],295698432⟩

theorem verified8131_1137 : state8131_1137.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1137 (by kernel_check_true)

def state8131_1138 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,3)],[0,3,4,5,6,7],275054592⟩

theorem verified8131_1138 : state8131_1138.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1138 (by kernel_check_true)

def state8131_1139 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,5)],[0,3,4,5,6,7],288817152⟩

theorem verified8131_1139 : state8131_1139.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1139 (by kernel_check_true)

def state8131_1140 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,4,7)],[0,3,4,5,6,7],297664512⟩

theorem verified8131_1140 : state8131_1140.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1140 (by kernel_check_true)

def state8131_1141 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,1)],[0,3,4,5,6,7],295698432⟩

theorem verified8131_1141 : state8131_1141.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1141 (by kernel_check_true)

def state8131_1142 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,3)],[0,3,4,5,6,7],275054592⟩

theorem verified8131_1142 : state8131_1142.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1142 (by kernel_check_true)

def state8131_1143 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,4)],[0,3,4,5,6,7],288817152⟩

theorem verified8131_1143 : state8131_1143.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1143 (by kernel_check_true)

def state8131_1144 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,5,6)],[0,3,4,5,6,7],297664512⟩

theorem verified8131_1144 : state8131_1144.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1144 (by kernel_check_true)

def state8131_1145 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,1)],[0,3,4,5,6,7],295698432⟩

theorem verified8131_1145 : state8131_1145.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1145 (by kernel_check_true)

def state8131_1146 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,6,3)],[0,3,4,5,6,7],275054592⟩

theorem verified8131_1146 : state8131_1146.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1146 (by kernel_check_true)

def state8131_1147 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,1),(2,0,2),(3,0,3)],[0,4,5,6,7],635338752⟩

theorem verified8131_1147 : state8131_1147.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1147 (by kernel_check_true)

def state8131_1148 : PriceSearch.SearchPosition := ⟨5,11,[(1,9,1),(2,0,2),(3,0,10)],[0,4,5,6,7],584957952⟩

theorem verified8131_1148 : state8131_1148.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1148 (by kernel_check_true)

def state8131_1149 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,1),(2,0,2),(3,0,9)],[0,4,5,6,7],587169792⟩

theorem verified8131_1149 : state8131_1149.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1149 (by kernel_check_true)

def state8131_1150 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,1),(2,0,2),(3,0,4)],[0,4,5,6,7],583237632⟩

theorem verified8131_1150 : state8131_1150.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1150 (by kernel_check_true)

def state8131_1151 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,1),(2,0,2),(3,0,5)],[0,4,5,6,7],583237632⟩

theorem verified8131_1151 : state8131_1151.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1151 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_1152 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,1),(2,0,2),(3,0,6)],[0,4,5,6,7],583237632⟩

theorem verified8131_1152 : state8131_1152.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1152 (by kernel_check_true)

def state8131_1153 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,2)],[0,3,4,5,6,7],415629312⟩

private def saved8131_1153 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1147 verified8131_1147 (
    PriceSearch.Saved.insert state8131_1148 verified8131_1148 (
    PriceSearch.Saved.insert state8131_1149 verified8131_1149 (
    PriceSearch.Saved.insert state8131_1150 verified8131_1150 (
    PriceSearch.Saved.insert state8131_1151 verified8131_1151 (
    PriceSearch.Saved.insert state8131_1152 verified8131_1152 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))

theorem verified8131_1153 : state8131_1153.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1153 state8131_1153 (by kernel_check_true)

def state8131_1154 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,8)],[0,3,4,5,6,7],359104512⟩

theorem verified8131_1154 : state8131_1154.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1154 (by kernel_check_true)

def state8131_1155 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,1),(2,0,10)],[0,3,4,5,6,7],361316352⟩

theorem verified8131_1155 : state8131_1155.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1155 (by kernel_check_true)

def state8131_1156 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,4)],[0,3,4,5,6,7],357629952⟩

theorem verified8131_1156 : state8131_1156.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1156 (by kernel_check_true)

def state8131_1157 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,5)],[0,3,4,5,6,7],357629952⟩

theorem verified8131_1157 : state8131_1157.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1157 (by kernel_check_true)

def state8131_1158 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,6)],[0,3,4,5,6,7],357629952⟩

theorem verified8131_1158 : state8131_1158.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1158 (by kernel_check_true)

def state8131_1159 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,7)],[0,3,4,5,6,7],357629952⟩

theorem verified8131_1159 : state8131_1159.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1159 (by kernel_check_true)

def state8131_1160 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,9)],[0,3,4,5,6,7],356646912⟩

theorem verified8131_1160 : state8131_1160.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1160 (by kernel_check_true)

def state8131_1161 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,1)],[0,3,4,5,6,7],360087552⟩

theorem verified8131_1161 : state8131_1161.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1161 (by kernel_check_true)

def state8131_1162 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,0,3)],[0,3,4,5,6,7],352223232⟩

theorem verified8131_1162 : state8131_1162.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1162 (by kernel_check_true)

def state8131_1163 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,1),(2,10,2)],[0,3,4,5,6,7],321011712⟩

theorem verified8131_1163 : state8131_1163.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1163 (by kernel_check_true)

def state8131_1164 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,1,2)],[0,3,4,5,6,7],307986432⟩

theorem verified8131_1164 : state8131_1164.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1164 (by kernel_check_true)

def state8131_1165 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,3,2)],[0,3,4,5,6,7],314376192⟩

theorem verified8131_1165 : state8131_1165.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1165 (by kernel_check_true)

def state8131_1166 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,6,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1166 : state8131_1166.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1166 (by kernel_check_true)

def state8131_1167 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,9,2)],[0,3,4,5,6,7],326664192⟩

theorem verified8131_1167 : state8131_1167.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1167 (by kernel_check_true)

def state8131_1168 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,4,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1168 : state8131_1168.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1168 (by kernel_check_true)

def state8131_1169 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,7,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1169 : state8131_1169.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1169 (by kernel_check_true)

def state8131_1170 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,5,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1170 : state8131_1170.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1170 (by kernel_check_true)

def state8131_1171 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(2,8,2)],[0,3,4,5,6,7],309952512⟩

theorem verified8131_1171 : state8131_1171.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1171 (by kernel_check_true)

def state8131_1172 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,1),(2,3,10)],[0,3,4,5,6,7],258097152⟩

theorem verified8131_1172 : state8131_1172.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1172 (by kernel_check_true)

def state8131_1173 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,1),(2,9,10)],[0,3,4,5,6,7],263012352⟩

theorem verified8131_1173 : state8131_1173.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1173 (by kernel_check_true)

def state8131_1174 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,1),(2,10,1)],[0,3,4,5,6,7],260800512⟩

theorem verified8131_1174 : state8131_1174.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1174 (by kernel_check_true)

def state8131_1175 : PriceSearch.SearchPosition := ⟨5,9,[(1,2,1),(2,0,2),(3,0,3)],[0,4,5,6,7],645660672⟩

theorem verified8131_1175 : state8131_1175.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1175 (by kernel_check_true)

def state8131_1176 : PriceSearch.SearchPosition := ⟨5,10,[(1,2,1),(2,0,2),(3,0,9)],[0,4,5,6,7],586678272⟩

theorem verified8131_1176 : state8131_1176.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1176 (by kernel_check_true)

def state8131_1177 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_1177 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1175 verified8131_1175 (
    PriceSearch.Saved.insert state8131_1176 verified8131_1176 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_1177 : state8131_1177.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1177 state8131_1177 (by kernel_check_true)

def state8131_1178 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,1),(2,0,9)],[0,3,4,5,6,7],358121472⟩

theorem verified8131_1178 : state8131_1178.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1178 (by kernel_check_true)

def state8131_1179 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,5)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1179 : state8131_1179.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1179 (by kernel_check_true)

def state8131_1180 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,4)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1180 : state8131_1180.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1180 (by kernel_check_true)

def state8131_1181 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,6)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1181 : state8131_1181.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1181 (by kernel_check_true)

def state8131_1182 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,7)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1182 : state8131_1182.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1182 (by kernel_check_true)

def state8131_1183 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,8)],[0,3,4,5,6,7],351731712⟩

theorem verified8131_1183 : state8131_1183.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1183 (by kernel_check_true)

def state8131_1184 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,3)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_1184 : state8131_1184.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1184 (by kernel_check_true)

def state8131_1185 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,0,1)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1185 : state8131_1185.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1185 (by kernel_check_true)

def state8131_1186 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,1),(2,9,2)],[0,3,4,5,6,7],307986432⟩

theorem verified8131_1186 : state8131_1186.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1186 (by kernel_check_true)

def state8131_1187 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(2,6,2)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_1187 : state8131_1187.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1187 (by kernel_check_true)

def state8131_1188 : PriceSearch.SearchPosition := ⟨5,9,[(1,3,1),(2,0,2),(3,0,3)],[0,4,5,6,7],645660672⟩

theorem verified8131_1188 : state8131_1188.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1188 (by kernel_check_true)

def state8131_1189 : PriceSearch.SearchPosition := ⟨5,10,[(1,3,1),(2,0,2),(3,0,9)],[0,4,5,6,7],593068032⟩

theorem verified8131_1189 : state8131_1189.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1189 (by kernel_check_true)

def state8131_1190 : PriceSearch.SearchPosition := ⟨5,9,[(1,3,1),(2,0,2),(3,0,5)],[0,4,5,6,7],590610432⟩

theorem verified8131_1190 : state8131_1190.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1190 (by kernel_check_true)

def state8131_1191 : PriceSearch.SearchPosition := ⟨5,9,[(1,3,1),(2,0,2),(3,0,4)],[0,4,5,6,7],590610432⟩

theorem verified8131_1191 : state8131_1191.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1191 (by kernel_check_true)

def state8131_1192 : PriceSearch.SearchPosition := ⟨5,9,[(1,3,1),(2,0,2),(3,0,6)],[0,4,5,6,7],590610432⟩

theorem verified8131_1192 : state8131_1192.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1192 (by kernel_check_true)

def state8131_1193 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_1193 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1188 verified8131_1188 (
    PriceSearch.Saved.insert state8131_1189 verified8131_1189 (
    PriceSearch.Saved.insert state8131_1190 verified8131_1190 (
    PriceSearch.Saved.insert state8131_1191 verified8131_1191 (
    PriceSearch.Saved.insert state8131_1192 verified8131_1192 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_1193 : state8131_1193.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1193 state8131_1193 (by kernel_check_true)

def state8131_1194 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,8)],[0,3,4,5,6,7],356646912⟩

theorem verified8131_1194 : state8131_1194.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1194 (by kernel_check_true)

def state8131_1195 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,4)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1195 : state8131_1195.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1195 (by kernel_check_true)

def state8131_1196 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,5)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1196 : state8131_1196.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1196 (by kernel_check_true)

def state8131_1197 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,6)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1197 : state8131_1197.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1197 (by kernel_check_true)

def state8131_1198 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,7)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1198 : state8131_1198.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1198 (by kernel_check_true)

def state8131_1199 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,1),(2,0,9)],[0,3,4,5,6,7],356646912⟩

theorem verified8131_1199 : state8131_1199.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1199 (by kernel_check_true)

def state8131_1200 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,1)],[0,3,4,5,6,7],358612992⟩

theorem verified8131_1200 : state8131_1200.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1200 (by kernel_check_true)

def state8131_1201 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,0,3)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_1201 : state8131_1201.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1201 (by kernel_check_true)

def state8131_1202 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,1),(2,9,2)],[0,3,4,5,6,7],314376192⟩

theorem verified8131_1202 : state8131_1202.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1202 (by kernel_check_true)

def state8131_1203 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(2,1,2)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_1203 : state8131_1203.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1203 (by kernel_check_true)

def state8131_1204 : PriceSearch.SearchPosition := ⟨5,9,[(1,4,1),(2,0,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_1204 : state8131_1204.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1204 (by kernel_check_true)

def state8131_1205 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_1205 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1204 verified8131_1204 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1205 : state8131_1205.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1205 state8131_1205 (by kernel_check_true)

def state8131_1206 : PriceSearch.SearchPosition := ⟨6,10,[(1,4,1),(2,0,9)],[0,3,4,5,6,7],354189312⟩

theorem verified8131_1206 : state8131_1206.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1206 (by kernel_check_true)

def state8131_1207 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,5)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1207 : state8131_1207.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1207 (by kernel_check_true)

def state8131_1208 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,6)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1208 : state8131_1208.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1208 (by kernel_check_true)

def state8131_1209 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,3)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_1209 : state8131_1209.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1209 (by kernel_check_true)

def state8131_1210 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,4)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_1210 : state8131_1210.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1210 (by kernel_check_true)

def state8131_1211 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,7)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_1211 : state8131_1211.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1211 (by kernel_check_true)

def state8131_1212 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,8)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1212 : state8131_1212.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1212 (by kernel_check_true)

def state8131_1213 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,0,1)],[0,3,4,5,6,7],350748672⟩

theorem verified8131_1213 : state8131_1213.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1213 (by kernel_check_true)

def state8131_1214 : PriceSearch.SearchPosition := ⟨6,10,[(1,4,1),(2,9,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1214 : state8131_1214.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1214 (by kernel_check_true)

def state8131_1215 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,1,2)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_1215 : state8131_1215.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1215 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_1216 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(2,7,2)],[0,3,4,5,6,7],312410112⟩

theorem verified8131_1216 : state8131_1216.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1216 (by kernel_check_true)

def state8131_1217 : PriceSearch.SearchPosition := ⟨5,9,[(1,5,1),(2,0,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_1217 : state8131_1217.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1217 (by kernel_check_true)

def state8131_1218 : PriceSearch.SearchPosition := ⟨5,10,[(1,5,1),(2,0,2),(3,0,9)],[0,4,5,6,7],576356352⟩

theorem verified8131_1218 : state8131_1218.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1218 (by kernel_check_true)

def state8131_1219 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_1219 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1217 verified8131_1217 (
    PriceSearch.Saved.insert state8131_1218 verified8131_1218 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_1219 : state8131_1219.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1219 state8131_1219 (by kernel_check_true)

def state8131_1220 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,1),(2,0,9)],[0,3,4,5,6,7],354189312⟩

theorem verified8131_1220 : state8131_1220.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1220 (by kernel_check_true)

def state8131_1221 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,4)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1221 : state8131_1221.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1221 (by kernel_check_true)

def state8131_1222 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,7)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1222 : state8131_1222.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1222 (by kernel_check_true)

def state8131_1223 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,3)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_1223 : state8131_1223.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1223 (by kernel_check_true)

def state8131_1224 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,5)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_1224 : state8131_1224.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1224 (by kernel_check_true)

def state8131_1225 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,6)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_1225 : state8131_1225.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1225 (by kernel_check_true)

def state8131_1226 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,8)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1226 : state8131_1226.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1226 (by kernel_check_true)

def state8131_1227 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,0,1)],[0,3,4,5,6,7],350748672⟩

theorem verified8131_1227 : state8131_1227.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1227 (by kernel_check_true)

def state8131_1228 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,1,2)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_1228 : state8131_1228.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1228 (by kernel_check_true)

def state8131_1229 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,1),(2,9,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1229 : state8131_1229.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1229 (by kernel_check_true)

def state8131_1230 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(2,6,2)],[0,3,4,5,6,7],312410112⟩

theorem verified8131_1230 : state8131_1230.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1230 (by kernel_check_true)

def state8131_1231 : PriceSearch.SearchPosition := ⟨5,9,[(1,6,1),(2,0,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_1231 : state8131_1231.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1231 (by kernel_check_true)

def state8131_1232 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_1232 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1231 verified8131_1231 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1232 : state8131_1232.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1232 state8131_1232 (by kernel_check_true)

def state8131_1233 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,1),(2,0,9)],[0,3,4,5,6,7],354189312⟩

theorem verified8131_1233 : state8131_1233.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1233 (by kernel_check_true)

def state8131_1234 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,4)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1234 : state8131_1234.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1234 (by kernel_check_true)

def state8131_1235 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,7)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1235 : state8131_1235.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1235 (by kernel_check_true)

def state8131_1236 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,3)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_1236 : state8131_1236.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1236 (by kernel_check_true)

def state8131_1237 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,5)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_1237 : state8131_1237.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1237 (by kernel_check_true)

def state8131_1238 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,8)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1238 : state8131_1238.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1238 (by kernel_check_true)

def state8131_1239 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,6)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_1239 : state8131_1239.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1239 (by kernel_check_true)

def state8131_1240 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,0,1)],[0,3,4,5,6,7],350748672⟩

theorem verified8131_1240 : state8131_1240.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1240 (by kernel_check_true)

def state8131_1241 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,1),(2,9,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1241 : state8131_1241.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1241 (by kernel_check_true)

def state8131_1242 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,1,2)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_1242 : state8131_1242.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1242 (by kernel_check_true)

def state8131_1243 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(2,5,2)],[0,3,4,5,6,7],312410112⟩

theorem verified8131_1243 : state8131_1243.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1243 (by kernel_check_true)

def state8131_1244 : PriceSearch.SearchPosition := ⟨5,9,[(1,7,1),(2,0,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_1244 : state8131_1244.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1244 (by kernel_check_true)

def state8131_1245 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_1245 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1244 verified8131_1244 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1245 : state8131_1245.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1245 state8131_1245 (by kernel_check_true)

def state8131_1246 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(2,0,9)],[0,3,4,5,6,7],354189312⟩

theorem verified8131_1246 : state8131_1246.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1246 (by kernel_check_true)

def state8131_1247 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,5)],[0,3,4,5,6,7],353697792⟩

theorem verified8131_1247 : state8131_1247.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1247 (by kernel_check_true)

def state8131_1248 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,6)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1248 : state8131_1248.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1248 (by kernel_check_true)

def state8131_1249 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,3)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_1249 : state8131_1249.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1249 (by kernel_check_true)

def state8131_1250 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,4)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_1250 : state8131_1250.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1250 (by kernel_check_true)

def state8131_1251 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,8)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1251 : state8131_1251.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1251 (by kernel_check_true)

def state8131_1252 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,7)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_1252 : state8131_1252.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1252 (by kernel_check_true)

def state8131_1253 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,0,1)],[0,3,4,5,6,7],350748672⟩

theorem verified8131_1253 : state8131_1253.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1253 (by kernel_check_true)

def state8131_1254 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(2,9,2)],[0,3,4,5,6,7],316342272⟩

theorem verified8131_1254 : state8131_1254.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1254 (by kernel_check_true)

def state8131_1255 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,1,2)],[0,3,4,5,6,7],300613632⟩

theorem verified8131_1255 : state8131_1255.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1255 (by kernel_check_true)

def state8131_1256 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(2,4,2)],[0,3,4,5,6,7],312410112⟩

theorem verified8131_1256 : state8131_1256.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1256 (by kernel_check_true)

def state8131_1257 : PriceSearch.SearchPosition := ⟨5,9,[(1,8,1),(2,0,2),(3,0,3)],[0,4,5,6,7],617152512⟩

theorem verified8131_1257 : state8131_1257.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1257 (by kernel_check_true)

def state8131_1258 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(2,0,2)],[0,3,4,5,6,7],397934592⟩

private def saved8131_1258 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1257 verified8131_1257 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1258 : state8131_1258.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1258 state8131_1258 (by kernel_check_true)

def state8131_1259 : PriceSearch.SearchPosition := ⟨6,10,[(1,8,1),(2,0,9)],[0,3,4,5,6,7],347799552⟩

theorem verified8131_1259 : state8131_1259.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1259 (by kernel_check_true)

def state8131_1260 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(2,0,4)],[0,3,4,5,6,7],341901312⟩

theorem verified8131_1260 : state8131_1260.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1260 (by kernel_check_true)

def state8131_1261 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(2,0,5)],[0,3,4,5,6,7],341901312⟩

theorem verified8131_1261 : state8131_1261.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1261 (by kernel_check_true)

def state8131_1262 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(2,0,6)],[0,3,4,5,6,7],341901312⟩

theorem verified8131_1262 : state8131_1262.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1262 (by kernel_check_true)

def state8131_1263 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(2,0,7)],[0,3,4,5,6,7],341901312⟩

theorem verified8131_1263 : state8131_1263.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1263 (by kernel_check_true)

def state8131_1264 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(2,0,8)],[0,3,4,5,6,7],340918272⟩

theorem verified8131_1264 : state8131_1264.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1264 (by kernel_check_true)

def state8131_1265 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(2,0,1)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_1265 : state8131_1265.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1265 (by kernel_check_true)

def state8131_1266 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,9),(2,0,2)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_1266 : state8131_1266.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1266 (by kernel_check_true)

def state8131_1267 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,2),(2,0,2)],[0,3,4,5,6,7],356646912⟩

theorem verified8131_1267 : state8131_1267.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1267 (by kernel_check_true)

def state8131_1268 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,9),(2,0,2)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_1268 : state8131_1268.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1268 (by kernel_check_true)

def state8131_1269 : PriceSearch.SearchPosition := ⟨6,11,[(1,3,9),(2,0,10)],[0,3,4,5,6,7],314621952⟩

theorem verified8131_1269 : state8131_1269.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1269 (by kernel_check_true)

def state8131_1270 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,9),(2,0,9)],[0,3,4,5,6,7],315850752⟩

theorem verified8131_1270 : state8131_1270.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1270 (by kernel_check_true)

def state8131_1271 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,4),(2,0,2)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_1271 : state8131_1271.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1271 (by kernel_check_true)

def state8131_1272 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,5),(2,0,2)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_1272 : state8131_1272.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1272 (by kernel_check_true)

def state8131_1273 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,6),(2,0,2)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_1273 : state8131_1273.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1273 (by kernel_check_true)

def state8131_1274 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,7),(2,0,2)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_1274 : state8131_1274.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1274 (by kernel_check_true)

def state8131_1275 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],278003712⟩

private def saved8131_1275 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0323 verified8131_0323 (
    PriceSearch.Saved.insert state8131_0324 verified8131_0324 (
    PriceSearch.Saved.insert state8131_0325 verified8131_0325 (
    PriceSearch.Saved.insert state8131_0326 verified8131_0326 (
    PriceSearch.Saved.insert state8131_0327 verified8131_0327 (
    PriceSearch.Saved.insert state8131_0328 verified8131_0328 (
    PriceSearch.Saved.insert state8131_0329 verified8131_0329 (
    PriceSearch.Saved.insert state8131_0330 verified8131_0330 (
    PriceSearch.Saved.insert state8131_0331 verified8131_0331 (
    PriceSearch.Saved.insert state8131_0332 verified8131_0332 (
    PriceSearch.Saved.insert state8131_0333 verified8131_0333 (
    PriceSearch.Saved.insert state8131_0334 verified8131_0334 (
    PriceSearch.Saved.insert state8131_0335 verified8131_0335 (
    PriceSearch.Saved.insert state8131_0336 verified8131_0336 (
    PriceSearch.Saved.insert state8131_0337 verified8131_0337 (
    PriceSearch.Saved.insert state8131_0338 verified8131_0338 (
    PriceSearch.Saved.insert state8131_0339 verified8131_0339 (
    PriceSearch.Saved.insert state8131_0340 verified8131_0340 (
    PriceSearch.Saved.insert state8131_0341 verified8131_0341 (
    PriceSearch.Saved.insert state8131_0342 verified8131_0342 (
    PriceSearch.Saved.insert state8131_0343 verified8131_0343 (
    PriceSearch.Saved.insert state8131_0344 verified8131_0344 (
    PriceSearch.Saved.insert state8131_0345 verified8131_0345 (
    PriceSearch.Saved.insert state8131_0346 verified8131_0346 (
    PriceSearch.Saved.insert state8131_0347 verified8131_0347 (
    PriceSearch.Saved.insert state8131_0348 verified8131_0348 (
    PriceSearch.Saved.insert state8131_0349 verified8131_0349 (
    PriceSearch.Saved.insert state8131_0350 verified8131_0350 (
    PriceSearch.Saved.insert state8131_0351 verified8131_0351 (
    PriceSearch.Saved.insert state8131_0352 verified8131_0352 (
    PriceSearch.Saved.insert state8131_0353 verified8131_0353 (
    PriceSearch.Saved.insert state8131_0354 verified8131_0354 (
    PriceSearch.Saved.insert state8131_0355 verified8131_0355 (
    PriceSearch.Saved.insert state8131_0356 verified8131_0356 (
    PriceSearch.Saved.insert state8131_0357 verified8131_0357 (
    PriceSearch.Saved.insert state8131_0358 verified8131_0358 (
    PriceSearch.Saved.insert state8131_0359 verified8131_0359 (
    PriceSearch.Saved.insert state8131_0360 verified8131_0360 (
    PriceSearch.Saved.insert state8131_0361 verified8131_0361 (
    PriceSearch.Saved.insert state8131_0362 verified8131_0362 (
    PriceSearch.Saved.insert state8131_0363 verified8131_0363 (
    PriceSearch.Saved.insert state8131_0364 verified8131_0364 (
    PriceSearch.Saved.insert state8131_0365 verified8131_0365 (
    PriceSearch.Saved.insert state8131_0366 verified8131_0366 (
    PriceSearch.Saved.insert state8131_0367 verified8131_0367 (
    PriceSearch.Saved.insert state8131_0368 verified8131_0368 (
    PriceSearch.Saved.insert state8131_0369 verified8131_0369 (
    PriceSearch.Saved.insert state8131_0370 verified8131_0370 (
    PriceSearch.Saved.insert state8131_0371 verified8131_0371 (
    PriceSearch.Saved.insert state8131_0372 verified8131_0372 (
    PriceSearch.Saved.insert state8131_0373 verified8131_0373 (
    PriceSearch.Saved.insert state8131_0374 verified8131_0374 (
    PriceSearch.Saved.insert state8131_0375 verified8131_0375 (
    PriceSearch.Saved.insert state8131_0376 verified8131_0376 (
    PriceSearch.Saved.insert state8131_0377 verified8131_0377 (
    PriceSearch.Saved.insert state8131_0378 verified8131_0378 (
    PriceSearch.Saved.insert state8131_0379 verified8131_0379 (
    PriceSearch.Saved.insert state8131_0380 verified8131_0380 (
    PriceSearch.Saved.insert state8131_0381 verified8131_0381 (
    PriceSearch.Saved.insert state8131_0382 verified8131_0382 (
    PriceSearch.Saved.insert state8131_0383 verified8131_0383 (
    PriceSearch.Saved.insert state8131_0384 verified8131_0384 (
    PriceSearch.Saved.insert state8131_0385 verified8131_0385 (
    PriceSearch.Saved.insert state8131_0386 verified8131_0386 (
    PriceSearch.Saved.insert state8131_0387 verified8131_0387 (
    PriceSearch.Saved.insert state8131_0388 verified8131_0388 (
    PriceSearch.Saved.insert state8131_0389 verified8131_0389 (
    PriceSearch.Saved.insert state8131_0390 verified8131_0390 (
    PriceSearch.Saved.insert state8131_0391 verified8131_0391 (
    PriceSearch.Saved.insert state8131_0392 verified8131_0392 (
    PriceSearch.Saved.insert state8131_0393 verified8131_0393 (
    PriceSearch.Saved.insert state8131_0394 verified8131_0394 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1275 : state8131_1275.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1275 state8131_1275 (by kernel_check_true)

def state8131_1276 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],230817792⟩

private def saved8131_1276 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0459 verified8131_0459 (
    PriceSearch.Saved.insert state8131_0460 verified8131_0460 (
    PriceSearch.Saved.insert state8131_0461 verified8131_0461 (
    PriceSearch.Saved.insert state8131_0462 verified8131_0462 (
    PriceSearch.Saved.insert state8131_0463 verified8131_0463 (
    PriceSearch.Saved.insert state8131_0464 verified8131_0464 (
    PriceSearch.Saved.insert state8131_0465 verified8131_0465 (
    PriceSearch.Saved.insert state8131_0466 verified8131_0466 (
    PriceSearch.Saved.insert state8131_0467 verified8131_0467 (
    PriceSearch.Saved.insert state8131_0468 verified8131_0468 (
    PriceSearch.Saved.insert state8131_0469 verified8131_0469 (
    PriceSearch.Saved.insert state8131_0470 verified8131_0470 (
    PriceSearch.Saved.insert state8131_0471 verified8131_0471 (
    PriceSearch.Saved.insert state8131_0472 verified8131_0472 (
    PriceSearch.Saved.insert state8131_0473 verified8131_0473 (
    PriceSearch.Saved.insert state8131_0474 verified8131_0474 (
    PriceSearch.Saved.insert state8131_0475 verified8131_0475 (
    PriceSearch.Saved.insert state8131_0476 verified8131_0476 (
    PriceSearch.Saved.insert state8131_0477 verified8131_0477 (
    PriceSearch.Saved.insert state8131_0478 verified8131_0478 (
    PriceSearch.Saved.insert state8131_0479 verified8131_0479 (
    PriceSearch.Saved.insert state8131_0480 verified8131_0480 (
    PriceSearch.Saved.insert state8131_0481 verified8131_0481 (
    PriceSearch.Saved.insert state8131_0482 verified8131_0482 (
    PriceSearch.Saved.insert state8131_0483 verified8131_0483 (
    PriceSearch.Saved.insert state8131_0484 verified8131_0484 (
    PriceSearch.Saved.insert state8131_0485 verified8131_0485 (
    PriceSearch.Saved.insert state8131_0486 verified8131_0486 (
    PriceSearch.Saved.insert state8131_0487 verified8131_0487 (
    PriceSearch.Saved.insert state8131_0488 verified8131_0488 (
    PriceSearch.Saved.insert state8131_0489 verified8131_0489 (
    PriceSearch.Saved.insert state8131_0490 verified8131_0490 (
    PriceSearch.Saved.insert state8131_0491 verified8131_0491 (
    PriceSearch.Saved.insert state8131_0492 verified8131_0492 (
    PriceSearch.Saved.insert state8131_0493 verified8131_0493 (
    PriceSearch.Saved.insert state8131_0494 verified8131_0494 (
    PriceSearch.Saved.insert state8131_0495 verified8131_0495 (
    PriceSearch.Saved.insert state8131_0496 verified8131_0496 (
    PriceSearch.Saved.insert state8131_0497 verified8131_0497 (
    PriceSearch.Saved.insert state8131_0498 verified8131_0498 (
    PriceSearch.Saved.insert state8131_0499 verified8131_0499 (
    PriceSearch.Saved.insert state8131_0500 verified8131_0500 (
    PriceSearch.Saved.insert state8131_0501 verified8131_0501 (
    PriceSearch.Saved.insert state8131_0502 verified8131_0502 (
    PriceSearch.Saved.insert state8131_0503 verified8131_0503 (
    PriceSearch.Saved.insert state8131_0504 verified8131_0504 (
    PriceSearch.Saved.insert state8131_0505 verified8131_0505 (
    PriceSearch.Saved.insert state8131_0506 verified8131_0506 (
    PriceSearch.Saved.insert state8131_0507 verified8131_0507 (
    PriceSearch.Saved.insert state8131_0508 verified8131_0508 (
    PriceSearch.Saved.insert state8131_0509 verified8131_0509 (
    PriceSearch.Saved.insert state8131_0510 verified8131_0510 (
    PriceSearch.Saved.insert state8131_0511 verified8131_0511 (
    PriceSearch.Saved.insert state8131_0512 verified8131_0512 (
    PriceSearch.Saved.insert state8131_0513 verified8131_0513 (
    PriceSearch.Saved.insert state8131_0514 verified8131_0514 (
    PriceSearch.Saved.insert state8131_0515 verified8131_0515 (
    PriceSearch.Saved.insert state8131_0516 verified8131_0516 (
    PriceSearch.Saved.insert state8131_0517 verified8131_0517 (
    PriceSearch.Saved.insert state8131_0518 verified8131_0518 (
    PriceSearch.Saved.insert state8131_0519 verified8131_0519 (
    PriceSearch.Saved.insert state8131_0520 verified8131_0520 (
    PriceSearch.Saved.insert state8131_0521 verified8131_0521 (
    PriceSearch.Saved.insert state8131_0522 verified8131_0522 (
    PriceSearch.Saved.insert state8131_0523 verified8131_0523 (
    PriceSearch.Saved.insert state8131_0524 verified8131_0524 (
    PriceSearch.Saved.insert state8131_0525 verified8131_0525 (
    PriceSearch.Saved.insert state8131_0526 verified8131_0526 (
    PriceSearch.Saved.insert state8131_0527 verified8131_0527 (
    PriceSearch.Saved.insert state8131_0528 verified8131_0528 (
    PriceSearch.Saved.insert state8131_0529 verified8131_0529 (
    PriceSearch.Saved.insert state8131_0530 verified8131_0530 (
    PriceSearch.Saved.insert state8131_0531 verified8131_0531 (
    PriceSearch.Saved.insert state8131_0532 verified8131_0532 (
    PriceSearch.Saved.insert state8131_0533 verified8131_0533 (
    PriceSearch.Saved.insert state8131_0534 verified8131_0534 (
    PriceSearch.Saved.insert state8131_0535 verified8131_0535 (
    PriceSearch.Saved.insert state8131_0536 verified8131_0536 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1276 : state8131_1276.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1276 state8131_1276 (by kernel_check_true)

def state8131_1277 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,1)],[0,2,3,4,5,6,7],170852352⟩

private def saved8131_1277 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1177 verified8131_1177 (
    PriceSearch.Saved.insert state8131_1178 verified8131_1178 (
    PriceSearch.Saved.insert state8131_1179 verified8131_1179 (
    PriceSearch.Saved.insert state8131_1180 verified8131_1180 (
    PriceSearch.Saved.insert state8131_1181 verified8131_1181 (
    PriceSearch.Saved.insert state8131_1182 verified8131_1182 (
    PriceSearch.Saved.insert state8131_1183 verified8131_1183 (
    PriceSearch.Saved.insert state8131_1184 verified8131_1184 (
    PriceSearch.Saved.insert state8131_1185 verified8131_1185 (
    PriceSearch.Saved.insert state8131_1186 verified8131_1186 (
    PriceSearch.Saved.insert state8131_1187 verified8131_1187 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))

theorem verified8131_1277 : state8131_1277.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1277 state8131_1277 (by kernel_check_true)

def state8131_1278 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],224919552⟩

private def saved8131_1278 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0553 verified8131_0553 (
    PriceSearch.Saved.insert state8131_0554 verified8131_0554 (
    PriceSearch.Saved.insert state8131_0555 verified8131_0555 (
    PriceSearch.Saved.insert state8131_0556 verified8131_0556 (
    PriceSearch.Saved.insert state8131_0557 verified8131_0557 (
    PriceSearch.Saved.insert state8131_0558 verified8131_0558 (
    PriceSearch.Saved.insert state8131_0559 verified8131_0559 (
    PriceSearch.Saved.insert state8131_0560 verified8131_0560 (
    PriceSearch.Saved.insert state8131_0561 verified8131_0561 (
    PriceSearch.Saved.insert state8131_0562 verified8131_0562 (
    PriceSearch.Saved.insert state8131_0563 verified8131_0563 (
    PriceSearch.Saved.insert state8131_0564 verified8131_0564 (
    PriceSearch.Saved.insert state8131_0565 verified8131_0565 (
    PriceSearch.Saved.insert state8131_0566 verified8131_0566 (
    PriceSearch.Saved.insert state8131_0567 verified8131_0567 (
    PriceSearch.Saved.insert state8131_0568 verified8131_0568 (
    PriceSearch.Saved.insert state8131_0569 verified8131_0569 (
    PriceSearch.Saved.insert state8131_0570 verified8131_0570 (
    PriceSearch.Saved.insert state8131_0571 verified8131_0571 (
    PriceSearch.Saved.insert state8131_0572 verified8131_0572 (
    PriceSearch.Saved.insert state8131_0573 verified8131_0573 (
    PriceSearch.Saved.insert state8131_0574 verified8131_0574 (
    PriceSearch.Saved.insert state8131_0575 verified8131_0575 (
    PriceSearch.Saved.insert state8131_0576 verified8131_0576 (
    PriceSearch.Saved.insert state8131_0577 verified8131_0577 (
    PriceSearch.Saved.insert state8131_0578 verified8131_0578 (
    PriceSearch.Saved.insert state8131_0579 verified8131_0579 (
    PriceSearch.Saved.insert state8131_0580 verified8131_0580 (
    PriceSearch.Saved.insert state8131_0581 verified8131_0581 (
    PriceSearch.Saved.insert state8131_0582 verified8131_0582 (
    PriceSearch.Saved.insert state8131_0583 verified8131_0583 (
    PriceSearch.Saved.insert state8131_0584 verified8131_0584 (
    PriceSearch.Saved.insert state8131_0585 verified8131_0585 (
    PriceSearch.Saved.insert state8131_0586 verified8131_0586 (
    PriceSearch.Saved.insert state8131_0587 verified8131_0587 (
    PriceSearch.Saved.insert state8131_0588 verified8131_0588 (
    PriceSearch.Saved.insert state8131_0589 verified8131_0589 (
    PriceSearch.Saved.insert state8131_0590 verified8131_0590 (
    PriceSearch.Saved.insert state8131_0591 verified8131_0591 (
    PriceSearch.Saved.insert state8131_0592 verified8131_0592 (
    PriceSearch.Saved.insert state8131_0593 verified8131_0593 (
    PriceSearch.Saved.insert state8131_0594 verified8131_0594 (
    PriceSearch.Saved.insert state8131_0595 verified8131_0595 (
    PriceSearch.Saved.insert state8131_0596 verified8131_0596 (
    PriceSearch.Saved.insert state8131_0597 verified8131_0597 (
    PriceSearch.Saved.insert state8131_0598 verified8131_0598 (
    PriceSearch.Saved.insert state8131_0599 verified8131_0599 (
    PriceSearch.Saved.insert state8131_0600 verified8131_0600 (
    PriceSearch.Saved.insert state8131_0601 verified8131_0601 (
    PriceSearch.Saved.insert state8131_0602 verified8131_0602 (
    PriceSearch.Saved.insert state8131_0603 verified8131_0603 (
    PriceSearch.Saved.insert state8131_0604 verified8131_0604 (
    PriceSearch.Saved.insert state8131_0605 verified8131_0605 (
    PriceSearch.Saved.insert state8131_0606 verified8131_0606 (
    PriceSearch.Saved.insert state8131_0607 verified8131_0607 (
    PriceSearch.Saved.insert state8131_0608 verified8131_0608 (
    PriceSearch.Saved.insert state8131_0609 verified8131_0609 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1278 : state8131_1278.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1278 state8131_1278 (by kernel_check_true)

def state8131_1279 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],224919552⟩

private def saved8131_1279 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0717 verified8131_0717 (
    PriceSearch.Saved.insert state8131_0718 verified8131_0718 (
    PriceSearch.Saved.insert state8131_0719 verified8131_0719 (
    PriceSearch.Saved.insert state8131_0720 verified8131_0720 (
    PriceSearch.Saved.insert state8131_0721 verified8131_0721 (
    PriceSearch.Saved.insert state8131_0722 verified8131_0722 (
    PriceSearch.Saved.insert state8131_0723 verified8131_0723 (
    PriceSearch.Saved.insert state8131_0724 verified8131_0724 (
    PriceSearch.Saved.insert state8131_0725 verified8131_0725 (
    PriceSearch.Saved.insert state8131_0726 verified8131_0726 (
    PriceSearch.Saved.insert state8131_0727 verified8131_0727 (
    PriceSearch.Saved.insert state8131_0728 verified8131_0728 (
    PriceSearch.Saved.insert state8131_0729 verified8131_0729 (
    PriceSearch.Saved.insert state8131_0730 verified8131_0730 (
    PriceSearch.Saved.insert state8131_0731 verified8131_0731 (
    PriceSearch.Saved.insert state8131_0732 verified8131_0732 (
    PriceSearch.Saved.insert state8131_0733 verified8131_0733 (
    PriceSearch.Saved.insert state8131_0734 verified8131_0734 (
    PriceSearch.Saved.insert state8131_0735 verified8131_0735 (
    PriceSearch.Saved.insert state8131_0736 verified8131_0736 (
    PriceSearch.Saved.insert state8131_0737 verified8131_0737 (
    PriceSearch.Saved.insert state8131_0738 verified8131_0738 (
    PriceSearch.Saved.insert state8131_0739 verified8131_0739 (
    PriceSearch.Saved.insert state8131_0740 verified8131_0740 (
    PriceSearch.Saved.insert state8131_0741 verified8131_0741 (
    PriceSearch.Saved.insert state8131_0742 verified8131_0742 (
    PriceSearch.Saved.insert state8131_0743 verified8131_0743 (
    PriceSearch.Saved.insert state8131_0744 verified8131_0744 (
    PriceSearch.Saved.insert state8131_0745 verified8131_0745 (
    PriceSearch.Saved.insert state8131_0746 verified8131_0746 (
    PriceSearch.Saved.insert state8131_0747 verified8131_0747 (
    PriceSearch.Saved.insert state8131_0748 verified8131_0748 (
    PriceSearch.Saved.insert state8131_0749 verified8131_0749 (
    PriceSearch.Saved.insert state8131_0750 verified8131_0750 (
    PriceSearch.Saved.insert state8131_0751 verified8131_0751 (
    PriceSearch.Saved.insert state8131_0752 verified8131_0752 (
    PriceSearch.Saved.insert state8131_0753 verified8131_0753 (
    PriceSearch.Saved.insert state8131_0754 verified8131_0754 (
    PriceSearch.Saved.insert state8131_0755 verified8131_0755 (
    PriceSearch.Saved.insert state8131_0756 verified8131_0756 (
    PriceSearch.Saved.insert state8131_0757 verified8131_0757 (
    PriceSearch.Saved.insert state8131_0758 verified8131_0758 (
    PriceSearch.Saved.insert state8131_0759 verified8131_0759 (
    PriceSearch.Saved.insert state8131_0760 verified8131_0760 (
    PriceSearch.Saved.insert state8131_0761 verified8131_0761 (
    PriceSearch.Saved.insert state8131_0762 verified8131_0762 (
    PriceSearch.Saved.insert state8131_0763 verified8131_0763 (
    PriceSearch.Saved.insert state8131_0764 verified8131_0764 (
    PriceSearch.Saved.insert state8131_0765 verified8131_0765 (
    PriceSearch.Saved.insert state8131_0766 verified8131_0766 (
    PriceSearch.Saved.insert state8131_0767 verified8131_0767 (
    PriceSearch.Saved.insert state8131_0768 verified8131_0768 (
    PriceSearch.Saved.insert state8131_0769 verified8131_0769 (
    PriceSearch.Saved.insert state8131_0770 verified8131_0770 (
    PriceSearch.Saved.insert state8131_0771 verified8131_0771 (
    PriceSearch.Saved.insert state8131_0772 verified8131_0772 (
    PriceSearch.Saved.insert state8131_0773 verified8131_0773 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1279 : state8131_1279.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1279 state8131_1279 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_1280 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],224919552⟩

private def saved8131_1280 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0805 verified8131_0805 (
    PriceSearch.Saved.insert state8131_0806 verified8131_0806 (
    PriceSearch.Saved.insert state8131_0807 verified8131_0807 (
    PriceSearch.Saved.insert state8131_0808 verified8131_0808 (
    PriceSearch.Saved.insert state8131_0809 verified8131_0809 (
    PriceSearch.Saved.insert state8131_0810 verified8131_0810 (
    PriceSearch.Saved.insert state8131_0811 verified8131_0811 (
    PriceSearch.Saved.insert state8131_0812 verified8131_0812 (
    PriceSearch.Saved.insert state8131_0813 verified8131_0813 (
    PriceSearch.Saved.insert state8131_0814 verified8131_0814 (
    PriceSearch.Saved.insert state8131_0815 verified8131_0815 (
    PriceSearch.Saved.insert state8131_0816 verified8131_0816 (
    PriceSearch.Saved.insert state8131_0817 verified8131_0817 (
    PriceSearch.Saved.insert state8131_0818 verified8131_0818 (
    PriceSearch.Saved.insert state8131_0819 verified8131_0819 (
    PriceSearch.Saved.insert state8131_0820 verified8131_0820 (
    PriceSearch.Saved.insert state8131_0821 verified8131_0821 (
    PriceSearch.Saved.insert state8131_0822 verified8131_0822 (
    PriceSearch.Saved.insert state8131_0823 verified8131_0823 (
    PriceSearch.Saved.insert state8131_0824 verified8131_0824 (
    PriceSearch.Saved.insert state8131_0825 verified8131_0825 (
    PriceSearch.Saved.insert state8131_0826 verified8131_0826 (
    PriceSearch.Saved.insert state8131_0827 verified8131_0827 (
    PriceSearch.Saved.insert state8131_0828 verified8131_0828 (
    PriceSearch.Saved.insert state8131_0829 verified8131_0829 (
    PriceSearch.Saved.insert state8131_0830 verified8131_0830 (
    PriceSearch.Saved.insert state8131_0831 verified8131_0831 (
    PriceSearch.Saved.insert state8131_0832 verified8131_0832 (
    PriceSearch.Saved.insert state8131_0833 verified8131_0833 (
    PriceSearch.Saved.insert state8131_0834 verified8131_0834 (
    PriceSearch.Saved.insert state8131_0835 verified8131_0835 (
    PriceSearch.Saved.insert state8131_0836 verified8131_0836 (
    PriceSearch.Saved.insert state8131_0837 verified8131_0837 (
    PriceSearch.Saved.insert state8131_0838 verified8131_0838 (
    PriceSearch.Saved.insert state8131_0839 verified8131_0839 (
    PriceSearch.Saved.insert state8131_0840 verified8131_0840 (
    PriceSearch.Saved.insert state8131_0841 verified8131_0841 (
    PriceSearch.Saved.insert state8131_0842 verified8131_0842 (
    PriceSearch.Saved.insert state8131_0843 verified8131_0843 (
    PriceSearch.Saved.insert state8131_0844 verified8131_0844 (
    PriceSearch.Saved.insert state8131_0845 verified8131_0845 (
    PriceSearch.Saved.insert state8131_0846 verified8131_0846 (
    PriceSearch.Saved.insert state8131_0847 verified8131_0847 (
    PriceSearch.Saved.insert state8131_0848 verified8131_0848 (
    PriceSearch.Saved.insert state8131_0849 verified8131_0849 (
    PriceSearch.Saved.insert state8131_0850 verified8131_0850 (
    PriceSearch.Saved.insert state8131_0851 verified8131_0851 (
    PriceSearch.Saved.insert state8131_0852 verified8131_0852 (
    PriceSearch.Saved.insert state8131_0853 verified8131_0853 (
    PriceSearch.Saved.insert state8131_0854 verified8131_0854 (
    PriceSearch.Saved.insert state8131_0855 verified8131_0855 (
    PriceSearch.Saved.insert state8131_0856 verified8131_0856 (
    PriceSearch.Saved.insert state8131_0857 verified8131_0857 (
    PriceSearch.Saved.insert state8131_0858 verified8131_0858 (
    PriceSearch.Saved.insert state8131_0859 verified8131_0859 (
    PriceSearch.Saved.insert state8131_0860 verified8131_0860 (
    PriceSearch.Saved.insert state8131_0861 verified8131_0861 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1280 : state8131_1280.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1280 state8131_1280 (by kernel_check_true)

def state8131_1281 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],224919552⟩

private def saved8131_1281 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0902 verified8131_0902 (
    PriceSearch.Saved.insert state8131_0903 verified8131_0903 (
    PriceSearch.Saved.insert state8131_0904 verified8131_0904 (
    PriceSearch.Saved.insert state8131_0905 verified8131_0905 (
    PriceSearch.Saved.insert state8131_0906 verified8131_0906 (
    PriceSearch.Saved.insert state8131_0907 verified8131_0907 (
    PriceSearch.Saved.insert state8131_0908 verified8131_0908 (
    PriceSearch.Saved.insert state8131_0909 verified8131_0909 (
    PriceSearch.Saved.insert state8131_0910 verified8131_0910 (
    PriceSearch.Saved.insert state8131_0911 verified8131_0911 (
    PriceSearch.Saved.insert state8131_0912 verified8131_0912 (
    PriceSearch.Saved.insert state8131_0913 verified8131_0913 (
    PriceSearch.Saved.insert state8131_0914 verified8131_0914 (
    PriceSearch.Saved.insert state8131_0915 verified8131_0915 (
    PriceSearch.Saved.insert state8131_0916 verified8131_0916 (
    PriceSearch.Saved.insert state8131_0917 verified8131_0917 (
    PriceSearch.Saved.insert state8131_0918 verified8131_0918 (
    PriceSearch.Saved.insert state8131_0919 verified8131_0919 (
    PriceSearch.Saved.insert state8131_0920 verified8131_0920 (
    PriceSearch.Saved.insert state8131_0921 verified8131_0921 (
    PriceSearch.Saved.insert state8131_0922 verified8131_0922 (
    PriceSearch.Saved.insert state8131_0923 verified8131_0923 (
    PriceSearch.Saved.insert state8131_0924 verified8131_0924 (
    PriceSearch.Saved.insert state8131_0925 verified8131_0925 (
    PriceSearch.Saved.insert state8131_0926 verified8131_0926 (
    PriceSearch.Saved.insert state8131_0927 verified8131_0927 (
    PriceSearch.Saved.insert state8131_0928 verified8131_0928 (
    PriceSearch.Saved.insert state8131_0929 verified8131_0929 (
    PriceSearch.Saved.insert state8131_0930 verified8131_0930 (
    PriceSearch.Saved.insert state8131_0931 verified8131_0931 (
    PriceSearch.Saved.insert state8131_0932 verified8131_0932 (
    PriceSearch.Saved.insert state8131_0933 verified8131_0933 (
    PriceSearch.Saved.insert state8131_0934 verified8131_0934 (
    PriceSearch.Saved.insert state8131_0935 verified8131_0935 (
    PriceSearch.Saved.insert state8131_0936 verified8131_0936 (
    PriceSearch.Saved.insert state8131_0937 verified8131_0937 (
    PriceSearch.Saved.insert state8131_0938 verified8131_0938 (
    PriceSearch.Saved.insert state8131_0939 verified8131_0939 (
    PriceSearch.Saved.insert state8131_0940 verified8131_0940 (
    PriceSearch.Saved.insert state8131_0941 verified8131_0941 (
    PriceSearch.Saved.insert state8131_0942 verified8131_0942 (
    PriceSearch.Saved.insert state8131_0943 verified8131_0943 (
    PriceSearch.Saved.insert state8131_0944 verified8131_0944 (
    PriceSearch.Saved.insert state8131_0945 verified8131_0945 (
    PriceSearch.Saved.insert state8131_0946 verified8131_0946 (
    PriceSearch.Saved.insert state8131_0947 verified8131_0947 (
    PriceSearch.Saved.insert state8131_0948 verified8131_0948 (
    PriceSearch.Saved.insert state8131_0949 verified8131_0949 (
    PriceSearch.Saved.insert state8131_0950 verified8131_0950 (
    PriceSearch.Saved.insert state8131_0951 verified8131_0951 (
    PriceSearch.Saved.insert state8131_0952 verified8131_0952 (
    PriceSearch.Saved.insert state8131_0953 verified8131_0953 (
    PriceSearch.Saved.insert state8131_0954 verified8131_0954 (
    PriceSearch.Saved.insert state8131_0955 verified8131_0955 (
    PriceSearch.Saved.insert state8131_0956 verified8131_0956 (
    PriceSearch.Saved.insert state8131_0957 verified8131_0957 (
    PriceSearch.Saved.insert state8131_0958 verified8131_0958 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1281 : state8131_1281.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1281 state8131_1281 (by kernel_check_true)

def state8131_1282 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],224919552⟩

private def saved8131_1282 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0999 verified8131_0999 (
    PriceSearch.Saved.insert state8131_1000 verified8131_1000 (
    PriceSearch.Saved.insert state8131_1001 verified8131_1001 (
    PriceSearch.Saved.insert state8131_1002 verified8131_1002 (
    PriceSearch.Saved.insert state8131_1003 verified8131_1003 (
    PriceSearch.Saved.insert state8131_1004 verified8131_1004 (
    PriceSearch.Saved.insert state8131_1005 verified8131_1005 (
    PriceSearch.Saved.insert state8131_1006 verified8131_1006 (
    PriceSearch.Saved.insert state8131_1007 verified8131_1007 (
    PriceSearch.Saved.insert state8131_1008 verified8131_1008 (
    PriceSearch.Saved.insert state8131_1009 verified8131_1009 (
    PriceSearch.Saved.insert state8131_1010 verified8131_1010 (
    PriceSearch.Saved.insert state8131_1011 verified8131_1011 (
    PriceSearch.Saved.insert state8131_1012 verified8131_1012 (
    PriceSearch.Saved.insert state8131_1013 verified8131_1013 (
    PriceSearch.Saved.insert state8131_1014 verified8131_1014 (
    PriceSearch.Saved.insert state8131_1015 verified8131_1015 (
    PriceSearch.Saved.insert state8131_1016 verified8131_1016 (
    PriceSearch.Saved.insert state8131_1017 verified8131_1017 (
    PriceSearch.Saved.insert state8131_1018 verified8131_1018 (
    PriceSearch.Saved.insert state8131_1019 verified8131_1019 (
    PriceSearch.Saved.insert state8131_1020 verified8131_1020 (
    PriceSearch.Saved.insert state8131_1021 verified8131_1021 (
    PriceSearch.Saved.insert state8131_1022 verified8131_1022 (
    PriceSearch.Saved.insert state8131_1023 verified8131_1023 (
    PriceSearch.Saved.insert state8131_1024 verified8131_1024 (
    PriceSearch.Saved.insert state8131_1025 verified8131_1025 (
    PriceSearch.Saved.insert state8131_1026 verified8131_1026 (
    PriceSearch.Saved.insert state8131_1027 verified8131_1027 (
    PriceSearch.Saved.insert state8131_1028 verified8131_1028 (
    PriceSearch.Saved.insert state8131_1029 verified8131_1029 (
    PriceSearch.Saved.insert state8131_1030 verified8131_1030 (
    PriceSearch.Saved.insert state8131_1031 verified8131_1031 (
    PriceSearch.Saved.insert state8131_1032 verified8131_1032 (
    PriceSearch.Saved.insert state8131_1033 verified8131_1033 (
    PriceSearch.Saved.insert state8131_1034 verified8131_1034 (
    PriceSearch.Saved.insert state8131_1035 verified8131_1035 (
    PriceSearch.Saved.insert state8131_1036 verified8131_1036 (
    PriceSearch.Saved.insert state8131_1037 verified8131_1037 (
    PriceSearch.Saved.insert state8131_1038 verified8131_1038 (
    PriceSearch.Saved.insert state8131_1039 verified8131_1039 (
    PriceSearch.Saved.insert state8131_1040 verified8131_1040 (
    PriceSearch.Saved.insert state8131_1041 verified8131_1041 (
    PriceSearch.Saved.insert state8131_1042 verified8131_1042 (
    PriceSearch.Saved.insert state8131_1043 verified8131_1043 (
    PriceSearch.Saved.insert state8131_1044 verified8131_1044 (
    PriceSearch.Saved.insert state8131_1045 verified8131_1045 (
    PriceSearch.Saved.insert state8131_1046 verified8131_1046 (
    PriceSearch.Saved.insert state8131_1047 verified8131_1047 (
    PriceSearch.Saved.insert state8131_1048 verified8131_1048 (
    PriceSearch.Saved.insert state8131_1049 verified8131_1049 (
    PriceSearch.Saved.insert state8131_1050 verified8131_1050 (
    PriceSearch.Saved.insert state8131_1051 verified8131_1051 (
    PriceSearch.Saved.insert state8131_1052 verified8131_1052 (
    PriceSearch.Saved.insert state8131_1053 verified8131_1053 (
    PriceSearch.Saved.insert state8131_1054 verified8131_1054 (
    PriceSearch.Saved.insert state8131_1055 verified8131_1055 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1282 : state8131_1282.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1282 state8131_1282 (by kernel_check_true)

def state8131_1283 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],224919552⟩

private def saved8131_1283 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1090 verified8131_1090 (
    PriceSearch.Saved.insert state8131_1091 verified8131_1091 (
    PriceSearch.Saved.insert state8131_1092 verified8131_1092 (
    PriceSearch.Saved.insert state8131_1093 verified8131_1093 (
    PriceSearch.Saved.insert state8131_1094 verified8131_1094 (
    PriceSearch.Saved.insert state8131_1095 verified8131_1095 (
    PriceSearch.Saved.insert state8131_1096 verified8131_1096 (
    PriceSearch.Saved.insert state8131_1097 verified8131_1097 (
    PriceSearch.Saved.insert state8131_1098 verified8131_1098 (
    PriceSearch.Saved.insert state8131_1099 verified8131_1099 (
    PriceSearch.Saved.insert state8131_1100 verified8131_1100 (
    PriceSearch.Saved.insert state8131_1101 verified8131_1101 (
    PriceSearch.Saved.insert state8131_1102 verified8131_1102 (
    PriceSearch.Saved.insert state8131_1103 verified8131_1103 (
    PriceSearch.Saved.insert state8131_1104 verified8131_1104 (
    PriceSearch.Saved.insert state8131_1105 verified8131_1105 (
    PriceSearch.Saved.insert state8131_1106 verified8131_1106 (
    PriceSearch.Saved.insert state8131_1107 verified8131_1107 (
    PriceSearch.Saved.insert state8131_1108 verified8131_1108 (
    PriceSearch.Saved.insert state8131_1109 verified8131_1109 (
    PriceSearch.Saved.insert state8131_1110 verified8131_1110 (
    PriceSearch.Saved.insert state8131_1111 verified8131_1111 (
    PriceSearch.Saved.insert state8131_1112 verified8131_1112 (
    PriceSearch.Saved.insert state8131_1113 verified8131_1113 (
    PriceSearch.Saved.insert state8131_1114 verified8131_1114 (
    PriceSearch.Saved.insert state8131_1115 verified8131_1115 (
    PriceSearch.Saved.insert state8131_1116 verified8131_1116 (
    PriceSearch.Saved.insert state8131_1117 verified8131_1117 (
    PriceSearch.Saved.insert state8131_1118 verified8131_1118 (
    PriceSearch.Saved.insert state8131_1119 verified8131_1119 (
    PriceSearch.Saved.insert state8131_1120 verified8131_1120 (
    PriceSearch.Saved.insert state8131_1121 verified8131_1121 (
    PriceSearch.Saved.insert state8131_1122 verified8131_1122 (
    PriceSearch.Saved.insert state8131_1123 verified8131_1123 (
    PriceSearch.Saved.insert state8131_1124 verified8131_1124 (
    PriceSearch.Saved.insert state8131_1125 verified8131_1125 (
    PriceSearch.Saved.insert state8131_1126 verified8131_1126 (
    PriceSearch.Saved.insert state8131_1127 verified8131_1127 (
    PriceSearch.Saved.insert state8131_1128 verified8131_1128 (
    PriceSearch.Saved.insert state8131_1129 verified8131_1129 (
    PriceSearch.Saved.insert state8131_1130 verified8131_1130 (
    PriceSearch.Saved.insert state8131_1131 verified8131_1131 (
    PriceSearch.Saved.insert state8131_1132 verified8131_1132 (
    PriceSearch.Saved.insert state8131_1133 verified8131_1133 (
    PriceSearch.Saved.insert state8131_1134 verified8131_1134 (
    PriceSearch.Saved.insert state8131_1135 verified8131_1135 (
    PriceSearch.Saved.insert state8131_1136 verified8131_1136 (
    PriceSearch.Saved.insert state8131_1137 verified8131_1137 (
    PriceSearch.Saved.insert state8131_1138 verified8131_1138 (
    PriceSearch.Saved.insert state8131_1139 verified8131_1139 (
    PriceSearch.Saved.insert state8131_1140 verified8131_1140 (
    PriceSearch.Saved.insert state8131_1141 verified8131_1141 (
    PriceSearch.Saved.insert state8131_1142 verified8131_1142 (
    PriceSearch.Saved.insert state8131_1143 verified8131_1143 (
    PriceSearch.Saved.insert state8131_1144 verified8131_1144 (
    PriceSearch.Saved.insert state8131_1145 verified8131_1145 (
    PriceSearch.Saved.insert state8131_1146 verified8131_1146 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1283 : state8131_1283.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1283 state8131_1283 (by kernel_check_true)

def state8131_1284 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,4)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1284 : state8131_1284.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1284 (by kernel_check_true)

def state8131_1285 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,5)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1285 : state8131_1285.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1285 (by kernel_check_true)

def state8131_1286 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,6)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1286 : state8131_1286.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1286 (by kernel_check_true)

def state8131_1287 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,7)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1287 : state8131_1287.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1287 (by kernel_check_true)

def state8131_1288 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],178225152⟩

private def saved8131_1288 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1153 verified8131_1153 (
    PriceSearch.Saved.insert state8131_1154 verified8131_1154 (
    PriceSearch.Saved.insert state8131_1155 verified8131_1155 (
    PriceSearch.Saved.insert state8131_1156 verified8131_1156 (
    PriceSearch.Saved.insert state8131_1157 verified8131_1157 (
    PriceSearch.Saved.insert state8131_1158 verified8131_1158 (
    PriceSearch.Saved.insert state8131_1159 verified8131_1159 (
    PriceSearch.Saved.insert state8131_1160 verified8131_1160 (
    PriceSearch.Saved.insert state8131_1161 verified8131_1161 (
    PriceSearch.Saved.insert state8131_1162 verified8131_1162 (
    PriceSearch.Saved.insert state8131_1163 verified8131_1163 (
    PriceSearch.Saved.insert state8131_1164 verified8131_1164 (
    PriceSearch.Saved.insert state8131_1165 verified8131_1165 (
    PriceSearch.Saved.insert state8131_1166 verified8131_1166 (
    PriceSearch.Saved.insert state8131_1167 verified8131_1167 (
    PriceSearch.Saved.insert state8131_1168 verified8131_1168 (
    PriceSearch.Saved.insert state8131_1169 verified8131_1169 (
    PriceSearch.Saved.insert state8131_1170 verified8131_1170 (
    PriceSearch.Saved.insert state8131_1171 verified8131_1171 (
    PriceSearch.Saved.insert state8131_1172 verified8131_1172 (
    PriceSearch.Saved.insert state8131_1173 verified8131_1173 (
    PriceSearch.Saved.insert state8131_1174 verified8131_1174 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))))))))))))

theorem verified8131_1288 : state8131_1288.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1288 state8131_1288 (by kernel_check_true)

def state8131_1289 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],224919552⟩

private def saved8131_1289 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0624 verified8131_0624 (
    PriceSearch.Saved.insert state8131_0625 verified8131_0625 (
    PriceSearch.Saved.insert state8131_0626 verified8131_0626 (
    PriceSearch.Saved.insert state8131_0627 verified8131_0627 (
    PriceSearch.Saved.insert state8131_0628 verified8131_0628 (
    PriceSearch.Saved.insert state8131_0629 verified8131_0629 (
    PriceSearch.Saved.insert state8131_0630 verified8131_0630 (
    PriceSearch.Saved.insert state8131_0631 verified8131_0631 (
    PriceSearch.Saved.insert state8131_0632 verified8131_0632 (
    PriceSearch.Saved.insert state8131_0633 verified8131_0633 (
    PriceSearch.Saved.insert state8131_0634 verified8131_0634 (
    PriceSearch.Saved.insert state8131_0635 verified8131_0635 (
    PriceSearch.Saved.insert state8131_0636 verified8131_0636 (
    PriceSearch.Saved.insert state8131_0637 verified8131_0637 (
    PriceSearch.Saved.insert state8131_0638 verified8131_0638 (
    PriceSearch.Saved.insert state8131_0639 verified8131_0639 (
    PriceSearch.Saved.insert state8131_0640 verified8131_0640 (
    PriceSearch.Saved.insert state8131_0641 verified8131_0641 (
    PriceSearch.Saved.insert state8131_0642 verified8131_0642 (
    PriceSearch.Saved.insert state8131_0643 verified8131_0643 (
    PriceSearch.Saved.insert state8131_0644 verified8131_0644 (
    PriceSearch.Saved.insert state8131_0645 verified8131_0645 (
    PriceSearch.Saved.insert state8131_0646 verified8131_0646 (
    PriceSearch.Saved.insert state8131_0647 verified8131_0647 (
    PriceSearch.Saved.insert state8131_0648 verified8131_0648 (
    PriceSearch.Saved.insert state8131_0649 verified8131_0649 (
    PriceSearch.Saved.insert state8131_0650 verified8131_0650 (
    PriceSearch.Saved.insert state8131_0651 verified8131_0651 (
    PriceSearch.Saved.insert state8131_0652 verified8131_0652 (
    PriceSearch.Saved.insert state8131_0653 verified8131_0653 (
    PriceSearch.Saved.insert state8131_0654 verified8131_0654 (
    PriceSearch.Saved.insert state8131_0655 verified8131_0655 (
    PriceSearch.Saved.insert state8131_0656 verified8131_0656 (
    PriceSearch.Saved.insert state8131_0657 verified8131_0657 (
    PriceSearch.Saved.insert state8131_0658 verified8131_0658 (
    PriceSearch.Saved.insert state8131_0659 verified8131_0659 (
    PriceSearch.Saved.insert state8131_0660 verified8131_0660 (
    PriceSearch.Saved.insert state8131_0661 verified8131_0661 (
    PriceSearch.Saved.insert state8131_0662 verified8131_0662 (
    PriceSearch.Saved.insert state8131_0663 verified8131_0663 (
    PriceSearch.Saved.insert state8131_0664 verified8131_0664 (
    PriceSearch.Saved.insert state8131_0665 verified8131_0665 (
    PriceSearch.Saved.insert state8131_0666 verified8131_0666 (
    PriceSearch.Saved.insert state8131_0667 verified8131_0667 (
    PriceSearch.Saved.insert state8131_0668 verified8131_0668 (
    PriceSearch.Saved.insert state8131_0669 verified8131_0669 (
    PriceSearch.Saved.insert state8131_0670 verified8131_0670 (
    PriceSearch.Saved.insert state8131_0671 verified8131_0671 (
    PriceSearch.Saved.insert state8131_0672 verified8131_0672 (
    PriceSearch.Saved.insert state8131_0673 verified8131_0673 (
    PriceSearch.Saved.insert state8131_0674 verified8131_0674 (
    PriceSearch.Saved.insert state8131_0675 verified8131_0675 (
    PriceSearch.Saved.insert state8131_0676 verified8131_0676 (
    PriceSearch.Saved.insert state8131_0677 verified8131_0677 (
    PriceSearch.Saved.insert state8131_0678 verified8131_0678 (
    PriceSearch.Saved.insert state8131_0679 verified8131_0679 (
    PriceSearch.Saved.insert state8131_0680 verified8131_0680 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1289 : state8131_1289.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1289 state8131_1289 (by kernel_check_true)

def state8131_1290 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,1)],[0,2,3,4,5,6,7],170852352⟩

private def saved8131_1290 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1193 verified8131_1193 (
    PriceSearch.Saved.insert state8131_1194 verified8131_1194 (
    PriceSearch.Saved.insert state8131_1195 verified8131_1195 (
    PriceSearch.Saved.insert state8131_1196 verified8131_1196 (
    PriceSearch.Saved.insert state8131_1197 verified8131_1197 (
    PriceSearch.Saved.insert state8131_1198 verified8131_1198 (
    PriceSearch.Saved.insert state8131_1199 verified8131_1199 (
    PriceSearch.Saved.insert state8131_1200 verified8131_1200 (
    PriceSearch.Saved.insert state8131_1201 verified8131_1201 (
    PriceSearch.Saved.insert state8131_1202 verified8131_1202 (
    PriceSearch.Saved.insert state8131_1203 verified8131_1203 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))

theorem verified8131_1290 : state8131_1290.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1290 state8131_1290 (by kernel_check_true)

def state8131_1291 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,1)],[0,2,3,4,5,6,7],170852352⟩

private def saved8131_1291 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1219 verified8131_1219 (
    PriceSearch.Saved.insert state8131_1220 verified8131_1220 (
    PriceSearch.Saved.insert state8131_1221 verified8131_1221 (
    PriceSearch.Saved.insert state8131_1222 verified8131_1222 (
    PriceSearch.Saved.insert state8131_1223 verified8131_1223 (
    PriceSearch.Saved.insert state8131_1224 verified8131_1224 (
    PriceSearch.Saved.insert state8131_1225 verified8131_1225 (
    PriceSearch.Saved.insert state8131_1226 verified8131_1226 (
    PriceSearch.Saved.insert state8131_1227 verified8131_1227 (
    PriceSearch.Saved.insert state8131_1228 verified8131_1228 (
    PriceSearch.Saved.insert state8131_1229 verified8131_1229 (
    PriceSearch.Saved.insert state8131_1230 verified8131_1230 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))

theorem verified8131_1291 : state8131_1291.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1291 state8131_1291 (by kernel_check_true)

def state8131_1292 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,1)],[0,2,3,4,5,6,7],170852352⟩

private def saved8131_1292 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1205 verified8131_1205 (
    PriceSearch.Saved.insert state8131_1206 verified8131_1206 (
    PriceSearch.Saved.insert state8131_1207 verified8131_1207 (
    PriceSearch.Saved.insert state8131_1208 verified8131_1208 (
    PriceSearch.Saved.insert state8131_1209 verified8131_1209 (
    PriceSearch.Saved.insert state8131_1210 verified8131_1210 (
    PriceSearch.Saved.insert state8131_1211 verified8131_1211 (
    PriceSearch.Saved.insert state8131_1212 verified8131_1212 (
    PriceSearch.Saved.insert state8131_1213 verified8131_1213 (
    PriceSearch.Saved.insert state8131_1214 verified8131_1214 (
    PriceSearch.Saved.insert state8131_1215 verified8131_1215 (
    PriceSearch.Saved.insert state8131_1216 verified8131_1216 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))

theorem verified8131_1292 : state8131_1292.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1292 state8131_1292 (by kernel_check_true)

def state8131_1293 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,1)],[0,2,3,4,5,6,7],170852352⟩

private def saved8131_1293 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1232 verified8131_1232 (
    PriceSearch.Saved.insert state8131_1233 verified8131_1233 (
    PriceSearch.Saved.insert state8131_1234 verified8131_1234 (
    PriceSearch.Saved.insert state8131_1235 verified8131_1235 (
    PriceSearch.Saved.insert state8131_1236 verified8131_1236 (
    PriceSearch.Saved.insert state8131_1237 verified8131_1237 (
    PriceSearch.Saved.insert state8131_1238 verified8131_1238 (
    PriceSearch.Saved.insert state8131_1239 verified8131_1239 (
    PriceSearch.Saved.insert state8131_1240 verified8131_1240 (
    PriceSearch.Saved.insert state8131_1241 verified8131_1241 (
    PriceSearch.Saved.insert state8131_1242 verified8131_1242 (
    PriceSearch.Saved.insert state8131_1243 verified8131_1243 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))

theorem verified8131_1293 : state8131_1293.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1293 state8131_1293 (by kernel_check_true)

def state8131_1294 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,1)],[0,2,3,4,5,6,7],170852352⟩

private def saved8131_1294 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1245 verified8131_1245 (
    PriceSearch.Saved.insert state8131_1246 verified8131_1246 (
    PriceSearch.Saved.insert state8131_1247 verified8131_1247 (
    PriceSearch.Saved.insert state8131_1248 verified8131_1248 (
    PriceSearch.Saved.insert state8131_1249 verified8131_1249 (
    PriceSearch.Saved.insert state8131_1250 verified8131_1250 (
    PriceSearch.Saved.insert state8131_1251 verified8131_1251 (
    PriceSearch.Saved.insert state8131_1252 verified8131_1252 (
    PriceSearch.Saved.insert state8131_1253 verified8131_1253 (
    PriceSearch.Saved.insert state8131_1254 verified8131_1254 (
    PriceSearch.Saved.insert state8131_1255 verified8131_1255 (
    PriceSearch.Saved.insert state8131_1256 verified8131_1256 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))

theorem verified8131_1294 : state8131_1294.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1294 state8131_1294 (by kernel_check_true)

def state8131_1295 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,1)],[0,2,3,4,5,6,7],161021952⟩

private def saved8131_1295 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1258 verified8131_1258 (
    PriceSearch.Saved.insert state8131_1259 verified8131_1259 (
    PriceSearch.Saved.insert state8131_1260 verified8131_1260 (
    PriceSearch.Saved.insert state8131_1261 verified8131_1261 (
    PriceSearch.Saved.insert state8131_1262 verified8131_1262 (
    PriceSearch.Saved.insert state8131_1263 verified8131_1263 (
    PriceSearch.Saved.insert state8131_1264 verified8131_1264 (
    PriceSearch.Saved.insert state8131_1265 verified8131_1265 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))

theorem verified8131_1295 : state8131_1295.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1295 state8131_1295 (by kernel_check_true)

def state8131_1296 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,9)],[0,2,3,4,5,6,7],115802112⟩

private def saved8131_1296 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1268 verified8131_1268 (
    PriceSearch.Saved.insert state8131_1269 verified8131_1269 (
    PriceSearch.Saved.insert state8131_1270 verified8131_1270 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_1296 : state8131_1296.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1296 state8131_1296 (by kernel_check_true)

def state8131_1297 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,2)],[0,2,3,4,5,6,7],115802112⟩

private def saved8131_1297 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1267 verified8131_1267 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1297 : state8131_1297.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1297 state8131_1297 (by kernel_check_true)

def state8131_1298 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,4)],[0,2,3,4,5,6,7],109903872⟩

private def saved8131_1298 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1271 verified8131_1271 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1298 : state8131_1298.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1298 state8131_1298 (by kernel_check_true)

def state8131_1299 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,5)],[0,2,3,4,5,6,7],109903872⟩

private def saved8131_1299 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1272 verified8131_1272 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1299 : state8131_1299.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1299 state8131_1299 (by kernel_check_true)

def state8131_1300 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,6)],[0,2,3,4,5,6,7],109903872⟩

private def saved8131_1300 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1273 verified8131_1273 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1300 : state8131_1300.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1300 state8131_1300 (by kernel_check_true)

def state8131_1301 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,7)],[0,2,3,4,5,6,7],109903872⟩

private def saved8131_1301 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1274 verified8131_1274 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1301 : state8131_1301.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1301 state8131_1301 (by kernel_check_true)

def state8131_1302 : PriceSearch.SearchPosition := ⟨7,11,[(1,9,10)],[0,2,3,4,5,6,7],113590272⟩

theorem verified8131_1302 : state8131_1302.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1302 (by kernel_check_true)

def state8131_1303 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,2)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8131_1303 : state8131_1303.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1303 (by kernel_check_true)

def state8131_1304 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,9)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1304 : state8131_1304.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1304 (by kernel_check_true)

def state8131_1305 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,9)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1305 : state8131_1305.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1305 (by kernel_check_true)

def state8131_1306 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,9)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1306 : state8131_1306.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1306 (by kernel_check_true)

def state8131_1307 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,9)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1307 : state8131_1307.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1307 (by kernel_check_true)

def state8131_1308 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,2)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8131_1308 : state8131_1308.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1308 (by kernel_check_true)

def state8131_1309 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8131_1309 : state8131_1309.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1309 (by kernel_check_true)

def state8131_1310 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,9)],[0,2,3,4,5,6,7],113344512⟩

theorem verified8131_1310 : state8131_1310.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1310 (by kernel_check_true)

def state8131_1311 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8131_1311 : state8131_1311.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1311 (by kernel_check_true)

def state8131_1312 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,2)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1312 : state8131_1312.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1312 (by kernel_check_true)

def state8131_1313 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,2)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1313 : state8131_1313.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1313 (by kernel_check_true)

def state8131_1314 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,2)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1314 : state8131_1314.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1314 (by kernel_check_true)

def state8131_1315 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,2)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1315 : state8131_1315.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1315 (by kernel_check_true)

def state8131_1316 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,4)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8131_1316 : state8131_1316.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1316 (by kernel_check_true)

def state8131_1317 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,5)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8131_1317 : state8131_1317.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1317 (by kernel_check_true)

def state8131_1318 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,6)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8131_1318 : state8131_1318.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1318 (by kernel_check_true)

def state8131_1319 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,7)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8131_1319 : state8131_1319.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1319 (by kernel_check_true)

def state8131_1320 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,4)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1320 : state8131_1320.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1320 (by kernel_check_true)

def state8131_1321 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,9)],[0,2,3,4,5,6,7],115802112⟩

private def saved8131_1321 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1266 verified8131_1266 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_1321 : state8131_1321.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1321 state8131_1321 (by kernel_check_true)

def state8131_1322 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,5)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1322 : state8131_1322.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1322 (by kernel_check_true)

def state8131_1323 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,7)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1323 : state8131_1323.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1323 (by kernel_check_true)

def state8131_1324 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,6)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1324 : state8131_1324.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1324 (by kernel_check_true)

def state8131_1325 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,8)],[0,2,3,4,5,6,7],113836032⟩

theorem verified8131_1325 : state8131_1325.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1325 (by kernel_check_true)

def state8131_1326 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,3)],[0,2,3,4,5,6,7],111378432⟩

theorem verified8131_1326 : state8131_1326.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1326 (by kernel_check_true)

def state8131_1327 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,7)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1327 : state8131_1327.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1327 (by kernel_check_true)

def state8131_1328 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,6)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1328 : state8131_1328.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1328 (by kernel_check_true)

def state8131_1329 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,6)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1329 : state8131_1329.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1329 (by kernel_check_true)

def state8131_1330 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,4)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1330 : state8131_1330.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1330 (by kernel_check_true)

def state8131_1331 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,5)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1331 : state8131_1331.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1331 (by kernel_check_true)

def state8131_1332 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,7)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1332 : state8131_1332.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1332 (by kernel_check_true)

def state8131_1333 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,5)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1333 : state8131_1333.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1333 (by kernel_check_true)

def state8131_1334 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,4)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1334 : state8131_1334.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1334 (by kernel_check_true)

def state8131_1335 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,3)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1335 : state8131_1335.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1335 (by kernel_check_true)

def state8131_1336 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,3)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1336 : state8131_1336.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1336 (by kernel_check_true)

def state8131_1337 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,3)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1337 : state8131_1337.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1337 (by kernel_check_true)

def state8131_1338 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,3)],[0,2,3,4,5,6,7],109903872⟩

theorem verified8131_1338 : state8131_1338.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1338 (by kernel_check_true)

def state8131_1339 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,3)],[0,2,3,4,5,6,7],115802112⟩

theorem verified8131_1339 : state8131_1339.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1339 (by kernel_check_true)

def state8131_1340 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,6)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8131_1340 : state8131_1340.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1340 (by kernel_check_true)

def state8131_1341 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,7)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8131_1341 : state8131_1341.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1341 (by kernel_check_true)

def state8131_1342 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8131_1342 : state8131_1342.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1342 (by kernel_check_true)

def state8131_1343 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8131_1343 : state8131_1343.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1343 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

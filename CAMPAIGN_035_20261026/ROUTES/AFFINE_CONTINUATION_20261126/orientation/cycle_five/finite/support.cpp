// Enumerate cut subspaces in eight Boolean coordinates by unique RREF bases.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <functional>
#include <map>
#include <vector>
using namespace std;
int main(){
 const array<int,8> sup={102,105,170,15,240,85,150,153};
 int cost[256]={};
 for(int x=0;x<256;x++)for(int s:sup)cost[x]=max(cost[x],__builtin_popcount((unsigned)(x&s)));
 long long all=0,totalbad=0;
 for(int r=1;r<=8;r++){
  int bad=0,full=0,maxscaled=0;
  for(int pivots=0;pivots<256;pivots++){
   if(__builtin_popcount((unsigned)pivots)!=r)continue;
   vector<int> axes;for(int k=0;k<8;k++)if(pivots&(1<<k))axes.push_back(k);
   int rows[8]={},states[256]={};
   function<void(int,int)> rec=[&](int d,int seen){
    if(d==r){all++;if(seen!=255)return;full++;int sum=0;for(int i=0;i<(1<<r);i++)sum+=cost[states[i]];maxscaled=max(maxscaled,sum);
     if(sum*5>16*(1<<r)){bad++;}return;}
    int opts=(~pivots)&255&(255-(2*(1<<axes[d])-1));
    for(int m=opts;;m=(m-1)&opts){
     int val=m|(1<<axes[d]);rows[d]=val;for(int a=0;a<(1<<d);a++)states[a+(1<<d)]=states[a]^val;
     rec(d+1,seen|val);if(!m)break;
    }
   };rec(0,0);
  }totalbad+=bad;cout<<r<<" full "<<full<<" bad "<<bad<<" max "<<maxscaled<<"/"<<(1<<r)<<"\n";
 }cout<<all<<" nonzero spaces; total bad "<<totalbad<<"\n";
}

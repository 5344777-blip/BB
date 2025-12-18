#include "..\..\Filters\BreakBaseFiltersSuper.mqh"


class CBreakETHUSD_FiltersSuper : public CBreakBaseFiltersSuper
{
   public: CBreakETHUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

   protected: virtual void SetThreshold()
   {
      _stopMinus = test1;
      _stopPlus = INT_MIN;
      _stopMix = INT_MIN;
      _tradeMinus = INT_MAX;
      _tradePlus = INT_MAX;
      _tradeMix = INT_MAX;
      _maxMinus = INT_MAX;
      _maxPLus = INT_MAX;
   }

   public: virtual void AddSubTest()
   {
At(43).AddSubTest(-1,-1946.9284,SIGN_LESS,1);
At(124).AddSubTest(-1,0.673,SIGN_LESS,1);
At(125).AddSubTest(-1,-0.2965,SIGN_LESS,1);
At(19).AddSubTest(-1,-573.416,SIGN_LESS,1);
At(52).AddSubTest(-1,-573.416,SIGN_LESS,1);
At(57).AddSubTest(-1,33.5128,SIGN_LESS,1);
At(71).AddSubTest(-1,240.8712,SIGN_LESS,1);
At(102).AddSubTest(-1,90.3805,SIGN_LESS,1);
At(33).AddSubTest(-1,-16.116,SIGN_LESS,1);
At(73).AddSubTest(-1,381.7818,SIGN_LESS,1);
At(48).AddSubTest(-1,-43.7971,SIGN_LESS,1);
At(43).AddSubTest(-1,-1946.9284,SIGN_LESS,2);
At(124).AddSubTest(-1,0.673,SIGN_LESS,2);
At(125).AddSubTest(-1,-0.2965,SIGN_LESS,2);
At(19).AddSubTest(-1,-573.416,SIGN_LESS,2);
At(52).AddSubTest(-1,-573.416,SIGN_LESS,2);
At(57).AddSubTest(-1,33.5128,SIGN_LESS,2);
At(71).AddSubTest(-1,240.8712,SIGN_LESS,2);
At(102).AddSubTest(-1,90.3805,SIGN_LESS,2);
At(33).AddSubTest(-1,-16.116,SIGN_LESS,2);
At(73).AddSubTest(-1,381.7818,SIGN_LESS,2);
At(48).AddSubTest(-1,-43.7971,SIGN_LESS,2);
At(43).AddSubTest(-1,-1946.9284,SIGN_LESS,3);
At(124).AddSubTest(-1,0.673,SIGN_LESS,3);
At(125).AddSubTest(-1,-0.2965,SIGN_LESS,3);
At(19).AddSubTest(-1,-573.416,SIGN_LESS,3);
At(52).AddSubTest(-1,-573.416,SIGN_LESS,3);
At(57).AddSubTest(-1,33.5128,SIGN_LESS,3);
At(71).AddSubTest(-1,240.8712,SIGN_LESS,3);
At(102).AddSubTest(-1,90.3805,SIGN_LESS,3);
At(33).AddSubTest(-1,-16.116,SIGN_LESS,3);
At(73).AddSubTest(-1,381.7818,SIGN_LESS,3);
At(48).AddSubTest(-1,-43.7971,SIGN_LESS,3);
At(43).AddSubTest(-1,-1946.9284,SIGN_LESS,4);
At(124).AddSubTest(-1,0.673,SIGN_LESS,4);
At(125).AddSubTest(-1,-0.2965,SIGN_LESS,4);
At(19).AddSubTest(-1,-573.416,SIGN_LESS,4);
At(52).AddSubTest(-1,-573.416,SIGN_LESS,4);
At(57).AddSubTest(-1,33.5128,SIGN_LESS,4);
At(71).AddSubTest(-1,240.8712,SIGN_LESS,4);
At(102).AddSubTest(-1,90.3805,SIGN_LESS,4);
At(33).AddSubTest(-1,-16.116,SIGN_LESS,4);
At(73).AddSubTest(-1,381.7818,SIGN_LESS,4);
At(48).AddSubTest(-1,-43.7971,SIGN_LESS,4);
At(43).AddSubTest(-1,-1946.9284,SIGN_LESS,5);
At(124).AddSubTest(-1,0.673,SIGN_LESS,5);
At(125).AddSubTest(-1,-0.2965,SIGN_LESS,5);
At(19).AddSubTest(-1,-573.416,SIGN_LESS,5);
At(52).AddSubTest(-1,-573.416,SIGN_LESS,5);
At(57).AddSubTest(-1,33.5128,SIGN_LESS,5);
At(71).AddSubTest(-1,240.8712,SIGN_LESS,5);
At(102).AddSubTest(-1,90.3805,SIGN_LESS,5);
At(33).AddSubTest(-1,-16.116,SIGN_LESS,5);
At(73).AddSubTest(-1,381.7818,SIGN_LESS,5);
At(48).AddSubTest(-1,-43.7971,SIGN_LESS,5);
At(36).AddSubTest(-1,1159.3107,SIGN_MORE,1);
At(51).AddSubTest(-1,1946.9284,SIGN_MORE,1);
At(47).AddSubTest(-1,0.2761,SIGN_MORE,1);
At(163).AddSubTest(-1,0.2743,SIGN_MORE,1);
At(89).AddSubTest(-1,53.1282,SIGN_MORE,1);
At(37).AddSubTest(-1,1986.7359,SIGN_MORE,1);
At(38).AddSubTest(-1,24.665,SIGN_MORE,1);
At(28).AddSubTest(-1,1015.117,SIGN_MORE,1);
At(27).AddSubTest(-1,415.0388,SIGN_MORE,1);
At(24).AddSubTest(-1,41.8075,SIGN_MORE,1);
At(36).AddSubTest(-1,1159.3107,SIGN_MORE,2);
At(51).AddSubTest(-1,1946.9284,SIGN_MORE,2);
At(47).AddSubTest(-1,0.2761,SIGN_MORE,2);
At(163).AddSubTest(-1,0.2743,SIGN_MORE,2);
At(89).AddSubTest(-1,53.1282,SIGN_MORE,2);
At(37).AddSubTest(-1,1986.7359,SIGN_MORE,2);
At(38).AddSubTest(-1,24.665,SIGN_MORE,2);
At(28).AddSubTest(-1,1015.117,SIGN_MORE,2);
At(27).AddSubTest(-1,415.0388,SIGN_MORE,2);
At(24).AddSubTest(-1,41.8075,SIGN_MORE,2);
At(36).AddSubTest(-1,1159.3107,SIGN_MORE,3);
At(51).AddSubTest(-1,1946.9284,SIGN_MORE,3);
At(47).AddSubTest(-1,0.2761,SIGN_MORE,3);
At(163).AddSubTest(-1,0.2743,SIGN_MORE,3);
At(89).AddSubTest(-1,53.1282,SIGN_MORE,3);
At(37).AddSubTest(-1,1986.7359,SIGN_MORE,3);
At(38).AddSubTest(-1,24.665,SIGN_MORE,3);
At(28).AddSubTest(-1,1015.117,SIGN_MORE,3);
At(27).AddSubTest(-1,415.0388,SIGN_MORE,3);
At(24).AddSubTest(-1,41.8075,SIGN_MORE,3);
At(36).AddSubTest(-1,1159.3107,SIGN_MORE,4);
At(51).AddSubTest(-1,1946.9284,SIGN_MORE,4);
At(47).AddSubTest(-1,0.2761,SIGN_MORE,4);
At(163).AddSubTest(-1,0.2743,SIGN_MORE,4);
At(89).AddSubTest(-1,53.1282,SIGN_MORE,4);
At(37).AddSubTest(-1,1986.7359,SIGN_MORE,4);
At(38).AddSubTest(-1,24.665,SIGN_MORE,4);
At(28).AddSubTest(-1,1015.117,SIGN_MORE,4);
At(27).AddSubTest(-1,415.0388,SIGN_MORE,4);
At(24).AddSubTest(-1,41.8075,SIGN_MORE,4);
At(36).AddSubTest(-1,1159.3107,SIGN_MORE,5);
At(51).AddSubTest(-1,1946.9284,SIGN_MORE,5);
At(47).AddSubTest(-1,0.2761,SIGN_MORE,5);
At(163).AddSubTest(-1,0.2743,SIGN_MORE,5);
At(89).AddSubTest(-1,53.1282,SIGN_MORE,5);
At(37).AddSubTest(-1,1986.7359,SIGN_MORE,5);
At(38).AddSubTest(-1,24.665,SIGN_MORE,5);
At(28).AddSubTest(-1,1015.117,SIGN_MORE,5);
At(27).AddSubTest(-1,415.0388,SIGN_MORE,5);
At(24).AddSubTest(-1,41.8075,SIGN_MORE,5);

   };
};


CBreakETHUSD_FiltersSuper::CBreakETHUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBreakBaseFiltersSuper(ptrFilterAll)
{

};

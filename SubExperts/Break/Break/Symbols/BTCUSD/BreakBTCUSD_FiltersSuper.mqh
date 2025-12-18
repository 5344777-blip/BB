#include "..\..\Filters\BreakBaseFiltersSuper.mqh"


class CBreakBTCUSD_FiltersSuper : public CBreakBaseFiltersSuper
{
   public: CBreakBTCUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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
At(43).AddSubTest(-1,-2061.6274,SIGN_LESS,1);
At(124).AddSubTest(-1,0.9526,SIGN_LESS,1);
At(125).AddSubTest(-1,0.2597,SIGN_LESS,1);
At(47).AddSubTest(-1,-2.9334,SIGN_LESS,1);
At(163).AddSubTest(-1,-2.7687,SIGN_LESS,1);
At(19).AddSubTest(-1,-579.6966,SIGN_LESS,1);
At(52).AddSubTest(-1,-580.3019,SIGN_LESS,1);
At(57).AddSubTest(-1,43.3077,SIGN_LESS,1);
At(98).AddSubTest(-1,0.5897,SIGN_LESS,1);
At(123).AddSubTest(-1,2.6672,SIGN_LESS,1);
At(73).AddSubTest(-1,389.6616,SIGN_LESS,1);
At(43).AddSubTest(-1,-2061.6274,SIGN_LESS,2);
At(124).AddSubTest(-1,0.9526,SIGN_LESS,2);
At(125).AddSubTest(-1,0.2597,SIGN_LESS,2);
At(47).AddSubTest(-1,-2.9334,SIGN_LESS,2);
At(163).AddSubTest(-1,-2.7687,SIGN_LESS,2);
At(19).AddSubTest(-1,-579.6966,SIGN_LESS,2);
At(52).AddSubTest(-1,-580.3019,SIGN_LESS,2);
At(57).AddSubTest(-1,43.3077,SIGN_LESS,2);
At(98).AddSubTest(-1,0.5897,SIGN_LESS,2);
At(123).AddSubTest(-1,2.6672,SIGN_LESS,2);
At(73).AddSubTest(-1,389.6616,SIGN_LESS,2);
At(43).AddSubTest(-1,-2061.6274,SIGN_LESS,3);
At(124).AddSubTest(-1,0.9526,SIGN_LESS,3);
At(125).AddSubTest(-1,0.2597,SIGN_LESS,3);
At(47).AddSubTest(-1,-2.9334,SIGN_LESS,3);
At(163).AddSubTest(-1,-2.7687,SIGN_LESS,3);
At(19).AddSubTest(-1,-579.6966,SIGN_LESS,3);
At(52).AddSubTest(-1,-580.3019,SIGN_LESS,3);
At(57).AddSubTest(-1,43.3077,SIGN_LESS,3);
At(98).AddSubTest(-1,0.5897,SIGN_LESS,3);
At(123).AddSubTest(-1,2.6672,SIGN_LESS,3);
At(73).AddSubTest(-1,389.6616,SIGN_LESS,3);
At(43).AddSubTest(-1,-2061.6274,SIGN_LESS,4);
At(124).AddSubTest(-1,0.9526,SIGN_LESS,4);
At(125).AddSubTest(-1,0.2597,SIGN_LESS,4);
At(47).AddSubTest(-1,-2.9334,SIGN_LESS,4);
At(163).AddSubTest(-1,-2.7687,SIGN_LESS,4);
At(19).AddSubTest(-1,-579.6966,SIGN_LESS,4);
At(52).AddSubTest(-1,-580.3019,SIGN_LESS,4);
At(57).AddSubTest(-1,43.3077,SIGN_LESS,4);
At(98).AddSubTest(-1,0.5897,SIGN_LESS,4);
At(123).AddSubTest(-1,2.6672,SIGN_LESS,4);
At(73).AddSubTest(-1,389.6616,SIGN_LESS,4);
At(43).AddSubTest(-1,-2061.6274,SIGN_LESS,5);
At(124).AddSubTest(-1,0.9526,SIGN_LESS,5);
At(125).AddSubTest(-1,0.2597,SIGN_LESS,5);
At(47).AddSubTest(-1,-2.9334,SIGN_LESS,5);
At(163).AddSubTest(-1,-2.7687,SIGN_LESS,5);
At(19).AddSubTest(-1,-579.6966,SIGN_LESS,5);
At(52).AddSubTest(-1,-580.3019,SIGN_LESS,5);
At(57).AddSubTest(-1,43.3077,SIGN_LESS,5);
At(98).AddSubTest(-1,0.5897,SIGN_LESS,5);
At(123).AddSubTest(-1,2.6672,SIGN_LESS,5);
At(73).AddSubTest(-1,389.6616,SIGN_LESS,5);
At(51).AddSubTest(-1,2061.6274,SIGN_MORE,1);
At(96).AddSubTest(-1,3167.7046,SIGN_MORE,1);
At(89).AddSubTest(-1,53.0769,SIGN_MORE,1);
At(37).AddSubTest(-1,1958.099,SIGN_MORE,1);
At(38).AddSubTest(-1,24.4082,SIGN_MORE,1);
At(82).AddSubTest(-1,2.0561,SIGN_MORE,1);
At(112).AddSubTest(-1,0.1669,SIGN_MORE,1);
At(73).AddSubTest(-1,1759.0447,SIGN_MORE,1);
At(160).AddSubTest(-1,4.0236,SIGN_MORE,1);
At(48).AddSubTest(-1,1011.8352,SIGN_MORE,1);
At(51).AddSubTest(-1,2061.6274,SIGN_MORE,2);
At(96).AddSubTest(-1,3167.7046,SIGN_MORE,2);
At(89).AddSubTest(-1,53.0769,SIGN_MORE,2);
At(37).AddSubTest(-1,1958.099,SIGN_MORE,2);
At(38).AddSubTest(-1,24.4082,SIGN_MORE,2);
At(82).AddSubTest(-1,2.0561,SIGN_MORE,2);
At(112).AddSubTest(-1,0.1669,SIGN_MORE,2);
At(73).AddSubTest(-1,1759.0447,SIGN_MORE,2);
At(160).AddSubTest(-1,4.0236,SIGN_MORE,2);
At(48).AddSubTest(-1,1011.8352,SIGN_MORE,2);
At(51).AddSubTest(-1,2061.6274,SIGN_MORE,3);
At(96).AddSubTest(-1,3167.7046,SIGN_MORE,3);
At(89).AddSubTest(-1,53.0769,SIGN_MORE,3);
At(37).AddSubTest(-1,1958.099,SIGN_MORE,3);
At(38).AddSubTest(-1,24.4082,SIGN_MORE,3);
At(82).AddSubTest(-1,2.0561,SIGN_MORE,3);
At(112).AddSubTest(-1,0.1669,SIGN_MORE,3);
At(73).AddSubTest(-1,1759.0447,SIGN_MORE,3);
At(160).AddSubTest(-1,4.0236,SIGN_MORE,3);
At(48).AddSubTest(-1,1011.8352,SIGN_MORE,3);
At(51).AddSubTest(-1,2061.6274,SIGN_MORE,4);
At(96).AddSubTest(-1,3167.7046,SIGN_MORE,4);
At(89).AddSubTest(-1,53.0769,SIGN_MORE,4);
At(37).AddSubTest(-1,1958.099,SIGN_MORE,4);
At(38).AddSubTest(-1,24.4082,SIGN_MORE,4);
At(82).AddSubTest(-1,2.0561,SIGN_MORE,4);
At(112).AddSubTest(-1,0.1669,SIGN_MORE,4);
At(73).AddSubTest(-1,1759.0447,SIGN_MORE,4);
At(160).AddSubTest(-1,4.0236,SIGN_MORE,4);
At(48).AddSubTest(-1,1011.8352,SIGN_MORE,4);
At(51).AddSubTest(-1,2061.6274,SIGN_MORE,5);
At(96).AddSubTest(-1,3167.7046,SIGN_MORE,5);
At(89).AddSubTest(-1,53.0769,SIGN_MORE,5);
At(37).AddSubTest(-1,1958.099,SIGN_MORE,5);
At(38).AddSubTest(-1,24.4082,SIGN_MORE,5);
At(82).AddSubTest(-1,2.0561,SIGN_MORE,5);
At(112).AddSubTest(-1,0.1669,SIGN_MORE,5);
At(73).AddSubTest(-1,1759.0447,SIGN_MORE,5);
At(160).AddSubTest(-1,4.0236,SIGN_MORE,5);
At(48).AddSubTest(-1,1011.8352,SIGN_MORE,5);

   };
};


CBreakBTCUSD_FiltersSuper::CBreakBTCUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBreakBaseFiltersSuper(ptrFilterAll)
{
};

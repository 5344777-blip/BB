#include "..\..\Filters\BackSpecialM5BaseFiltersSuper.mqh"


class CBackSpecialM5BTCUSD_FiltersSuper : public CBackSpecialM5BaseFiltersSuper
{
   public: CBackSpecialM5BTCUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

   protected: virtual void SetThreshold()
   {
      _stopMinus = INT_MIN;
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
//At(5).AddSubTest(-1,-86.5259,SIGN_LESS,1);
//At(0).AddSubTest(-1,835.4709,SIGN_MORE,1);
//At(19).AddSubTest(-1,877.9787,SIGN_MORE,1);
//At(6).AddSubTest(-1,0.0275,SIGN_MORE,1);
//
//At(5).AddSubTest(-1,-86.5259,SIGN_LESS,2);
//At(0).AddSubTest(-1,835.4709,SIGN_MORE,2);
//At(19).AddSubTest(-1,877.9787,SIGN_MORE,2);
//At(6).AddSubTest(-1,0.0275,SIGN_MORE,2);
//
//At(5).AddSubTest(-1,-86.5259,SIGN_LESS,3);
//At(0).AddSubTest(-1,835.4709,SIGN_MORE,3);
//At(19).AddSubTest(-1,877.9787,SIGN_MORE,3);
//At(6).AddSubTest(-1,0.0275,SIGN_MORE,3);
//
//At(5).AddSubTest(-1,-86.5259,SIGN_LESS,4);
//At(0).AddSubTest(-1,835.4709,SIGN_MORE,4);
//At(19).AddSubTest(-1,877.9787,SIGN_MORE,4);
//At(6).AddSubTest(-1,0.0275,SIGN_MORE,4);
//
//At(5).AddSubTest(-1,-86.5259,SIGN_LESS,5);
//At(0).AddSubTest(-1,835.4709,SIGN_MORE,5);
//At(19).AddSubTest(-1,877.9787,SIGN_MORE,5);
//At(6).AddSubTest(-1,0.0275,SIGN_MORE,5);
   };
};


CBackSpecialM5BTCUSD_FiltersSuper::CBackSpecialM5BTCUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBackSpecialM5BaseFiltersSuper(ptrFilterAll)
{
};

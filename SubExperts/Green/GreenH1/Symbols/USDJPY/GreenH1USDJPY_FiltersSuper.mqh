#include "..\..\Filters\GreenH1BaseFiltersSuper.mqh"


class CGreenH1USDJPY_FiltersSuper : public CGreenH1BaseFiltersSuper
{
   public: CGreenH1USDJPY_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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

   };
};


CGreenH1USDJPY_FiltersSuper::CGreenH1USDJPY_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CGreenH1BaseFiltersSuper(ptrFilterAll)
{
};

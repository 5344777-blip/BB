#include "..\..\Filters\MA240BaseFiltersSuper.mqh"


class CMA240WTI_FiltersSuper : public CMA240BaseFiltersSuper
{
   public: CMA240WTI_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CMA240WTI_FiltersSuper::CMA240WTI_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CMA240BaseFiltersSuper(ptrFilterAll)
{
};

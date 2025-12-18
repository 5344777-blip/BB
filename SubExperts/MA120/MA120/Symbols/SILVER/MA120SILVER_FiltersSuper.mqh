#include "..\..\Filters\MA120BaseFiltersSuper.mqh"


class CMA120SILVER_FiltersSuper : public CMA120BaseFiltersSuper
{
   public: CMA120SILVER_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CMA120SILVER_FiltersSuper::CMA120SILVER_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CMA120BaseFiltersSuper(ptrFilterAll)
{
};

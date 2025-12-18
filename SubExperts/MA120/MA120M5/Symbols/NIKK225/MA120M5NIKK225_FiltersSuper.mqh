#include "..\..\Filters\MA120M5BaseFiltersSuper.mqh"


class CMA120M5NIKK225_FiltersSuper : public CMA120M5BaseFiltersSuper
{
   public: CMA120M5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CMA120M5NIKK225_FiltersSuper::CMA120M5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CMA120M5BaseFiltersSuper(ptrFilterAll)
{
};

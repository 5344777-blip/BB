#include "..\..\Filters\MA240M5BaseFiltersSuper.mqh"


class CMA240M5NIKK225_FiltersSuper : public CMA240M5BaseFiltersSuper
{
   public: CMA240M5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CMA240M5NIKK225_FiltersSuper::CMA240M5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CMA240M5BaseFiltersSuper(ptrFilterAll)
{
};

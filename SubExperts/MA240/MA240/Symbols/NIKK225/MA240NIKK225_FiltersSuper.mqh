#include "..\..\Filters\MA240BaseFiltersSuper.mqh"


class CMA240NIKK225_FiltersSuper : public CMA240BaseFiltersSuper
{
   public: CMA240NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CMA240NIKK225_FiltersSuper::CMA240NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CMA240BaseFiltersSuper(ptrFilterAll)
{
};

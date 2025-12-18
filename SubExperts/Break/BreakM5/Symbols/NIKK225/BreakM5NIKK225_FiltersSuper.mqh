#include "..\..\Filters\BreakM5BaseFiltersSuper.mqh"


class CBreakM5NIKK225_FiltersSuper : public CBreakM5BaseFiltersSuper
{
   public: CBreakM5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CBreakM5NIKK225_FiltersSuper::CBreakM5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBreakM5BaseFiltersSuper(ptrFilterAll)
{
};

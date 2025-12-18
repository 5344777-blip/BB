#include "..\..\Filters\BreakBaseFiltersSuper.mqh"


class CBreakNIKK225_FiltersSuper : public CBreakBaseFiltersSuper
{
   public: CBreakNIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CBreakNIKK225_FiltersSuper::CBreakNIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBreakBaseFiltersSuper(ptrFilterAll)
{
};

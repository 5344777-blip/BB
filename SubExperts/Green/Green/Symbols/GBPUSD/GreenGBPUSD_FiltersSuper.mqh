#include "..\..\Filters\GreenBaseFiltersSuper.mqh"


class CGreenGBPUSD_FiltersSuper : public CGreenBaseFiltersSuper
{
   public: CGreenGBPUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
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


CGreenGBPUSD_FiltersSuper::CGreenGBPUSD_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CGreenBaseFiltersSuper(ptrFilterAll)
{
};

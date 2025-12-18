#include "..\..\Filters\BBM5BaseFiltersSuper.mqh"


class CBBM5EURCHF_FiltersSuper : public CBBM5BaseFiltersSuper
{
   public: CBBM5EURCHF_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CBBM5EURCHF_FiltersSuper::CBBM5EURCHF_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBBM5BaseFiltersSuper(ptrFilterAll)
{
};

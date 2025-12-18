#include "..\..\Filters\BBH1BaseFiltersSuper.mqh"


class CBBH1NIKK225_FiltersSuper : public CBBH1BaseFiltersSuper
{
   public: CBBH1NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CBBH1NIKK225_FiltersSuper::CBBH1NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBBH1BaseFiltersSuper(ptrFilterAll)
{
};

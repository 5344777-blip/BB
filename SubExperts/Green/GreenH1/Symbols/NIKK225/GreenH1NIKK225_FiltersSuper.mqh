#include "..\..\Filters\GreenH1BaseFiltersSuper.mqh"


class CGreenH1NIKK225_FiltersSuper : public CGreenH1BaseFiltersSuper
{
   public: CGreenH1NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CGreenH1NIKK225_FiltersSuper::CGreenH1NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CGreenH1BaseFiltersSuper(ptrFilterAll)
{
};

#include "..\..\Filters\GreenM5BaseFiltersSuper.mqh"


class CGreenM5NIKK225_FiltersSuper : public CGreenM5BaseFiltersSuper
{
   public: CGreenM5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CGreenM5NIKK225_FiltersSuper::CGreenM5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CGreenM5BaseFiltersSuper(ptrFilterAll)
{
};

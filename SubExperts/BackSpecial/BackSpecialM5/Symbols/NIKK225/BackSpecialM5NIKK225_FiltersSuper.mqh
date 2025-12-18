#include "..\..\Filters\BackSpecialM5BaseFiltersSuper.mqh"


class CBackSpecialM5NIKK225_FiltersSuper : public CBackSpecialM5BaseFiltersSuper
{
   public: CBackSpecialM5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);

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


CBackSpecialM5NIKK225_FiltersSuper::CBackSpecialM5NIKK225_FiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):CBackSpecialM5BaseFiltersSuper(ptrFilterAll)
{
};

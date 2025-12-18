#include "OptObj_BaseFilter.mqh"


class COptObj_BaseFilterAll:public COptObj_BaseFilter
{
   public: COptObj_BaseFilterAll();
   public: virtual void AddSubTest(){};
   public: void SetThreshold();
};


COptObj_BaseFilterAll::COptObj_BaseFilterAll()
{
   _filterType = FILTERS_ALL;
   SetMode();
};


void COptObj_BaseFilterAll::SetThreshold()
{
   _stopMinus = INT_MIN;
   _stopPlus = INT_MIN;
   _stopMix = INT_MIN;
   _tradeMinus = INT_MAX;
   _tradePlus = INT_MAX;
   _tradeMix = INT_MAX;
   _maxMinus = INT_MAX;
   _maxPLus = INT_MAX;
};

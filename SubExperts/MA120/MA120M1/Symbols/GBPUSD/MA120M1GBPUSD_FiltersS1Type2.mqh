#include "..\..\Filters\MA120M1BaseFilters.mqh"


class CMA120M1GBPUSD_FiltersS1Type2 : public CMA120M1BaseFilters

{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -0.1;
            _stopPlus = INT_MIN;
            _stopMix = INT_MIN;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -0.1;
            _stopPlus = INT_MIN;
            _stopMix = INT_MIN;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

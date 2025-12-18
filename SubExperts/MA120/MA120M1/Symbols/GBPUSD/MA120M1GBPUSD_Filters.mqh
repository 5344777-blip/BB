#include "..\..\Filters\MA120M1BaseFilters.mqh"


class CMA120M1GBPUSD_Filters : public CMA120M1BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
         _stopMinus = -10;
         _stopPlus = 16;
         _stopMix = 0.2;
         _tradeMinus = INT_MAX;
         _tradePlus = INT_MAX;
         _tradeMix = INT_MAX;
         _maxMinus = 25;
         _maxPLus = 48;
         break;

      case NORMAL_QUALITY :
         _stopMinus = -20;
         _stopPlus = 9;
         _stopMix = -0.6;
         _tradeMinus = -10;
         _tradePlus = 34;
         _tradeMix = 0.45;
         _maxMinus = 25;
         _maxPLus = 48;
         break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

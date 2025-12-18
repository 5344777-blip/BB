#include "..\..\Filters\MA120M1BaseFilters.mqh"


class CMA120M1GBPJPY_Filters : public CMA120M1BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
         _stopMinus = -8;
         _stopPlus = 26;
         _stopMix = 0.4;
         _tradeMinus = INT_MAX;
         _tradePlus = INT_MAX;
         _tradeMix = INT_MAX;
         _maxMinus = 20.5;
         _maxPLus = 46;
         break;

      case NORMAL_QUALITY :
         _stopMinus = -15;
         _stopPlus = 9.5;
         _stopMix = -0.7;
         _tradeMinus = -5;
         _tradePlus = 36;
         _tradeMix = 0.7;
         _maxMinus = 20.5;
         _maxPLus = 46;
         break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

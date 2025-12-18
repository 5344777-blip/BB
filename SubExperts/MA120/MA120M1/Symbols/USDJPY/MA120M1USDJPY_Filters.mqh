#include "..\..\Filters\MA120M1BaseFilters.mqh"


class CMA120M1USDJPY_Filters : public CMA120M1BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -4.5;
            _stopPlus = 48;
            _stopMix = 0.30;
            _tradeMinus = INT_MIN;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 13;
            _maxPLus = 88;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -8;
            _stopPlus = 22;
            _stopMix = -0.55;
            _tradeMinus = -2.5;
            _tradePlus = 62;
            _tradeMix = 0.5;
            _maxMinus = 13;
            _maxPLus = 88;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

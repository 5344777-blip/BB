#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30BTCUSD_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -13.5;
            _stopPlus = 46;
            _stopMix = 0.25;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 38.5;
            _maxPLus = 84;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -34.5;
            _stopPlus = 6;
            _stopMix = -0.65;
            _tradeMinus = -12.5;
            _tradePlus = 48;
            _tradeMix = 0.35;
            _maxMinus = 38.5;
            _maxPLus = 84;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

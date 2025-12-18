#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30GBPUSD_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -7.5;
            _stopPlus = 5;
            _stopMix = 0.10;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 19;
            _maxPLus = 21;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -1;
            _stopPlus = 4;
            _stopMix = -0.45;
            _tradeMinus = 0;
            _tradePlus = 0;
            _tradeMix = 0.55;
            _maxMinus = 19;
            _maxPLus = 21;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

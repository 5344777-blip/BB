#include "..\..\Filters\GreenM30BaseFilters.mqh"


class CGreenM30GBPUSD_Filters : public CGreenM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -6;
            _stopPlus = 16;
            _stopMix = 0.3;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 16;
            _maxPLus = 38;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -13;
            _stopPlus = 9;
            _stopMix = -0.5;
            _tradeMinus = -4;
            _tradePlus = 26;
            _tradeMix = 0.5;
            _maxMinus = 16;
            _maxPLus = 38;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

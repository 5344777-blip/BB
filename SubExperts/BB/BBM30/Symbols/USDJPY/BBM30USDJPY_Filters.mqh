#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30USDJPY_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -6;
            _stopPlus = 9;
            _stopMix = 0.3;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 16;
            _maxPLus = 15;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -10;
            _stopPlus = 1.5;
            _stopMix = -0.7;
            _tradeMinus = -5;
            _tradePlus = 11;
            _tradeMix = 0.4;
            _maxMinus = 16;
            _maxPLus = 15;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

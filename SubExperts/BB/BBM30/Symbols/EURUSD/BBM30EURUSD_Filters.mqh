#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30EURUSD_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -11;
            _stopPlus = 14.5;
            _stopMix = 0.4;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 26;
            _maxPLus = 21;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -22;
            _stopPlus = 1.5;
            _stopMix = -0.8;
            _tradeMinus = -10;
            _tradePlus = 15.5;
            _tradeMix = 0.5;
            _maxMinus = 26;
            _maxPLus = 21;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30NIKK225_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -10;
            _stopPlus = 28;
            _stopMix = 0.15;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 26;
            _maxPLus = 48;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -18;
            _stopPlus = 3.5;
            _stopMix = -0.7;
            _tradeMinus = -9;
            _tradePlus = 30;
            _tradeMix = 0.25;
            _maxMinus = 26;
            _maxPLus = 48;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

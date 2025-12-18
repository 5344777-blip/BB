#include "..\..\Filters\BackSpecialM5BaseFiltersML.mqh"


class CBackSpecialM5NZDUSD_Filters : public CBackSpecialM5BaseFiltersML
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -4.5;
            _stopPlus = 17;
            _stopMix = 0.4;
            _tradePlus = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 13;
            _maxPLus = 28;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -6.5;
            _stopPlus = 6;
            _stopMix = -0.55;
            _tradePlus = 19;
            _tradeMinus = INT_MAX;
            _tradeMix = 0.5;
            _maxMinus = 13;
            _maxPLus = 28;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

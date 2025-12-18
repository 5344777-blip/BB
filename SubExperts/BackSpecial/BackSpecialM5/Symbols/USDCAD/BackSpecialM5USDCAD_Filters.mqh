#include "..\..\Filters\BackSpecialM5BaseFiltersML.mqh"


class CBackSpecialM5USDCAD_Filters : public CBackSpecialM5BaseFiltersML
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
            case HIGH_QUALITY :
            _stopMinus = -6;
            _stopPlus = 14;
            _stopMix = 0.4;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 20;
            _maxPLus = 23;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -14;
            _stopPlus = 2.5;
            _stopMix = -0.8;
            _tradeMinus = -5;
            _tradePlus = 16;
            _tradeMix = 0.5;
            _maxMinus = 20;
            _maxPLus = 23;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

#include "..\..\Filters\BackSpecialM5BaseFiltersML.mqh"


class CBackSpecialM5EURGBP_Filters : public CBackSpecialM5BaseFiltersML
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -8;
            _stopPlus = 17;
            _stopMix = 0.3;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 19.5;
            _maxPLus = 30;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -12.5;
            _stopPlus = 2;
            _stopMix = -0.6;
            _tradeMinus = -6.5;
            _tradePlus = 21;
            _tradeMix = 0.45;
            _maxMinus = 19.5;
            _maxPLus = 30;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

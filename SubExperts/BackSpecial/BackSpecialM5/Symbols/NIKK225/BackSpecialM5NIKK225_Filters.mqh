#include "..\..\Filters\BackSpecialM5BaseFiltersML.mqh"


class CBackSpecialM5NIKK225_Filters : public CBackSpecialM5BaseFiltersML
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -3;
            _stopPlus = 16;
            _stopMix = 0.2;
            _tradePlus = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 10;
            _maxPLus = 31.5;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -5.5;
            _stopPlus = 3;
            _stopMix = -0.55;
            _tradePlus = 17.5;
            _tradeMinus = -2.5;
            _tradeMix = 0.3;
            _maxMinus = 10;
            _maxPLus = 31.5;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

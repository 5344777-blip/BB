#include "..\..\Filters\BBH1BaseFiltersML.mqh"


class CBBH1NZDUSD_Filters : public CBBH1BaseFiltersML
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
            BBH1;

         case NORMAL_QUALITY :
            _stopMinus = -6.5;
            _stopPlus = 6;
            _stopMix = -0.55;
            _tradePlus = 19;
            _tradeMinus = INT_MAX;
            _tradeMix = 0.5;
            _maxMinus = 13;
            _maxPLus = 28;
            BBH1;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};

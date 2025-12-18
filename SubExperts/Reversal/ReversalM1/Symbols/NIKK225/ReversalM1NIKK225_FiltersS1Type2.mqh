#include "..\..\Filters\ReversalM1BaseFilters.mqh"


class CReversalM1NIKK225_FiltersS1Type2 : public CReversalM1BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -0.1;
            _stopPlus = INT_MIN;
            _stopMix = INT_MIN;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -0.1;
            _stopPlus = INT_MIN;
            _stopMix = INT_MIN;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;
      };
   }

   public: virtual void AddSubTest()
   {
      //example
//      At(0).AddSubTestType2(-1,100,SIGN_LESS,1);
//      At(2).AddSubTestType2(-1,100,SIGN_LESS,1);

//      At(0).AddSubTestType2(-1,100,SIGN_LESS,2);
//      At(2).AddSubTestType2(-1,100,SIGN_LESS,2);
   };
};

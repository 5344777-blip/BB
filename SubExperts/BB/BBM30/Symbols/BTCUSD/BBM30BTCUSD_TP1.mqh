#include "..\..\Filters\BBM30BaseTP.mqh"


class CBBM30BTCUSD_TP1 : public CBBM30BaseTP
{
   public:CBBM30BTCUSD_TP1(ENUM_FILTER_TYPE filterType)
   {
      _filterType = filterType;
      SetMode();
   };

   public: virtual void AddSubTest()
   {

   };

   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :

            _stopMinus = -7.5;
            _stopPlus = 5;
            _stopMix = 0.10;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 19;
            _maxPLus = 21;
            break;

         case NORMAL_QUALITY :

            _stopMinus = -13;
            _stopPlus = 4;
            _stopMix = -0.45;
            _tradeMinus = -5;
            _tradePlus = 15;
            _tradeMix = 0.55;
            _maxMinus = 19;
            _maxPLus = 21;
            break;
      };
   }

};

#include "..\..\Filters\BackSpecialM5BaseTP.mqh"


class CBackSpecialM5NIKK225_TP1 : public CBackSpecialM5BaseTP
{
   public:CBackSpecialM5NIKK225_TP1(ENUM_FILTER_TYPE filterType)
   {
      _filterType = filterType;
      SetMode();
   };


   public: virtual void AddSubTest()
   {

   };

   protected: virtual void SetThreshold()
   {
      _stopMinus = INT_MAX;
      _stopPlus = INT_MAX;
      _stopMix = INT_MAX;
      _tradeMinus = INT_MAX;
      _tradePlus = INT_MAX;
      _tradeMix = INT_MAX;
      _maxMinus = INT_MAX;
      _maxPLus = INT_MAX;
   };

};

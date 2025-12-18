#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CGreenH1PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CGreenH1PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double openPrice = position.PriceOpen();


   return true;
}


bool CGreenH1PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double openPrice = position.PriceOpen();

   return true;
}

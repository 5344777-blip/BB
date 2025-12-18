#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBackSpecialM5PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBackSpecialM5PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

   double maxHProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M5,i) - iLow(_Symbol,PERIOD_M5,wave.IndexLow()));
   }


   return true;
}


bool CBackSpecialM5PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();

   double openPrice = position.PriceOpen();

   double maxHProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M5,wave.IndexHigh()) - iLow(_Symbol,PERIOD_M5,i));
   }


   return true;
}

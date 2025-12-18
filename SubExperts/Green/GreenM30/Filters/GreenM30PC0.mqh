#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CGreenM30PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CGreenM30PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M15,i) - iLow(_Symbol,PERIOD_M15,wave.IndexLow()));
   }

   if(indexPosition <= 2 && Bar(1).BodySize() > PointATR(200) && Bar(1).IsBear())
      return false;

   if(wave.IndexLow() >= 70 && maxHProfit < PointATR(300))
      return false;


   return true;
}


bool CGreenM30PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M15,wave.IndexHigh()) - iLow(_Symbol,PERIOD_M15,i));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

// SL

   if(indexPosition <= 2 && Bar(1).BodySize() > PointATR(200) && Bar(1).IsBull())
      return false;

   if(wave.IndexHigh() >= 70 && maxHProfit < PointATR(300))
      return false;


   return true;
}

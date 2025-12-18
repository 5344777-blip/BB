#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CGreenM5PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CGreenM5PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomBB* bb_120M5 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWaveM5 = ExtExpert.arrayWaveBearM5;
   CRedBear *waveM5 = arrayWaveM5.At(arrayWaveM5.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M5,i) - iLow(_Symbol,PERIOD_M5,waveM5.IndexLow()));
   }

//   if(indexPosition <= 2 && Bar_M5(1).BodySize() > PointATR(200) && Bar_M5(1).IsBear())
//      return false;
//
//   if(waveM5.IndexLow() >= 70 && maxHProfit < PointATR(300))
//      return false;


   return true;
}


bool CGreenM5PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomBB* bb_120M5 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWaveM5 = ExtExpert.arrayWaveBullM5;
   CRedBull *waveM5 = arrayWaveM5.At(arrayWaveM5.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M5,waveM5.IndexHigh()) - iLow(_Symbol,PERIOD_M5,i));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

// SL

//   if(indexPosition <= 2 && Bar_M5(1).BodySize() > PointATR(200) && Bar_M5(1).IsBull())
//      return false;
//
//   if(waveM5.IndexHigh() >= 70 && maxHProfit < PointATR(300))
//      return false;


   return true;
}

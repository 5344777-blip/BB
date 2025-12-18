#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBreakM5PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBreakM5PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   double openPrice = position.PriceOpen();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

// SL

   if(indexPosition <= 8 && bb_120.Upper(1) - Bar_M5(1).Close() > PointATR(200))
      return false;

   if(indexPosition <= 4 && bb_120.Upper(1) - Bar_M5(1).Close() > PointATR(120))
      return false;

   if(indexPosition <= 4 && bb_120.Upper(1) - Bar_M5(1).Close() > PointATR(80) && bb_120.Upper(2) - Bar_M5(2).Close() > PointATR(80))
      return false;

   if(indexPosition <= 4 && Bar_M5(1).IsBear() && Bar_M5(1).BodySize() > PointATR(360))
      return false;

   if(indexPosition <= 4 && openPrice - bb_120.Upper(1) > PointATR(200) &&
      Bar_M5(1).Close() < bb_120.Upper(1) - PointATR(20))
      return false;

   if(indexPosition >= 4 && indexPosition <= 8 && HowManyCandNonStopM5(7,1) >= 4 && 
      Bar_M5(1).IsBear() && Bar_M5(1).Close() < bb_120.Upper(1) - PointATR(120))
      return false;

   if(indexPosition <= 8 && Bar_M5(1).Close() < bb_120.Upper(1) - PointATR(120))
      if(bb_120.Lower(iLowest(_Symbol,PERIOD_M5,MODE_LOW,30)) > iLow(_Symbol,PERIOD_D1,0) + PointATR(40))
      return false;

   if(indexPosition <= 8 && Bar_M5(1).Close() < bb_120.Lower(1) - PointATR(120))
      if(bb_120.Upper(indexPosition) - iLow(_Symbol,PERIOD_D1,0) > PointATR(600))
      return false;

   if(indexPosition <= 8 && Bar_M5(1).Close() < bb_120.Lower(1) - PointATR(0))
      if(bb_120.Upper(indexPosition) - iLow(_Symbol,PERIOD_D1,0) > PointATR(1000))
      return false;


   return true;
}


bool CBreakM5PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   double openPrice = position.PriceOpen();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


// SL

   if(indexPosition <= 8 && Bar_M5(1).Close() - bb_120.Lower(1) > PointATR(200))
      return false;

   if(indexPosition <= 4 && Bar_M5(1).Close() - bb_120.Lower(1) > PointATR(120))
      return false;

   if(indexPosition <= 4 && Bar_M5(1).Close() - bb_120.Lower(1) > PointATR(80) && Bar_M5(2).Close() - bb_120.Lower(2) > PointATR(80))
      return false;

   if(indexPosition <= 4 && Bar_M5(1).IsBull() && Bar_M5(1).BodySize() > PointATR(360))
      return false;

   if(indexPosition <= 4 && bb_120.Lower(1) - openPrice > PointATR(200) &&
      Bar_M5(1).Close() > bb_120.Lower(1) + PointATR(20))
      return false;

   if(indexPosition >= 4 && indexPosition <= 8 && HowManyCandNonStopM5(7,1) >= 4 && 
      Bar_M5(1).IsBull() && Bar_M5(1).Close() > bb_120.Lower(1) + PointATR(120))
      return false;

   if(indexPosition <= 8 && Bar_M5(1).Close() > bb_120.Lower(1) + PointATR(120))
      if(bb_120.Upper(iHighest(_Symbol,PERIOD_M5,MODE_HIGH,30)) > iHigh(_Symbol,PERIOD_D1,0) - PointATR(40))
      return false;

   if(indexPosition <= 8 && Bar_M5(1).Close() > bb_120.Lower(1) + PointATR(120))
      if(iHigh(_Symbol,PERIOD_D1,0) - bb_120.Lower(indexPosition) > PointATR(600))
      return false;

   if(indexPosition <= 8 && Bar_M5(1).Close() > bb_120.Lower(1) + PointATR(0))
      if(iHigh(_Symbol,PERIOD_D1,0) - bb_120.Lower(indexPosition) > PointATR(1000))
      return false;


   return true;
}

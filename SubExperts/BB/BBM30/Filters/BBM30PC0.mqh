#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBBM30PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBBM30PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M30,position.Time());
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M30();

   double maxBBM30Profit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxBBM30Profit = MathMax(maxBBM30Profit,iHigh(_Symbol,PERIOD_M30,i) - bb_120.Lower(indexPosition));

   }

//   if(InpSymbol == NQ100 || InpSymbol == SPX500 || InpSymbol == NIKK225 || InpSymbol == BTCUSD || InpSymbol == ETHUSD || InpSymbol == WTI || InpSymbol == GOLD || InpSymbol == SILVER)
//      return true;
//      
//   if(bb_120.Lower(1) - Bar(1).Close() > PointATR(100) && indexPosition <= 2)
//      return false;
//
//   if(bb_120.Lower(1) - Bar(1).Close() > PointATR(120) && indexPosition <= 4)
//      return false;
//
//   if(Bar(1).IsBear() && Bar(1).BodySize() > PointATR(200) && indexPosition <= 4)
//      return false;
//
//   if(bb_120.CountBarsUnderLower(indexPosition,1) >= 8 && indexPosition <= 10)
//      return false;
//
//   if(maxBBM30Profit < PointATR(200) && indexPosition > 40)
//      return false;
//

   return true;
}


bool CBBM30PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M30,position.Time());
      CCustomBB *bb_120 = ExtExpert.GetBB_120_M30();

   double maxBBM30Profit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {

      maxBBM30Profit = MathMax(maxBBM30Profit,bb_120.Upper(indexPosition) - iLow(_Symbol,PERIOD_M30,i));
   }

   //if(InpSymbol == NQ100 || InpSymbol == SPX500 || InpSymbol == NIKK225 || InpSymbol == BTCUSD || InpSymbol == ETHUSD || InpSymbol == WTI || InpSymbol == GOLD || InpSymbol == SILVER)
   //   return true;

//   if(Bar(1).Close() - bb_120.Upper(1) > PointATR(100) && indexPosition <= 2)
//      return false;
//
//   if(Bar(1).Close() - bb_120.Upper(1) > PointATR(120) && indexPosition <= 4)
//      return false;
//
//   if(Bar(1).IsBull() && Bar(1).BodySize() > PointATR(200) && indexPosition <= 4)
//      return false;
//
//   if(bb_120.CountBarsOverUpper(indexPosition,1) >= 8 && indexPosition <= 10)
//      return false;
//
//   if(maxBBM30Profit < PointATR(200) && indexPosition > 40)
//      return false;
//

   return true;
}

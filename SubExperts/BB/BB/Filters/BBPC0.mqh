#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBBPC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBBPC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   double maxBBProfit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxBBProfit = MathMax(maxBBProfit,iHigh(_Symbol,PERIOD_M15,i) - bb_120.Lower(indexPosition));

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
//   if(maxBBProfit < PointATR(200) && indexPosition > 40)
//      return false;
//

   return true;
}


bool CBBPC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   double maxBBProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {

      maxBBProfit = MathMax(maxBBProfit,bb_120.Upper(indexPosition) - iLow(_Symbol,PERIOD_M15,i));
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
//   if(maxBBProfit < PointATR(200) && indexPosition > 40)
//      return false;
//

   return true;
}

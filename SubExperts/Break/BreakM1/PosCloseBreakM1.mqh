#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBreakM1.mqh"
#include "Filters\BreakM1PC0.mqh"


class CPositionCloseBreakM1: public CPositionClose
{
   public: CPositionCloseBreakM1();
   public: void CreatNewFields();
};


void CPositionCloseBreakM1::CreatNewFields()
{
   if(InpSymbol == GBPUSD){}
   if(InpSymbol == USDJPY){}
   if(InpSymbol == EURUSD){}
   if(InpSymbol == EURGBP){}
   if(InpSymbol == BTCUSD){}
   if(InpSymbol == AUDUSD){}
   if(InpSymbol == ETHUSD){}
   if(InpSymbol == EURCHF){}
   if(InpSymbol == DAX){}
   if(InpSymbol == GOLD){}
   if(InpSymbol == NIKK225){}
   if(InpSymbol == NQ100){}
   if(InpSymbol == NZDUSD){}
   if(InpSymbol == SILVER){}
   if(InpSymbol == SPX500){}
   if(InpSymbol == TESLA){}
   if(InpSymbol == USDCAD){}
   if(InpSymbol == WTI){}
   if(InpSymbol == GBPJPY){}
}


CPositionCloseBreakM1::CPositionCloseBreakM1()
{
   _PC0 = new CBreakM1PC0();
   CreatNewFields();
}

#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBreakM30.mqh"
#include "Filters\BreakM30PC0.mqh"


class CPositionCloseBreakM30: public CPositionClose
{
   public: CPositionCloseBreakM30();
   public: void CreatNewFields();
};


void CPositionCloseBreakM30::CreatNewFields()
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


CPositionCloseBreakM30::CPositionCloseBreakM30()
{
   _PC0 = new CBreakM30PC0();
   CreatNewFields();
}

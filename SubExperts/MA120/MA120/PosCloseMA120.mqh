#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertMA120.mqh"
#include "Filters\MA120PC0.mqh"


class CPositionCloseMA120: public CPositionClose
{
   public: CPositionCloseMA120();
   public: void CreatNewFields();
};


void CPositionCloseMA120::CreatNewFields()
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


CPositionCloseMA120::CPositionCloseMA120()
{
   _PC0 = new CMA120PC0();
   CreatNewFields();
}

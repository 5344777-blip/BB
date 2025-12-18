#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertMA240.mqh"
#include "Filters\MA240PC0.mqh"


class CPositionCloseMA240: public CPositionClose
{
   public: CPositionCloseMA240();
   public: void CreatNewFields();
};


void CPositionCloseMA240::CreatNewFields()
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


CPositionCloseMA240::CPositionCloseMA240()
{
   _PC0 = new CMA240PC0();
   CreatNewFields();
}

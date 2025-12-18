#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertMA240M5.mqh"
#include "Filters\MA240M5PC0.mqh"


class CPositionCloseMA240M5: public CPositionClose
{
   public: CPositionCloseMA240M5();
   public: void CreatNewFields();
};


void CPositionCloseMA240M5::CreatNewFields()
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


CPositionCloseMA240M5::CPositionCloseMA240M5()
{
   _PC0 = new CMA240M5PC0();
   CreatNewFields();
}

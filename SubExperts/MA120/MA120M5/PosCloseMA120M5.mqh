#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertMA120M5.mqh"
#include "Filters\MA120M5PC0.mqh"


class CPositionCloseMA120M5: public CPositionClose
{
   public: CPositionCloseMA120M5();
   public: void CreatNewFields();
};


void CPositionCloseMA120M5::CreatNewFields()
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


CPositionCloseMA120M5::CPositionCloseMA120M5()
{
   _PC0 = new CMA120M5PC0();
   CreatNewFields();
}

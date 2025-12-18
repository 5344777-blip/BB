#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertMA240M1.mqh"
#include "Filters\MA240M1PC0.mqh"


class CPositionCloseMA240M1: public CPositionClose
{
   public: CPositionCloseMA240M1();
   public: void CreatNewFields();
};


void CPositionCloseMA240M1::CreatNewFields()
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


CPositionCloseMA240M1::CPositionCloseMA240M1()
{
   _PC0 = new CMA240M1PC0();
   CreatNewFields();
}

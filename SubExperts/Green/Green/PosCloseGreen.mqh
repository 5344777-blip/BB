#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertGreen.mqh"
#include "Filters\GreenPC0.mqh"


class CPositionCloseGreen: public CPositionClose
{
   public: CPositionCloseGreen();
   public: void CreatNewFields();
};


void CPositionCloseGreen::CreatNewFields()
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


CPositionCloseGreen::CPositionCloseGreen()
{
   _PC0 = new CGreenPC0();
   CreatNewFields();
}

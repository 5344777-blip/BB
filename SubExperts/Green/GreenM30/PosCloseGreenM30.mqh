#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertGreenM30.mqh"
#include "Filters\GreenM30PC0.mqh"


class CPositionCloseGreenM30: public CPositionClose
{
   public: CPositionCloseGreenM30();
   public: void CreatNewFields();
};


void CPositionCloseGreenM30::CreatNewFields()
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


CPositionCloseGreenM30::CPositionCloseGreenM30()
{
   _PC0 = new CGreenM30PC0();
   CreatNewFields();
}

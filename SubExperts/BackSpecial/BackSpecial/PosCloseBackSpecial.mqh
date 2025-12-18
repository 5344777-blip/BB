#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBackSpecial.mqh"
#include "Filters\BackSpecialPC0.mqh"


class CPositionCloseBackSpecial: public CPositionClose
{
   public: CPositionCloseBackSpecial();
   public: void CreatNewFields();
};


void CPositionCloseBackSpecial::CreatNewFields()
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


CPositionCloseBackSpecial::CPositionCloseBackSpecial()
{
   _PC0 = new CBackSpecialPC0();
   CreatNewFields();
}

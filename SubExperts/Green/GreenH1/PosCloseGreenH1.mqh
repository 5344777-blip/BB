#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertGreenH1.mqh"
#include "Filters\GreenH1PC0.mqh"


class CPositionCloseGreenH1: public CPositionClose
{
   public: CPositionCloseGreenH1();
   public: void CreatNewFields();
};


void CPositionCloseGreenH1::CreatNewFields()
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


CPositionCloseGreenH1::CPositionCloseGreenH1()
{
   _PC0 = new CGreenH1PC0();
   CreatNewFields();
}

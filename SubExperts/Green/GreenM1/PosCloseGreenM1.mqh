#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertGreenM1.mqh"
#include "Filters\GreenM1PC0.mqh"


class CPositionCloseGreenM1: public CPositionClose
{
   public: CPositionCloseGreenM1();
   public: void CreatNewFields();
};


void CPositionCloseGreenM1::CreatNewFields()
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


CPositionCloseGreenM1::CPositionCloseGreenM1()
{
   _PC0 = new CGreenM1PC0();
   CreatNewFields();
}

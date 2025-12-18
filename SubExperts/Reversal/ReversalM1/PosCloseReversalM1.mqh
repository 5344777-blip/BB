#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertReversalM1.mqh"
#include "Filters\ReversalM1PC0.mqh"


class CPositionCloseReversalM1: public CPositionClose
{
   public: CPositionCloseReversalM1();
   private: void CreatNewFields();
};


void CPositionCloseReversalM1::CreatNewFields()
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


CPositionCloseReversalM1::CPositionCloseReversalM1()
{
   _PC0 = new CReversalM1PC0();
   CreatNewFields();
}

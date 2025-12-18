#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertReversalM5.mqh"
#include "Filters\ReversalM5PC0.mqh"


class CPositionCloseReversalM5: public CPositionClose
{
   public: CPositionCloseReversalM5();
   private: void CreatNewFields();
};


void CPositionCloseReversalM5::CreatNewFields()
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


CPositionCloseReversalM5::CPositionCloseReversalM5()
{
   _PC0 = new CReversalM5PC0();
   CreatNewFields();
}

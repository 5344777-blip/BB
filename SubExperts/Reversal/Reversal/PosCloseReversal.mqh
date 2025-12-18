#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertReversal.mqh"
#include "Filters\ReversalPC0.mqh"


class CPositionCloseReversal: public CPositionClose
{
   public: CPositionCloseReversal();
   private: void CreatNewFields();
};


void CPositionCloseReversal::CreatNewFields()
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


CPositionCloseReversal::CPositionCloseReversal()
{
   _PC0 = new CReversalPC0();
   CreatNewFields();
}

#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBreak.mqh"
#include "Filters\BreakPC0.mqh"

class CPositionCloseBreak: public CPositionClose
{
   public: CPositionCloseBreak();
   public: void CreatNewFields();
};


void CPositionCloseBreak::CreatNewFields()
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


CPositionCloseBreak::CPositionCloseBreak()
{
   _PC0 = new CBreakPC0();
   CreatNewFields();
}

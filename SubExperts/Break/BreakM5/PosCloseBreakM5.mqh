#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBreakM5.mqh"
#include "Filters\BreakM5PC0.mqh"


class CPositionCloseBreakM5: public CPositionClose
{
   public: CPositionCloseBreakM5();
   public: void CreatNewFields();
};


void CPositionCloseBreakM5::CreatNewFields()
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


CPositionCloseBreakM5::CPositionCloseBreakM5()
{
   _PC0 = new CBreakM5PC0();
   CreatNewFields();
}

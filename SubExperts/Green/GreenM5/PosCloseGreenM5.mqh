#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertGreenM5.mqh"
#include "Filters\GreenM5PC0.mqh"


class CPositionCloseGreenM5: public CPositionClose
{
   public: CPositionCloseGreenM5();
   public: void CreatNewFields();
};


void CPositionCloseGreenM5::CreatNewFields()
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


CPositionCloseGreenM5::CPositionCloseGreenM5()
{
   _PC0 = new CGreenM5PC0();
   CreatNewFields();
}

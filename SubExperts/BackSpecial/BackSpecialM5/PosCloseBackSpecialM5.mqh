#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBackSpecialM5.mqh"
#include "Filters\BackSpecialM5PC0.mqh"


class CPositionCloseBackSpecialM5: public CPositionClose
{
   public: CPositionCloseBackSpecialM5();
   public: void CreatNewFields();
};


void CPositionCloseBackSpecialM5::CreatNewFields()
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


CPositionCloseBackSpecialM5::CPositionCloseBackSpecialM5()
{
   _PC0 = new CBackSpecialM5PC0();
   CreatNewFields();
}

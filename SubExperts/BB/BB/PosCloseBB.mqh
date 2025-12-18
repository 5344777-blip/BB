#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBB.mqh"
#include "Filters\BBPC0.mqh"


class CPositionCloseBB: public CPositionClose
{
   public: CPositionCloseBB();
   private: void CreatNewFields();
};


void CPositionCloseBB::CreatNewFields()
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


CPositionCloseBB::CPositionCloseBB()
{
   _PC0 = new CBBPC0();
   CreatNewFields();
}

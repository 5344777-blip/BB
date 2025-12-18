#include "..\..\..\Signal\PositionClose.mqh"
#include "SubExpertBBH1.mqh"
#include "Filters\BBH1PC0.mqh"


class CPositionCloseBBH1: public CPositionClose
{
   public: CPositionCloseBBH1();
   public: void CreatNewFields();
};


void CPositionCloseBBH1::CreatNewFields()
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


CPositionCloseBBH1::CPositionCloseBBH1()
{
   _PC0 = new CBBH1PC0();
   CreatNewFields();
}

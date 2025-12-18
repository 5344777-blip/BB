#include "..\..\..\Signal\Price.mqh"


class CPriceBreak : public CPrice
{
   public: CPriceBreak(int optTP,int optSL,int optBorder);
   public: ~CPriceBreak(){};

   public: virtual double Prices();
};


CPriceBreak::CPriceBreak(int optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceBreak::Prices()
{
   //if(InpSymbol == GBPUSD) Prices(2200,20,420);
   //if(InpSymbol == EURUSD) Prices(1800,20,420);    
   //if(InpSymbol == USDJPY) Prices(1700,20,540);//+
   //if(InpSymbol == WTI) Prices(2400,40,500);//+
   //if(InpSymbol == NQ100) Prices(1800,20,420);
   //if(InpSymbol == NIKK225) Prices(2500,40,440);
   //if(InpSymbol == DAX) Prices(2500,20,440);
   //if(InpSymbol == GOLD) Prices(2500,20,440);//+
   //if(InpSymbol == SILVER) Prices(1750,40,500);
   //if(InpSymbol == BTCUSD) Prices(3700,40,350);//+!
   //if(InpSymbol == ETHUSD) Prices(3900,40,460);
   //if(InpSymbol == EURGBP) Prices(1800,40,400);//+
   //if(InpSymbol == EURCHF) Prices(1300,40,500);//-
   //if(InpSymbol == SPX500) Prices(1300,40,500);
   //if(InpSymbol == AUDUSD) Prices(2000,0,340);//+
   //if(InpSymbol == NZDUSD) Prices(1700,-20,420);//+
   //if(InpSymbol == USDCAD) Prices(1300,40,500);//-
   //if(InpSymbol == GBPJPY) Prices(1800,20,420);
   //if(InpSymbol == TESLA) Prices(1750,40,500);

   CCustomBB* BB = ExtExpert.GetBB_120_M15();

   m_order_open_long = SymbolInfoDouble(_Symbol,SYMBOL_ASK);

   if(m_order_open_long - BB.Middle(1) + PointATR(_optSL) < PointATR(_optBorder))
      m_order_stop_long = BB.Middle(1) - PointATR(_optSL);
   else
      m_order_stop_long = m_order_open_long - PointATR(_optBorder);


   m_order_take_long = BB.Upper(1) + PointATR(_optTP);
   m_order_expiration_long = calcExpiration();

   m_order_open_short = SymbolInfoDouble(_Symbol,SYMBOL_BID);

   if(BB.Middle(1) - m_order_open_short + PointATR(_optSL) < PointATR(_optBorder))
      m_order_stop_short = BB.Middle(1) + PointATR(_optSL);
   else
      m_order_stop_short = m_order_open_short + PointATR(_optBorder);

   m_order_take_short = BB.Lower(1) - PointATR(_optTP);

   m_order_expiration_short = calcExpiration();


   _valueZeroLevelLong = BB.Middle(1);
   _valueZeroLevelShort = BB.Middle(1);
   AddFrames();


   return 0;
}

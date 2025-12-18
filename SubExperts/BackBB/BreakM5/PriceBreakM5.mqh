#include "..\..\..\Signal\Price.mqh"


class CPriceBreakM5 : public CPrice
{
   public: CPriceBreakM5(int optTP,int optSL,int optBorder);
   public: ~CPriceBreakM5(){};

   public: virtual double Prices();
};


CPriceBreakM5::CPriceBreakM5(int optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceBreakM5::Prices()
{
   //if(InpSymbol == GBPUSD) Prices(1200,40,300);
   //if(InpSymbol == EURUSD) Prices(1200,40,300); 
   //if(InpSymbol == USDJPY) Prices(1200,40,300);
   //if(InpSymbol == WTI) Prices(1200,40,300);
   //if(InpSymbol == NQ100) Prices(1200,40,300);
   //if(InpSymbol == NIKK225) Prices(1200,40,300);
   //if(InpSymbol == DAX) Prices(1200,40,300);
   //if(InpSymbol == GOLD) Prices(1200,40,300);
   //if(InpSymbol == BTCUSD) Prices(3600,40,280);//
   //if(InpSymbol == ETHUSD) Prices(1200,40,300);
   //if(InpSymbol == EURGBP) Prices(1200,40,300);
   //if(InpSymbol == EURCHF) Prices(1200,40,300);
   //if(InpSymbol == SPX500) Prices(1200,40,300);
   //if(InpSymbol == AUDUSD) Prices(1200,40,300);
   //if(InpSymbol == NZDUSD) Prices(1200,40,300);
   //if(InpSymbol == USDCAD) Prices(1200,40,300);
   //if(InpSymbol == GBPJPY) Prices(1200,40,300);
   //if(InpSymbol == TESLA) Prices(1200,40,300);

   CCustomBB* BB = (ExtExpert.GetBB_120_M5());

   m_order_open_long = SymbolInfoDouble(_Symbol,SYMBOL_ASK);

   if(m_order_open_long - BB.Upper(1) + PointATR(_optSL) < PointATR(_optBorder))
   m_order_stop_long = BB.Upper(1) - PointATR(_optSL);
   else
   m_order_stop_long = m_order_open_long - PointATR(_optBorder);

   m_order_take_long = BB.Upper(1) + PointATR(_optTP);
   m_order_expiration_long = calcExpiration();

   m_order_open_short = SymbolInfoDouble(_Symbol,SYMBOL_BID);

   if(BB.Lower(1) - m_order_open_short + PointATR(_optSL) < PointATR(_optBorder))
   m_order_stop_short = BB.Lower(1) + PointATR(_optSL);
   else
   m_order_stop_short = m_order_open_short + PointATR(_optBorder);

   m_order_take_short = BB.Lower(1) - PointATR(_optTP);
   m_order_expiration_short = calcExpiration();


   _valueZeroLevelLong = BB.Middle(1);
   _valueZeroLevelShort = BB.Middle(1);
   AddFrames();


   return 0;
}

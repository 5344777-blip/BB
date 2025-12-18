#include "..\..\..\Signal\Price.mqh"


class CPriceMA240M5 : public CPrice
{
   public: CPriceMA240M5(double optTP,int optSL,int optBorder);
   public: ~CPriceMA240M5(){};

   public: virtual double Prices();
};


CPriceMA240M5::CPriceMA240M5(double optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceMA240M5::Prices()
{
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M5();

   m_order_open_long = SymbolInfoDouble(_Symbol,SYMBOL_ASK);
   m_order_open_short = SymbolInfoDouble(_Symbol,SYMBOL_BID);

   if(m_order_open_long - MA_240.MA(1) + PointATR(_optSL) < PointATR(_optBorder))
   m_order_stop_long = MA_240.MA(1) - PointATR(_optSL);
   else
   m_order_stop_long = m_order_open_long - PointATR(_optBorder);

   m_order_take_long = MA_240.MA(1) + PointATR(_optTP);
   m_order_expiration_long = calcExpiration();

   if(MA_240.MA(1) - m_order_open_short + PointATR(_optSL) < PointATR(_optBorder))
   m_order_stop_short = MA_240.MA(1) + PointATR(_optSL);
   else
   m_order_stop_short = m_order_open_short + PointATR(_optBorder);

   m_order_take_short = MA_240.MA(1) - PointATR(_optTP);
   m_order_expiration_short = calcExpiration();


   _valueZeroLevelLong = MA_240.MA(1);
   _valueZeroLevelShort = MA_240.MA(1);
   AddFrames();


   return 0;
}

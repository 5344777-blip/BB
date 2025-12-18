#include "..\..\..\Signal\Price.mqh"


class CPriceBackSpecial : public CPrice
{
   public: CPriceBackSpecial(double optTP,int optSL,int optBorder);
   public: ~CPriceBackSpecial(){};

   public: virtual double Prices();
};


CPriceBackSpecial::CPriceBackSpecial(double optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceBackSpecial::Prices()
{
   CCustomBB* BB = ExtExpert.GetBB_120_M15();

   m_order_open_long = SymbolInfoDouble(_Symbol,SYMBOL_ASK);

   if(m_order_open_long - iLow(_Symbol,PERIOD_D1,0) - PointATR(_optSL) < PointATR(_optBorder))
      m_order_stop_long = iLow(_Symbol,PERIOD_D1,0) - PointATR(_optSL);
   else
      m_order_stop_long = m_order_open_long - PointATR(_optBorder);

   m_order_take_long = iLow(_Symbol,PERIOD_D1,0) + PointATR(_optTP);
   m_order_expiration_long = calcExpiration();

   m_order_open_short = SymbolInfoDouble(_Symbol,SYMBOL_BID);

   if(iHigh(_Symbol,PERIOD_D1,0) + PointATR(_optSL) - m_order_open_short < PointATR(_optBorder))
      m_order_stop_short = iHigh(_Symbol,PERIOD_D1,0) + PointATR(_optSL);
   else
      m_order_stop_short = m_order_open_short + PointATR(_optBorder);
   
   m_order_take_short = iHigh(_Symbol,PERIOD_D1,0) - PointATR(_optTP);

   m_order_expiration_short = calcExpiration();

   _valueZeroLevelLong = BB.Middle(1);
   _valueZeroLevelShort = BB.Middle(1);
   AddFrames();

   return 0;
}

#include "..\..\..\Signal\Price.mqh"


class CPriceBackSpecialM5 : public CPrice
{
   public: CPriceBackSpecialM5(double optTP,int optSL,int optBorder);
   public: ~CPriceBackSpecialM5(){};

   public: virtual double Prices();
};


CPriceBackSpecialM5::CPriceBackSpecialM5(double optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceBackSpecialM5::Prices()
{
   CCustomBB* BBM5 = ExtExpert.GetBB_120_M5();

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

   _valueZeroLevelLong = BBM5.Middle(1);
   _valueZeroLevelShort = BBM5.Middle(1);
   AddFrames();

   return 0;
}

#include "..\..\..\Signal\Price.mqh"


class CPriceBreak : public CPrice
{
   public: CPriceBreak(double optTP,int optSL,int optBorder);
   public: ~CPriceBreak(){};

   public: virtual double Prices();
};


CPriceBreak::CPriceBreak(double optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceBreak::Prices()
{
   CCustomBB* BB = ExtExpert.GetBB_120_M15();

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
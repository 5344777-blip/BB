#include "..\..\..\Signal\Price.mqh"

class CPriceReversalM1 : public CPrice
{
   public: CPriceReversalM1(double optTP,int optSL,int optBorder);
   public: ~CPriceReversalM1(){};

   public: virtual double Prices();
};


CPriceReversalM1::CPriceReversalM1(double optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceReversalM1::Prices()
{

   CCustomBB* BB = (ExtExpert.GetBB_120_M1());

   m_order_open_long = SymbolInfoDouble(_Symbol,SYMBOL_ASK);
   m_order_open_short = SymbolInfoDouble(_Symbol,SYMBOL_BID);

   if(m_order_open_long - BB.Lower(1) + PointATR(_optSL) < PointATR(_optBorder))
   m_order_stop_long = BB.Lower(1) - PointATR(_optSL);
   else
   m_order_stop_long = m_order_open_long - PointATR(_optBorder);
   
   m_order_take_long = BB.Lower(1) + PointATR(_optTP);
   m_order_expiration_long = calcExpiration();

   if(BB.Upper(1) + PointATR(_optSL) - m_order_open_short < PointATR(_optBorder))
   m_order_stop_short = BB.Upper(1) + PointATR(_optSL);
   else
   m_order_stop_short = m_order_open_short + PointATR(_optBorder);
   
   m_order_take_short = BB.Upper(1) - PointATR(_optTP);
   m_order_expiration_short = calcExpiration();


   _valueZeroLevelLong = BB.Lower(1);
   _valueZeroLevelShort = BB.Upper(1);
   AddFrames();


   return 0;
}

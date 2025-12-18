#include "..\..\..\Signal\Price.mqh"


class CPriceBBM30 : public CPrice
{
   public: CPriceBBM30(double optTP,int optSL,int optBorder);
   public: ~CPriceBBM30();

   public: virtual double Prices();
};




CPriceBBM30::CPriceBBM30(double optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


CPriceBBM30::~CPriceBBM30(){}


double CPriceBBM30::Prices()
{
   CCustomBB *BBM30 = ExtExpert.GetBB_120_M30();
   m_order_open_long = SymbolInfoDouble(_Symbol,SYMBOL_ASK);
   m_order_open_short = SymbolInfoDouble(_Symbol,SYMBOL_BID);

   if(m_order_open_long - BBM30.Lower(1) + PointATR(_optSL) < PointATR(_optBorder))
   m_order_stop_long = BBM30.Lower(1) - PointATR(_optSL);
   else
   m_order_stop_long = m_order_open_long - PointATR(_optBorder);

   m_order_take_long = BBM30.Lower(1) + PointATR(_optTP);
   m_order_expiration_long = calcExpiration();

   if(BBM30.Upper(1) + PointATR(_optSL) - m_order_open_short < PointATR(_optBorder))
   m_order_stop_short = BBM30.Upper(1) + PointATR(_optSL);
   else
   m_order_stop_short = m_order_open_short + PointATR(_optBorder);

   m_order_take_short = BBM30.Upper(1) - PointATR(_optTP);
   m_order_expiration_short = calcExpiration();

   //для записи данных нужно прописываь для каждого саба
   //подумать куда перенести что бы обобщить
   _valueZeroLevelLong = BBM30.Lower(1);
   _valueZeroLevelShort = BBM30.Upper(1);
   //AddFrames();

   return 0;
}

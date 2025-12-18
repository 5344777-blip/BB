#include "..\..\..\Signal\Price.mqh"

class CPriceReversalM5 : public CPrice
{
   public: CPriceReversalM5(double optTP,int optSL,int optBorder);
   public: ~CPriceReversalM5(){};

   public: virtual double Prices();
};


CPriceReversalM5::CPriceReversalM5(double optTP,int optSL,int optBorder) : CPrice(optTP,optSL,optBorder){}


double CPriceReversalM5::Prices()
{

   CCustomBB* BB = (ExtExpert.GetBB_120_M5());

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
   
//   double upBB = PointATR(10);
//   double downBB = PointATR(10);
//   double BB14 = (BB.Upper(1) - BB.Lower(1)) / 4;
//
//
//   int indexHighBB = iHighest(_Symbol, PERIOD_M5, MODE_HIGH, 50);
//   double upBBdiff = iHigh(_Symbol, PERIOD_M5, indexHighBB) - BB.Upper(indexHighBB);
//   if(upBBdiff > PointATR(0))
//      upBB = BB14/4;
//   if(upBBdiff > PointATR(60))
//      upBB = BB14/2;
//   if(upBBdiff > PointATR(120))
//      upBB = BB14;
//
//   int indexLowBB = iLowest(_Symbol,PERIOD_M5, MODE_LOW, 50);
//   double downBBdiff = (BB.Lower(indexLowBB) - iLow(_Symbol, PERIOD_M5, indexLowBB));
//   if(downBBdiff > PointATR(0))
//      downBB = BB14/4;
//   if(downBBdiff > PointATR(60))
//      downBB = BB14/2;
//   if(downBBdiff > PointATR(120))
//      downBB = BB14;
//
//   m_order_open_long = BB.Middle(1) + PointATR(8) + MathMin(upBB , BB14);
//   m_order_open_short = BB.Middle(1) - PointATR(8) - MathMin(downBB , BB14);
//
//   if(BB.CountBarsUnderMiddle(60) <= 1)
//      if(iClose(_Symbol,PERIOD_M5,1) > BB.Middle(1) + BB14)
//         m_order_open_long = BB.Middle(1) + BB14;
//      else
//         m_order_open_long = iClose(_Symbol,PERIOD_M5,1) - PointATR(40);
//
//   if(BB.CountBarsOverMiddle(60) <= 1)
//      if(iClose(_Symbol,PERIOD_M5,1) < BB.Middle(1) - BB14)
//         m_order_open_short = BB.Middle(1) + BB14;
//      else
//         m_order_open_short = iClose(_Symbol,PERIOD_M5,1) + PointATR(40);
//
//
//   if(m_order_open_long - BB.Lower(1)  < PointATR(optBorder))
//   m_order_stop_long = BB.Lower(1) - PointATR(optSL);
//   else
//   m_order_stop_long = m_order_open_long - PointATR(optBorder);
//
//   m_order_take_long = BB.Middle(1) + PointATR(optTP);
//   m_order_expiration_long = TimeCurrent() + 5 * PeriodSeconds(PERIOD_M5);
//
//   if(BB.Upper(1) - m_order_open_short < PointATR(optBorder))
//   m_order_stop_short = BB.Upper(1) + PointATR(optSL);
//   else
//   m_order_stop_short = m_order_open_short + PointATR(optBorder);
//   
//   m_order_take_short = BB.Middle(1) - PointATR(optTP);
//   m_order_expiration_short = TimeCurrent() + 5 * PeriodSeconds(PERIOD_M5);

}

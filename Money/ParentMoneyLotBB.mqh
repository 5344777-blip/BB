#include <Expert\ExpertMoney.mqh>
#include "..\SubExpert.mqh"

class CParentMoneyLotBB : public CExpertMoney
{
   public: CParentMoneyLotBB();
   public: ~CParentMoneyLotBB(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

   protected: double m_lots;

   public: double GetFixLot(){return _fixLot;};
   protected: double _fixLot;
   protected: double _averATRPrice;
   protected: double _averPrice;
};


CParentMoneyLotBB::CParentMoneyLotBB()
{
   m_lots = 0.1;

   _fixLot = 0.1;

   if(InpSymbol == EURUSD)
   {
      _averATRPrice = 0.006;
   }
   if(InpSymbol == GBPUSD)
   {
      _averATRPrice = 0.008;
   }
   if(InpSymbol == USDJPY)
   {
      _averATRPrice = 1.1;
   }
   if(InpSymbol == EURCHF)
   {
      _averATRPrice = 0.006;
   }
   if(InpSymbol == EURGBP)
   {
      _averATRPrice = 0.0045;
   }
   if(InpSymbol == WTI)
   {
      _averATRPrice = 2.3;
   }
   if(InpSymbol == NQ100)
   {
      _averATRPrice = 210;
   }
   if(InpSymbol == NIKK225)
   {
      _averATRPrice =  200;
   }
   if(InpSymbol == SPX500)
   {
      _averATRPrice =  55;
   }
   if(InpSymbol == GOLD)
   {
      _averATRPrice = 21;
   }
   if(InpSymbol == SILVER)
   {
      _averATRPrice = 0.5;
   }
   if(InpSymbol == BTCUSD)
   {
   ////BNB
   //  _averATRPrice = 50;

   //BTC
      _averATRPrice = 900;
     
     //sol
     // _averATRPrice = 20;
   }
   if(InpSymbol == ETHUSD)
   {
      _averATRPrice = 70;
   }
   if(InpSymbol == AUDUSD)
   {
      _averATRPrice = 0.006;
   }
   if(InpSymbol == NZDUSD)
   {
      _averATRPrice = 0.0055;
   }
   if(InpSymbol == USDCAD)
   {
      _averATRPrice = 0.0075;
   }
   if(InpSymbol == GBPJPY)
   {
      _averATRPrice = 1.3;
   }
}


double CParentMoneyLotBB::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);

}


double CParentMoneyLotBB::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

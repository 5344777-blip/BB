#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotReversalM1 : public CParentMoneyLotBB
{
   public: CMoneyLotReversalM1(){_fixLot = InpSubLotM1;};
   public: ~CMoneyLotReversalM1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotReversalM1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotReversalM1::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

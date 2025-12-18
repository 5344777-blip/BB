#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotReversalM5 : public CParentMoneyLotBB
{
   public: CMoneyLotReversalM5(){_fixLot = InpSubLotM5;};
   public: ~CMoneyLotReversalM5(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotReversalM5::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotReversalM5::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

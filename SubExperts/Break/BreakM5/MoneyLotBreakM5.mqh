#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBreakM5 : public CParentMoneyLotBB
{
   public: CMoneyLotBreakM5(){_fixLot = InpSubLotM5;};
   public: ~CMoneyLotBreakM5(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBreakM5::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBreakM5::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

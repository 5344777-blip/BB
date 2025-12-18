#include "..\..\..\Money\ParentMoneyLotBB.mqh"


class CMoneyLotBreakM1 : public CParentMoneyLotBB
{
   public: CMoneyLotBreakM1(){_fixLot = InpSubLotM1;};
   public: ~CMoneyLotBreakM1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBreakM1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBreakM1::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

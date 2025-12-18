#include "..\..\..\Money\ParentMoneyLotBB.mqh"


class CMoneyLotBreakM30 : public CParentMoneyLotBB
{
   public: CMoneyLotBreakM30(){_fixLot = InpSubLotM30;};
   public: ~CMoneyLotBreakM30(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBreakM30::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBreakM30::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

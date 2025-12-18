#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotMA120 : public CParentMoneyLotBB
{
   public: CMoneyLotMA120(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotMA120(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotMA120::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotMA120::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

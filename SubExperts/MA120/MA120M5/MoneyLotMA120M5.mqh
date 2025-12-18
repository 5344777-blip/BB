#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotMA120M5 : public CParentMoneyLotBB
{
   public: CMoneyLotMA120M5(){_fixLot = InpSubLotM5;};
   public: ~CMoneyLotMA120M5(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotMA120M5::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotMA120M5::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

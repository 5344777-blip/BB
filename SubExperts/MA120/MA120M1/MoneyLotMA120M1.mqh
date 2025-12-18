#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotMA120M1 : public CParentMoneyLotBB
{
   public: CMoneyLotMA120M1(){_fixLot = InpSubLotM1;};
   public: ~CMoneyLotMA120M1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotMA120M1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotMA120M1::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

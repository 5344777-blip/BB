#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBBM1 : public CParentMoneyLotBB
{
   public: CMoneyLotBBM1(){_fixLot = InpSubLotM1;};
   public: ~CMoneyLotBBM1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBBM1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBBM1::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

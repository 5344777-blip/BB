#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBBM5 : public CParentMoneyLotBB
{
   public: CMoneyLotBBM5(){_fixLot = InpSubLotM5;};
   public: ~CMoneyLotBBM5(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBBM5::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBBM5::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

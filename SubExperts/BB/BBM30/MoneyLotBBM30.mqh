#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBBM30 : public CParentMoneyLotBB
{
   public: CMoneyLotBBM30(){_fixLot = InpSubLotM30;};
   public: ~CMoneyLotBBM30(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBBM30::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBBM30::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

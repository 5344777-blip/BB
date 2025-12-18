#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBB : public CParentMoneyLotBB
{
   public: CMoneyLotBB(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotBB(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBB::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBB::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

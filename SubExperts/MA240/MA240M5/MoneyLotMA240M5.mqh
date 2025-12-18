#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotMA240M5 : public CParentMoneyLotBB
{
   public: CMoneyLotMA240M5(){_fixLot = InpSubLotM5;};
   public: ~CMoneyLotMA240M5(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotMA240M5::CheckOpenLong(double price,double sl)
{

   return _averATRPrice / ATR(1);
}


double CMoneyLotMA240M5::CheckOpenShort(double price,double sl)
{

   return _averATRPrice / ATR(1);
}

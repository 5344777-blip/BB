#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotMA240M1 : public CParentMoneyLotBB
{
   public: CMoneyLotMA240M1(){_fixLot = InpSubLotM5;};
   public: ~CMoneyLotMA240M1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotMA240M1::CheckOpenLong(double price,double sl)
{

   return _averATRPrice / ATR(1);
}


double CMoneyLotMA240M1::CheckOpenShort(double price,double sl)
{

   return _averATRPrice / ATR(1);
}

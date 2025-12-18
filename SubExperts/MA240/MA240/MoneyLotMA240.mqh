#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotMA240 : public CParentMoneyLotBB
{
   public: CMoneyLotMA240(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotMA240(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotMA240::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotMA240::CheckOpenShort(double price,double sl)
{
   return  _averATRPrice / ATR(1);
}

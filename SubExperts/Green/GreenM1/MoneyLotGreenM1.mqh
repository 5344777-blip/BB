#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotGreenM1 : public CParentMoneyLotBB
{
   public: CMoneyLotGreenM1(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotGreenM1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotGreenM1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotGreenM1::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotGreenM5 : public CParentMoneyLotBB
{
   public: CMoneyLotGreenM5(){_fixLot = InpSubLotM5;};
   public: ~CMoneyLotGreenM5(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotGreenM5::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotGreenM5::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

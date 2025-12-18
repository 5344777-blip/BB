#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotGreenM30 : public CParentMoneyLotBB
{
   public: CMoneyLotGreenM30(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotGreenM30(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotGreenM30::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotGreenM30::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

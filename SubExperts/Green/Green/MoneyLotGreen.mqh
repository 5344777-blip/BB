#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotGreen : public CParentMoneyLotBB
{
   public: CMoneyLotGreen(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotGreen(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotGreen::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotGreen::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

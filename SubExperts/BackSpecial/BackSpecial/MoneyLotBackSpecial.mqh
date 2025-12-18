#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBackSpecial : public CParentMoneyLotBB
{
   public: CMoneyLotBackSpecial(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotBackSpecial(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBackSpecial::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBackSpecial::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

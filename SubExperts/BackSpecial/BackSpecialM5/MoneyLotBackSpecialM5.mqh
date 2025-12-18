#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBackSpecialM5 : public CParentMoneyLotBB
{
   public: CMoneyLotBackSpecialM5(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotBackSpecialM5(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBackSpecialM5::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBackSpecialM5::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

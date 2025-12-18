#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotMA120H1 : public CParentMoneyLotBB
{
   public: CMoneyLotMA120H1(){_fixLot = InpSubLotH1;};
   public: ~CMoneyLotMA120H1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotMA120H1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotMA120H1::CheckOpenShort(double price,double sl)
{
    return _averATRPrice / ATR(1);
}

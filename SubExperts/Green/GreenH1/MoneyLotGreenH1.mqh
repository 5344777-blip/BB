#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotGreenH1 : public CParentMoneyLotBB
{
   public: CMoneyLotGreenH1(){_fixLot = InpSubLotH1;};
   public: ~CMoneyLotGreenH1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotGreenH1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotGreenH1::CheckOpenShort(double price,double sl)
{
    return _averATRPrice / ATR(1);
}

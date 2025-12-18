#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBBH1 : public CParentMoneyLotBB
{
   public: CMoneyLotBBH1(){_fixLot = InpSubLotH1;};
   public: ~CMoneyLotBBH1(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBBH1::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBBH1::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

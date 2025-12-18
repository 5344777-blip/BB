#include "..\..\..\Money\ParentMoneyLotBB.mqh"

class CMoneyLotBreak : public CParentMoneyLotBB
{
   public: CMoneyLotBreak(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotBreak(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotBreak::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotBreak::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

#include "..\..\..\Money\ParentMoneyLotBB.mqh"


class CMoneyLotReversal : public CParentMoneyLotBB
{
   public: CMoneyLotReversal(){_fixLot = InpSubLotM15;};
   public: ~CMoneyLotReversal(){};

   public: virtual double CheckOpenLong(double price,double sl);
   public: virtual double CheckOpenShort(double price,double sl);

};


double CMoneyLotReversal::CheckOpenLong(double price,double sl)
{
   return _averATRPrice / ATR(1);
}


double CMoneyLotReversal::CheckOpenShort(double price,double sl)
{
   return _averATRPrice / ATR(1);
}

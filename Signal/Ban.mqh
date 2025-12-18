#include <Expert\ExpertTrailing.mqh>
#include "..\SubExpert.mqh"


class CBan: public CObject
{
   public: CBan(){};
   public: ~CBan(){};

   public: virtual bool CheckBanLong();
   CArrayObj _banLong;
};


bool CheckBanLong()
{
   for(int i = 0;i < _banLong.Total();i++)
   {
      if(_banLong.At(i)) return true;      
   }
   return false;
}
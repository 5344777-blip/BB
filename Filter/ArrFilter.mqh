#include "ArrFilterBase.mqh"

class CArrFilter : public CArrFilterBase
{
   public:  ~CArrFilter(){};

   protected: bool Check(int numberBar);

   public: bool CheckLong(int numberBar);
   public: bool CheckShort(int numberBar);

   public: virtual void CreateAndAdd();

   protected: virtual bool Off(){return true;};
   private: virtual bool Test() = 0;
   private: virtual bool Trade(int numberBar){return true;};

   public: void virtual CreateAndAdd_P1() = 0;
   public: void CreateAndAdd_P2(){};

   public: void SetValueFilterForLong();
   public: void SetValueFilterForShort();
};


bool CArrFilter::CheckLong(int numberBar)
{
   CreateAndAdd();

   for(int i = 0; i < TotalFilter(); i++)
      At(i).SetForLong(numberBar);

   return Check(numberBar);
}


bool CArrFilter::CheckShort(int numberBar)
{
   CreateAndAdd();

   for(int i = 0; i < TotalFilter(); i++)
      At(i).SetForShort(numberBar);

   return Check(numberBar);
}


bool CArrFilter::Check(int numberBar)
{

   switch(_mode)
   {
      case _OFF: return Off(); break;
      default: return Trade(numberBar); break;
   }

   return false;
}


void CArrFilter::CreateAndAdd()
{
   CreateAndAdd_P1();
   CreateAndAdd_P2();

   if(_mode != _OFF)
   {
      AddSubTest();
   }
}


void CArrFilter::SetValueFilterForLong()
{
   for(int i = 0; i < TotalFilter(); i++)
      At(i).SetForLong();
}


void CArrFilter::SetValueFilterForShort()
{
   for(int i = 0; i < TotalFilter(); i++)
      At(i).SetForShort();
}

#include <Expert\ExpertTrailing.mqh>
#include "..\SubExpert.mqh"
#include "..\Filter\OptObj_PC0.mqh"
//#include "..\Filter\OptObj_PC_Time.mqh"
//#include "..\Filter\OptObj_BasePCTP1.mqh"
//#include "..\Filter\OptObj_BasePCSL1.mqh"


class CPositionClose
{
   public: CPositionClose(){/*_PC_Time = new COptObj_PC_Time();*/};
   public: ~CPositionClose(){delete _PC0; /*delete _PC_Time; delete _PCSL1; delete _PCSL2; delete _PCTP1; delete _PCTP2;*/};

   public: virtual bool CheckPositionCloseLong(CPositionInfo* position, double tp);
   public: virtual bool CheckPositionCloseShort(CPositionInfo* position, double tp);

   protected: COptObj_PC0* _PC0;
   //protected: COptObj_PC_Time* _PC_Time;
   //protected: COptObj_BasePCSL1* _PCSL1;
   //protected: COptObj_BasePCSL1* _PCSL2;
   //protected: COptObj_BasePCTP1* _PCTP1;
   //protected: COptObj_BasePCTP1* _PCTP2;
   private: virtual void CreatNewFields() = 0;
   private: void DeleteFields();
   private: void RefreshFields();
};


void CPositionClose::RefreshFields()
{
   DeleteFields();
   CreatNewFields();
}


void CPositionClose::DeleteFields()
{
   //delete(_PCTP1);
   //delete(_PCTP2);
   //delete(_PCSL1);
   //delete(_PCSL2);
}


bool CPositionClose::CheckPositionCloseLong(CPositionInfo *position, double tp)
{
   RefreshFields();
   /*bool pcTime = _PC_Time.CheckClose();
   if(pcTime)
      return true;*/

   bool pcF0 = _PC0.CheckPC0Long(position);
   if (!pcF0)
      return true;

   /*bool pcTpF1 = _PCTP1.CheckLong(position,tp);
   if(!pcTpF1)
   {
      return true;
   }

   bool pcSlF1 = _PCSL1.CheckLong(position);
   if(!pcSlF1)
   {
      return true;
   }

   bool pcTpF2 = _PCTP2.CheckLong(position,tp);
   if(!pcTpF2)
   {
      return true;
   }

   bool pcSlF2 = _PCSL2.CheckLong(position);
   if(!pcSlF2)
   {
      return true;
   }*/

   return false;
}


bool CPositionClose::CheckPositionCloseShort(CPositionInfo* position, double tp)
{
   RefreshFields();
   /*bool pcTime = _PC_Time.CheckClose();
   if(pcTime)
      return true;*/

   bool pcF0 = _PC0.CheckPC0Short(position);
   if (!pcF0)
      return true;

   /*bool pcTpF1 = _PCTP1.CheckShort(position,tp);
   if(!pcTpF1)
   {
      return true;
   }

   bool pcSlF1 = _PCSL1.CheckShort(position);
   if(!pcSlF1)
   {
      return true;
   }

   bool pcTpF2 = _PCTP2.CheckShort(position,tp);
   if(!pcTpF2)
   {
      return true;
   }

   bool pcSlF2 = _PCSL2.CheckShort(position);
   if(!pcSlF2)
   {
      return true;
   }*/

   return false;
}

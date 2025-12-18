#include "GreenDayBull.mqh"

class CArrayGreenDayBull : public CArrayObj
{  
   public: bool IsGreenDay (int index);
   public: bool IsGreenDay (datetime date);
   public: bool IsGreenDay (void);

   public: CGreenDay *At(const int index) const;
   public: CArrayGreenDayBull(CCustomBB *bb, CiCustom *atr,int countBarInCanal,int countBarOutCanal,int distance,color drawColor,string patternsName,bool isDraw=true,int widthDraw = 1);
   public: ~CArrayGreenDayBull();

   private: bool isInit;
   public: void Refresh(int shift = 0);

   private: CCustomBB *m_BB;
   public: CCustomBB *GetBB(){return m_BB;};
   private: CiCustom *m_ATR;
   private: bool Add(CObject *obj);

   private: int _CountBarInCanal;
   private: int _CountBarOutCanal;
   private: int _Distance;
   private: color _DrawColor;

   private: CGreenDayBull *_tempDay;
   private: int _widthDraw;
   public: int WidthDraw(){return _widthDraw;};
   private: bool _isDraw;
   public: bool IsDraw(){return _isDraw;};

   private: string _patternsName;
};


CArrayGreenDayBull::CArrayGreenDayBull(CCustomBB *bb, CiCustom *atr,int countBarInCanal,int countBarOutCanal,int distance,color drawColor,string patternsName,bool isDraw=true,int widthDraw = 1)
{
   m_BB = bb;
   m_ATR = atr;
   isInit = false;
   _CountBarInCanal = countBarInCanal;
   _CountBarOutCanal = countBarOutCanal;
   _Distance = distance;
   _DrawColor = drawColor;

   _tempDay = new CGreenDayBull(m_BB,m_ATR,_CountBarInCanal,_CountBarOutCanal,_Distance,_DrawColor,_patternsName,isDraw,widthDraw);
   _tempDay.MakeFictitious();
   Add(new CGreenDayBull(_tempDay));

   delete _tempDay;

   _tempDay = new CGreenDayBull(m_BB,m_ATR,_CountBarInCanal,_CountBarOutCanal,_Distance,_DrawColor,_patternsName,isDraw,widthDraw);

   _isDraw = isDraw;
   _widthDraw = widthDraw;
   _patternsName = patternsName;
}


CArrayGreenDayBull::~CArrayGreenDayBull()
{
   delete _tempDay;
}


CGreenDay *CArrayGreenDayBull::At(const int index) const
{
   return CArrayObj::At(index);
}

void CArrayGreenDayBull::Refresh(int shift = 0)
{
   if(Total() > 0 && !At(Total() - 1).isFinish)
   {
      CGreenDayBull *lastBear = At(Total() - 1);
      lastBear.Calculation(shift);
      if(lastBear.isFinish)
      {
         _tempDay = new CGreenDayBull(m_BB,m_ATR,_CountBarInCanal,_CountBarOutCanal,_Distance,_DrawColor,_patternsName,_isDraw,_widthDraw);
      }
   }
   else
   {
      _tempDay.Calculation(shift);
      if(_tempDay.isStart)
      {
         Add(new CGreenDayBull(_tempDay));
         delete _tempDay;
      }
   }
   if(Total() > 10) Delete(0);
}

bool CArrayGreenDayBull::Add(CObject *obj)
{
   return CArrayObj::Add(obj);
}


bool CArrayGreenDayBull::IsGreenDay(int index)
{
   return IsGreenDay(iTime(Symbol(),PERIOD_M15,1 + index));
}

bool CArrayGreenDayBull::IsGreenDay (datetime date)
{
   int total = Total();
   
   if (total == 0) return false; 
   
   if (At(total - 1).GetIsStart() && At(total - 1).GetIsFinish()) 
      if ( date <= At(total - 1).GetDtFinish() && date >= At(total - 1).GetDtStart() )
         return true;      
   if (At(total - 1).GetIsStart() && !At(total - 1).GetIsFinish() )
      if (date >= At(total - 1).GetDtStart() )
         return true;
    
   int i;
   for (i = total - 2; i >= 0 ; i--)
   {    
      if ( At(i).GetIsStart() )
      {
         if (date <= At(i).GetDtFinish() && date >= At(i).GetDtStart()) return true;
         if (date > At(i).GetDtFinish()) break;
      }
   }   

   return false;
}

bool CArrayGreenDayBull::IsGreenDay (void)
{
   return ( At(Total()-1).GetIsStart() );
}

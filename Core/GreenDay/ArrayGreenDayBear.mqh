#include "GreenDayBear.mqh"

class CArrayGreenDayBear : public CArrayObj
{  
   public: bool IsGreenDay (int index);
   public: bool IsGreenDay (datetime date);
   public: bool IsGreenDay (void);

   public: CGreenDay *At(const int index) const;
   public: CArrayGreenDayBear(CCustomBB *bb, CiCustom *atr,int countBarInCanal,int countBarOutCanal,int distance,color drawColor,string patternsName,bool isDraw=true,int widthDraw = 1);
   public: ~CArrayGreenDayBear();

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

   private: CGreenDayBear *_tempDay;
   private: int _widthDraw;
   public: int WidthDraw(){return _widthDraw;};
   private: bool _isDraw;
   public: bool IsDraw(){return _isDraw;};

   private: string _patternsName;
};


CArrayGreenDayBear::CArrayGreenDayBear(CCustomBB *bb, CiCustom *atr,int countBarInCanal,int countBarOutCanal,int distance,color drawColor,string patternsName,bool isDraw=true,int widthDraw = 1)
{
   m_BB = bb;
   m_ATR = atr;
   isInit = false;
   _CountBarInCanal = countBarInCanal;
   _CountBarOutCanal = countBarOutCanal;
   _Distance = distance;
   _DrawColor = drawColor;

   _tempDay = new CGreenDayBear(m_BB,m_ATR,_CountBarInCanal,_CountBarOutCanal,_Distance,_DrawColor,_patternsName,isDraw,widthDraw);
   _tempDay.MakeFictitious();
   Add(new CGreenDayBear(_tempDay));

   delete _tempDay;

   _tempDay = new CGreenDayBear(m_BB,m_ATR,_CountBarInCanal,_CountBarOutCanal,_Distance,_DrawColor,_patternsName,isDraw,widthDraw);

   _isDraw = isDraw;
   _widthDraw = widthDraw;
   _patternsName = patternsName;
}


CArrayGreenDayBear::~CArrayGreenDayBear()
{
   delete _tempDay;
}


CGreenDay *CArrayGreenDayBear::At(const int index) const
{
   return CArrayObj::At(index);
}

void CArrayGreenDayBear::Refresh(int shift = 0)
{
   if(Total() > 0 && !At(Total() - 1).isFinish)
   {
      CGreenDayBear *lastBear = At(Total() - 1);
      lastBear.Calculation(shift);
      if(lastBear.isFinish)
      {
         _tempDay = new CGreenDayBear(m_BB,m_ATR,_CountBarInCanal,_CountBarOutCanal,_Distance,_DrawColor,_patternsName,_isDraw,_widthDraw);
      }
   }
   else
   {
      _tempDay.Calculation(shift);
      if(_tempDay.isStart)
      {
         Add(new CGreenDayBear(_tempDay));
         delete _tempDay;
      }
   }
   if(Total() > 10) Delete(0);
}

bool CArrayGreenDayBear::Add(CObject *obj)
{
   return CArrayObj::Add(obj);
}


bool CArrayGreenDayBear::IsGreenDay(int index)
{
   return IsGreenDay(iTime(Symbol(),PERIOD_M15,1 + index));
}

bool CArrayGreenDayBear::IsGreenDay (datetime date)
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

bool CArrayGreenDayBear::IsGreenDay (void)
{
   return ( At(Total()-1).GetIsStart() );
}

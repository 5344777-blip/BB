#include <Arrays\ArrayObj.mqh>
#include "Red.mqh"
#include "RedBull.mqh"


class CArrayRedBull : public CArrayRed
{  
   public: CRedBull *At(const int index) const;
   public: CArrayRedBull(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,double distanse = 0.95);
   public: ~CArrayRedBull();

   public: void Calculation(int shift = 0);

   virtual bool Add(CAreaWave *element);
};


CArrayRedBull::CArrayRedBull(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,double distanse = 0.95)
{
   _arrayGreenDayBear = arrayGreenDayBear;
   _arrayGreenDayBull = arrayGreenDayBull;

   _MA = ma;

   m_BB = _arrayGreenDayBull.GetBB();
   _timeframe = m_BB.Period();
   _timeFrame = m_BB.Period();
   _widthDraw = arrayGreenDayBull.WidthDraw();
   _isDraw = arrayGreenDayBull.IsDraw();
   _zIndex = 0;
   _isInit = false;
   _distanse = distanse;
}


CArrayRedBull::~CArrayRedBull()
{
}


CRedBull *CArrayRedBull::At(const int index) const
{
   return CArrayObj::At(index);
}


void CArrayRedBull::Calculation(int shift = 0)
{
   if(!_isInit)
   {
      _isInit = true;

      Add(NewWave());
      At(0)._headArray = GetPointer(this);
      At(0).MakeFictitious();
   }

   if(iTime(Symbol(),_timeframe,shift) == _dtLastRefresh)
      return;
   else
      _dtLastRefresh = iTime(Symbol(),_timeframe,shift);

   CArraySubWave::Calculation(shift);

   if(Total() > 10)
      Delete(0);
}


bool CArrayRedBull::Add(CAreaWave *element)
{
   IncZIndex();

   CRed *h = (CRed*)element;
   h.SetZIndex(_zIndex);
   _arrayWave.ResetZIndex();
   _newZIndexBeInc = false;


   return CArrayObj::Add(element);
}

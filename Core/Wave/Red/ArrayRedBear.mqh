#include <Arrays\ArrayObj.mqh>
#include "ArrayRed.mqh"
#include "RedBear.mqh"


class CArrayRedBear: public CArrayRed
{
   public: CRedBear *At(const int index) const;
   public: CArrayRedBear(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma);
   public: ~CArrayRedBear();

   public: void Calculation(int shift = 0);

   virtual bool Add(CAreaWave *element);
};


CArrayRedBear::CArrayRedBear(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma)
{
   _arrayGreenDayBear = arrayGreenDayBear;
   _arrayGreenDayBull = arrayGreenDayBull;

   _MA = ma;

   m_BB = _arrayGreenDayBear.GetBB();
   _timeframe = m_BB.Period();
   _timeFrame = m_BB.Period();
   _widthDraw = arrayGreenDayBear.WidthDraw();
   _isDraw = arrayGreenDayBear.IsDraw();
   _zIndex = 0;
   _isInit = false;
}


CArrayRedBear::~CArrayRedBear()
{
}


CRedBear *CArrayRedBear::At(const int index) const
{
   return CArrayObj::At(index);
}


void CArrayRedBear::Calculation(int shift = 0)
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


bool CArrayRedBear::Add(CAreaWave *element)
{
   IncZIndex();

   CRed *h = (CRed*)element;
   h.SetZIndex(_zIndex);
   _arrayWave.ResetZIndex();
   _newZIndexBeInc = false;


   return CArrayObj::Add(element);
}

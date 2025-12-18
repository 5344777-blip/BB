#include <Expert\Expert.mqh>
#include <Math\Stat\Normal.mqh>
#include "GreenDayBull.mqh"
#include "../Area.mqh"

class CGreenDayBullAdvanced : public CGreenDayBull
{
   private: CArea _areaContinue;
   public: CArea *GetContinue(){return GetPointer(_areaContinue);}

   public: CGreenDayBullAdvanced();
   public: CGreenDayBullAdvanced(CCustomBB *BB,CiCustom *ATR,int _countUnder,int _countOver,int _distance,color _drawColor,string _patternsName,bool isDraw=true,int widthDraw = 1);
   public: ~CGreenDayBullAdvanced();
   public: CGreenDayBullAdvanced(const CGreenDayBullAdvanced &greenDay);
   public: CGreenDayBullAdvanced(const CGreenDayBull &greenDay);
   public: virtual void Calculation(int shift);//нужно для определения зеленных дней до запуска эксперта
   public: virtual void Calculation(void){Calculation(0);};

   public: void Draw(int shift = 0);
};

CGreenDayBullAdvanced::CGreenDayBullAdvanced(CCustomBB *BB,CiCustom *ATR,int _countOver,int _countUnder,int _distance,color _clr,string _patternsName,bool isDraw=true,int widthDraw = 1)
:CGreenDayBull(BB, ATR, _countOver, _countUnder, _distance, _clr, _patternsName, isDraw=true,widthDraw)
{
}

CGreenDayBullAdvanced::CGreenDayBullAdvanced()
{
   _areaContinue.SetObjname("con");
   _areaContinue.SetColorDraw(clrLime);
   _areaContinue._timeFrame = _timeframe;
}

CGreenDayBullAdvanced::~CGreenDayBullAdvanced()
{
}

CGreenDayBullAdvanced::CGreenDayBullAdvanced(const CGreenDayBullAdvanced &greenDay):
CGreenDayBull(greenDay)
{
}

CGreenDayBullAdvanced::CGreenDayBullAdvanced(const CGreenDayBull &greenDay):
CGreenDayBull(greenDay)
{
   _areaContinue.SetObjname("con");
   _areaContinue.SetColorDraw(clrLime);
   _areaContinue._timeFrame = _timeframe;
}

void CGreenDayBullAdvanced::Calculation(int shift)
{
   CGreenDayBull::Calculation(shift);

   if(dtStopGreenDay == iTime(Symbol(),_timeframe,1 + shift))
   {
      _areaContinue.SetStart(shift);
   }

   if(isFinish)
   {
      if(m_BB.IsTouchMiddleTop(1 + shift) && !_areaContinue.IsFinish())
      {
         _areaContinue.SetFinish(shift);
      }

      if(iHigh(Symbol(),_timeframe,1 + shift) - High() > -PointATR(35) && !_areaContinue.IsSpecial() &&
      dtStopGreenDay != iTime(_Symbol, _timeframe,1 + shift))
      {
         _areaContinue.SetSpecial(shift);
      }
   }
   Draw(shift);
}

void CGreenDayBullAdvanced::Draw(int shift = 0)
{
   if(!_isDraw) return;

   _areaContinue.SetWidthDraw(_widthDraw);
   _areaContinue.SetIsDraw(_isDraw);
   _areaContinue.Draw(shift);
}

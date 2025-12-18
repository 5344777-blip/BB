#include <Expert\Expert.mqh>
#include <Math\Stat\Normal.mqh>
#include "GreenDayBear.mqh"
#include "../Area.mqh"
#include "AreaContinueForGreenDay.mqh"

class CGreenDayBearAdvanced : public CGreenDayBear
{
   private: CAreaContinueForGreenDay _areaContinue;
   public: CArea *GetContinue(){return GetPointer(_areaContinue);}

   public: CGreenDayBearAdvanced();
   public: CGreenDayBearAdvanced(CCustomBB *BB,CiCustom *ATR,int _countUnder,int _countOver,int _distance,color _drawColor,string _patternsName,bool isDraw=true,int widtDraw = 1);
   public: ~CGreenDayBearAdvanced();
   public: CGreenDayBearAdvanced(const CGreenDayBearAdvanced &greenDay);
   public: CGreenDayBearAdvanced(const CGreenDayBear &greenDay);
   public: virtual void Calculation(int shift);//нужно для определения зеленных дней до запуска эксперта
   public: virtual void Calculation(void){Calculation(0);};

   public: void Draw(int shift = 0);
};

CGreenDayBearAdvanced::CGreenDayBearAdvanced(CCustomBB *BB,CiCustom *ATR,int _countOver,int _countUnder,int _distance,color _clr,string _patternsName,bool isDraw=true,int widthDraw = 1)
:CGreenDayBear(BB, ATR, _countOver, _countUnder, _distance, _clr, _patternsName, isDraw, widthDraw)
{
}

CGreenDayBearAdvanced::CGreenDayBearAdvanced()
{
   _areaContinue.SetObjname("con");
   _areaContinue.SetColorDraw(clrLime);
   _areaContinue._timeFrame = _timeframe;
}

CGreenDayBearAdvanced::~CGreenDayBearAdvanced()
{
}

CGreenDayBearAdvanced::CGreenDayBearAdvanced(const CGreenDayBearAdvanced &greenDay):
CGreenDayBear(greenDay)
{
   _areaContinue = greenDay._areaContinue;
}

CGreenDayBearAdvanced::CGreenDayBearAdvanced(const CGreenDayBear &greenDay):
CGreenDayBear(greenDay)
{
   _areaContinue.SetObjname("con");
   _areaContinue.SetColorDraw(clrLime);
   _areaContinue._timeFrame = _timeframe;
}

void CGreenDayBearAdvanced::Calculation(int shift)
{
   CGreenDayBear::Calculation(shift);

   if(dtStopGreenDay == iTime(Symbol(),_timeframe,1 + shift))
   {
      _areaContinue.SetStart(shift);
   }

   if(isFinish)
   {
      if(m_BB.IsTouchMiddleBottom(1 + shift) && !_areaContinue.IsFinish())
      {
         _areaContinue.SetFinish(shift);
      }

      if(iLow(Symbol(),_timeframe,1 + shift) - Low() < PointATR(35) && !_areaContinue.IsSpecial() &&
      dtStopGreenDay != iTime(_Symbol, _timeframe,1 + shift))
      {
         _areaContinue.SetSpecial(shift);
      }
   }
   _areaContinue.Calculation(shift);
   Draw(shift);
}

void CGreenDayBearAdvanced::Draw(int shift = 0)
{
   if(!_isDraw) return;

   _areaContinue.SetWidthDraw(_widthDraw);
   _areaContinue.SetIsDraw(_isDraw);
   _areaContinue.Draw(shift);
}

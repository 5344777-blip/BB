#include "..\MA\ArrayMABull.mqh"
#include "..\MA\MABull.mqh"
#include "..\Aqua\ArrayAquaBull.mqh"
#include "..\Aqua\AquaBull.mqh"
#include "..\Magenta\ArrayMagentaBull.mqh"
#include "..\Magenta\MagentaBull.mqh"
#include "..\..\GreenDay\GreenDayBullAdvanced.mqh"


class CRedBull : public CRed
{
   public: CArrayMABull* _arraySubWaveMA;
   public: CArrayMABull* GetArrayGold() {return _arraySubWaveMA;};

   public: CArrayMABull* _arraySubWaveBB;
   public: CArrayMABull* GetArrayBlue() {return _arraySubWaveBB;};

   public: CArrayAquaBull* _arraySubWaveAqua;
   public: CArrayAquaBull* GetArrayAqua() {return _arraySubWaveAqua;};

   public: CArrayMagentaBull* _arraySubWaveMagenta;
   public: CArrayMagentaBull* GetArrayMagenta() {return _arraySubWaveMagenta;};

   public: CRedBull(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,bool isDraw = true,int widthDraw = 1);
   public: ~CRedBull();

   public: virtual void Calculation(int shift = 0);
   protected: void CalculationGreenDays(int shift = 0);

   private: CGreenDayBullAdvanced _greenDays[];
   public: int TotalGreenDays(){return ArraySize(_greenDays);};
   public: CGreenDayBullAdvanced *GetGreenDay(int i){if (ArraySize(_greenDays) == 0)return NULL; return GetPointer(_greenDays[i]);};
   public: int TotalStopedGreenDays();

   protected: void Draw(int shift = 0);

   protected: bool _isTouchLowerTop;
   public: bool IsTouchLowerTop() {return _isTouchLowerTop;};

   public: int CountStopedGreenDay(int index);

   public: void MakeFictitious();

   protected: virtual bool IsConditionSpecial(int shift = 0){return false;};
   public: virtual void SetStart(int shift = 0);
   public: int NumbersBeginningGreenDayInMagenta(int indexMagenta);
};


void CRedBull::SetStart(int shift = 0)
{
   CGreenDay *lastGreenDayBull = _arrayGreenDayBull.At(_arrayGreenDayBull.Total() - 1);
   int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBull.dtStartGreenDay,iTime(Symbol(),_timeFrame,1));
   CArea::SetStart(shift);
}


CRedBull::CRedBull(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,bool isDraw = true,int widthDraw = 1)
{
   _arrayGreenDayBull = arrayGreenDayBull;
   _arrayGreenDayBear = arrayGreenDayBear;
   m_BB = _arrayGreenDayBull.GetBB();

   _MA = ma;

   _timeFrame = m_BB.Period();

   _widthDraw = widthDraw;
   _isDraw = isDraw;
   _objname = "Red";
   _colorDraw = clrRed;

   _isTouchLowerTop = false;
   _isFinish = false;
   _dtFinish = 0;

   _graphicsSettingsStruct._objname = "Red";
   _graphicsSettingsStruct._colorDraw = clrRed;
   _graphicsSettingsStruct._isDraw = _isDraw;
   _graphicsSettingsStruct._widthDraw = _widthDraw;
}


CRedBull::~CRedBull()
{
   ArrayFree(_greenDays);

   delete _arraySubWaveMagenta;
   delete _arraySubWaveAqua;
   delete _arraySubWaveBB;
   delete _arraySubWaveMA;
}


void CRedBull::MakeFictitious()
{
   SetStart(10010);
   SetFinish(10000);

   CGreenDayBullAdvanced lastGreenDayBullAdvanced = _arrayGreenDayBull.At(0);
   ArrayResize(_greenDays,ArraySize(_greenDays) + 1);
   _greenDays[ArraySize(_greenDays) -1] = lastGreenDayBullAdvanced;
}


void CRedBull::Calculation(int shift = 0)
{
   if(_isFinish) return;

   CAreaWave::Calculation(shift);

   if(!_isStart)return;
   if(m_BB.IsTouchLowerTop(shift))
   {
      _isTouchLowerTop = true;
   }

   CalculationGreenDays(shift);

   _arraySubWaveBB.Calculation(shift);
   _arraySubWaveMA.Calculation(shift);
   _arraySubWaveAqua.Calculation(shift);
   _arraySubWaveMagenta.Calculation(shift);

   Draw(shift);
}


void CRedBull::CalculationGreenDays(int shift = 0)
{
   int countGreensDays = _arrayGreenDayBull.Total();
   CGreenDayBullAdvanced lastGreenDayBullAdvanced = (CGreenDayBull*) _arrayGreenDayBull.At(countGreensDays - 1);

   int indexStop = Bars(Symbol(),_timeFrame,lastGreenDayBullAdvanced.dtStopGreenDay,iTime(Symbol(),_timeFrame,1 + shift));
   int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBullAdvanced.dtStartGreenDay,iTime(Symbol(),_timeFrame,1 + shift));

   if(ArraySize(_greenDays) > 0 ? (lastGreenDayBullAdvanced.dtPenetraition != _greenDays[ArraySize(_greenDays) -1].dtPenetraition) : (!lastGreenDayBullAdvanced.isFinish))
   {
      if(ArraySize(_greenDays) > 0)
      {
         _greenDays[ArraySize(_greenDays) -1].Calculation(shift);
         _greenDays[ArraySize(_greenDays) -1].GetContinue().SetFinish(shift);
      }

      ArrayResize(_greenDays,ArraySize(_greenDays) + 1);
      _greenDays[ArraySize(_greenDays) -1] = lastGreenDayBullAdvanced;
   }

   if(ArraySize(_greenDays) > 0)
      _greenDays[ArraySize(_greenDays) -1].Calculation(shift);
}


void CRedBull::Draw(int shift = 0)
{
   CArea::Draw(shift);

   if(!_isDraw) return;

   int countBars = Bars(Symbol(),_timeFrame,_dtStart,iTime(Symbol(),_timeFrame,shift + 1));
   int indexHigh = iHighest(Symbol(),_timeFrame,MODE_HIGH,countBars,shift + 1);
   int indexLow = iLowest(Symbol(),_timeFrame,MODE_LOW,countBars,shift + 1);

   int lenghtWave = Bars(Symbol(),_timeFrame,Start(),iTime(Symbol(),_timeFrame,1 + shift));
   int numberBarOfDraw = lenghtWave / 2 + shift;
   int offset = int((iHigh(Symbol(),_timeFrame, indexHigh) - iHigh(Symbol(),_timeFrame,numberBarOfDraw)) / _Point + 100);
   DrawNumber(numberBarOfDraw, _timeFrame, clrRed, offset, "zIndex = " + IntegerToString(_zIndex), "zIndex" + TimeToString(_dtStart));
   DrawNumber(numberBarOfDraw, _timeFrame, clrRed, offset + 100, "newZIndex = " + IntegerToString(_newZIndex), "newZIndex" + TimeToString(_dtStart));
}


int CRedBull::CountStopedGreenDay(int index)
{
   int result = 0;

   for(int i = ArraySize(_greenDays) - 1; i >= 0; i--)
   {
      if(_greenDays[i].GetDtFinish() > iTime(Symbol(),_timeFrame,index))
         result++;
   }
   return result;
}


int CRedBull::TotalStopedGreenDays()
{
   if(ArraySize(_greenDays) == 0)
      return 0;

   if(_greenDays[ArraySize(_greenDays) - 1].isFinish)
      return ArraySize(_greenDays);

   if(!_greenDays[ArraySize(_greenDays) - 1].isFinish)
      return ArraySize(_greenDays) - 1;

   return 0;
}

int CRedBull::NumbersBeginningGreenDayInMagenta(int indexMagenta)
{
   int result = 0;

   if((indexMagenta >= 0) && (indexMagenta < _arraySubWaveMagenta.Total()))
   {
      CMagentaBull *magentaWave = _arraySubWaveMagenta.At(indexMagenta);
      result = magentaWave.GetNumbersBeginningGreenDay();
   }
   return result;
}

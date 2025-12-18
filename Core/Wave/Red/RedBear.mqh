#include "..\MA\ArrayMABear.mqh"
#include "..\MA\MABear.mqh"
#include "..\Aqua\ArrayAquaBear.mqh"
#include "..\Aqua\AquaBear.mqh"
#include "..\Magenta\ArrayMagentaBear.mqh"
#include "..\Magenta\MagentaBear.mqh"
#include "..\..\GreenDay\GreenDayBearAdvanced.mqh"


class CRedBear : public CRed
{
   public: CArrayMABear* _arraySubWaveMA;
   public: CArrayMABear* GetArrayGold() {return _arraySubWaveMA;};

   public: CArrayMABear* _arraySubWaveBB;
   public: CArrayMABear* GetArrayBlue() {return _arraySubWaveBB;};

   public: CArrayAquaBear* _arraySubWaveAqua;
   public: CArrayAquaBear* GetArrayAqua() {return _arraySubWaveAqua;};

   public: CArrayMagentaBear* _arraySubWaveMagenta;
   public: CArrayMagentaBear* GetArrayMagenta() {return _arraySubWaveMagenta;};

   public: CRedBear(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma,bool isDraw = true,int widthDraw = 1);
   public: ~CRedBear();

   public: virtual void Calculation(int shift = 0);
   protected: void CalculationGreenDays(int shift = 0);

   private: CGreenDayBearAdvanced _greenDays[];
   public: int TotalGreenDays(){return ArraySize(_greenDays);};
   public: CGreenDayBearAdvanced *GetGreenDay(int i){if (ArraySize(_greenDays) == 0)return NULL; return GetPointer(_greenDays[i]);};
   public: int TotalStopedGreenDays();

   protected: void Draw(int shift = 0);

   protected: bool _isTouchUpperBottom;
   public: bool IsTouchUpperBottom() {return _isTouchUpperBottom;};

   public: int CountStopedGreenDay(int index);

   public: void MakeFictitious();

   protected: virtual bool IsConditionSpecial(int shift = 0){return false;};
   public: virtual void SetStart(int shift = 0);
   public: int NumbersBeginningGreenDayInMagenta(int indexMagenta);
};


void CRedBear::SetStart(int shift = 0)
{
   CGreenDay *lastGreenDayBear = _arrayGreenDayBear.At(_arrayGreenDayBear.Total() - 1);
   int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBear.dtStartGreenDay,iTime(Symbol(),_timeFrame,1));
   CArea::SetStart(shift);
}


CRedBear::CRedBear(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma, bool isDraw = true,int widthDraw = 1)
{
   _arrayGreenDayBear = arrayGreenDayBear;
   _arrayGreenDayBull = arrayGreenDayBull;
   m_BB = _arrayGreenDayBear.GetBB();

   _MA = ma;

   _timeFrame = m_BB.Period();

   _widthDraw = widthDraw;
   _isDraw = isDraw;
   _objname = "Red";
   _colorDraw = clrRed;

   _isTouchUpperBottom = false;
   _isFinish = false;
   _dtFinish = 0;

   _graphicsSettingsStruct._objname = "Red";
   _graphicsSettingsStruct._colorDraw = clrRed;
   _graphicsSettingsStruct._isDraw = _isDraw;
   _graphicsSettingsStruct._widthDraw = _widthDraw;
}


CRedBear::~CRedBear()
{
   ArrayFree(_greenDays);

   delete _arraySubWaveMagenta;
   delete _arraySubWaveAqua;
   delete _arraySubWaveBB;
   delete _arraySubWaveMA;
}


void CRedBear::MakeFictitious()
{
   SetStart(10010);
   SetFinish(10000);

   CGreenDayBearAdvanced lastGreenDayBearAdvanced = _arrayGreenDayBear.At(0);
   ArrayResize(_greenDays,ArraySize(_greenDays) + 1);
   _greenDays[ArraySize(_greenDays) -1] = lastGreenDayBearAdvanced;
}

void CRedBear::Calculation(int shift = 0)
{
   if(_isFinish) return;

   CAreaWave::Calculation(shift);

   if(!_isStart)return;
   if(m_BB.IsTouchUpperBottom(shift))
   {
      _isTouchUpperBottom = true;
   }

   CalculationGreenDays(shift);

   _arraySubWaveBB.Calculation(shift);
   _arraySubWaveMA.Calculation(shift);
   _arraySubWaveAqua.Calculation(shift);
   _arraySubWaveMagenta.Calculation(shift);

   Draw(shift);
}


void CRedBear::CalculationGreenDays(int shift = 0)
{
   int countGreensDays = _arrayGreenDayBear.Total();
   CGreenDayBearAdvanced lastGreenDayBearAdvanced = (CGreenDayBear*)_arrayGreenDayBear.At(countGreensDays - 1);

   int indexStop = Bars(Symbol(),_timeFrame,lastGreenDayBearAdvanced.dtStopGreenDay,iTime(Symbol(),_timeFrame,1 + shift));
   int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBearAdvanced.dtStartGreenDay,iTime(Symbol(),_timeFrame,1 + shift));

   if(ArraySize(_greenDays) > 0 ? (lastGreenDayBearAdvanced.dtPenetraition != _greenDays[ArraySize(_greenDays) -1].dtPenetraition) : (!lastGreenDayBearAdvanced.isFinish))
   {
      if(ArraySize(_greenDays) > 0)
         _greenDays[ArraySize(_greenDays) -1].Calculation(shift);

      ArrayResize(_greenDays,ArraySize(_greenDays) + 1);
      _greenDays[ArraySize(_greenDays) -1] = lastGreenDayBearAdvanced;
   }

   if(ArraySize(_greenDays) > 0)
      _greenDays[ArraySize(_greenDays) -1].Calculation(shift);
}


void CRedBear::Draw(int shift = 0)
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


int CRedBear::CountStopedGreenDay(int index)
{
   int result = 0;

   for(int i = ArraySize(_greenDays) - 1; i >= 0; i--)
   {
      if(_greenDays[i].GetDtFinish() > iTime(Symbol(),_timeFrame,index))
         result++;
   }
   return result;
}


int CRedBear::TotalStopedGreenDays()
{
   if(ArraySize(_greenDays) == 0)
      return 0;

   if(_greenDays[ArraySize(_greenDays) - 1].isFinish)
      return ArraySize(_greenDays);

   if(!_greenDays[ArraySize(_greenDays) - 1].isFinish)
      return ArraySize(_greenDays) - 1;

   return 0;
}

int CRedBear::NumbersBeginningGreenDayInMagenta(int indexMagenta)
{
   int result = 0;

   if((indexMagenta >= 0) && (indexMagenta < _arraySubWaveMagenta.Total()))
   {
      CMagentaBear *magentaWave = _arraySubWaveMagenta.At(indexMagenta);
      result = magentaWave.GetNumbersBeginningGreenDay();
   }
   return result;
}

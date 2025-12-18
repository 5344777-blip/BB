#include "..\Area.mqh"
#include "ArraySubWave.mqh"

class CArraySubWave;
class CAreaWave: public CArea
{
   public: CAreaWave();
   public: CAreaWave(const CAreaWave &areaWave);
   public: CAreaWave(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);

   public: CArraySubWave* _headArray;

   public: virtual void Calculation(int shift = 0);
   protected: virtual bool IsConditionStart(int shift = 0){return false;};
   protected: virtual bool IsConditionFinish(int shift = 0){return false;};
   protected: virtual bool IsConditionSpecial(int shift = 0){return false;};

   protected: datetime _timeLastCalcConditionStart;
   protected: bool _isCalcStart;
   protected: datetime _timeLastCalcConditionFinish;
   protected: bool _isCalcFinish;
   protected: datetime _timeLastCalcConditionSpecial;
   protected: bool _isCalcSpcial;
   protected: datetime _dtLastRefresh;
};


CAreaWave::CAreaWave(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray)
{
   _graphicsSettingsStruct = graphicsSettingsStruct;
   _colorDraw = _graphicsSettingsStruct._colorDraw;
   _widthDraw = _graphicsSettingsStruct._widthDraw;
   _objname = _graphicsSettingsStruct._objname;
   _isDraw = _graphicsSettingsStruct._isDraw;
   _headArray = headArray;
   _timeFrame = _headArray._timeFrame;


   _headArray = headArray;
   _graphicsSettingsStruct = graphicsSettingsStruct;
}


CAreaWave::CAreaWave():CArea()
{
}


void CAreaWave::Calculation(int shift=0)
{
   if(IsConditionStart(shift) && !IsStart())
   {
      if(_headArray != NULL)
         if(_headArray._headRedWave != NULL)
            if(_headArray._headRedWave.IsFinish())
               return;

      SetStart(shift);
      Draw(shift);
      return;
   }

   if(!IsFinish() && IsStart())
      if(IsConditionFinish(shift))
         SetFinish(shift);

   if(IsStart() && !IsSpecial())
      if(IsConditionSpecial(shift))
         SetSpecial(shift);

   if(_headArray != NULL)
      if(_headArray._headRedWave != NULL)
         if(_headArray._headRedWave.Finish() == iTime(_Symbol,_timeFrame,shift + 1))
            SetFinish(shift);

   Draw(shift);
}

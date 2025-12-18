#include <Expert\Expert.mqh>
//#include "../Area.mqh"
#include "../AreaWave.mqh"
#include "../../../Wraps/CustomBB.mqh"
#include "../../GreenDay/GreenDay.mqh"
#include "../../GreenDay/ArrayGreenDayBull.mqh"
#include "../../GreenDay/ArrayGreenDayBear.mqh"

class CRed: public CAreaWave
{
   public: virtual void Calculation();

   protected: int _zIndex;
   public: void SetZIndex(int zIndex){_zIndex = zIndex;};
   public: int ZIndex(){return _zIndex;};

   protected: int _newZIndex;
   public: void SetNewZIndex(int newZIndex){_newZIndex = newZIndex;};
   public: int NewZIndex(){return _newZIndex;};

   public: CCustomBB *m_BB;

   protected: CArrayGreenDayBear *_arrayGreenDayBear;
   protected: CArrayGreenDayBull *_arrayGreenDayBull;

   public: virtual int TotalGreenDays() = 0;
   public: virtual CGreenDay *GetGreenDay(int i) = 0;

   public: CCustomMA* _MA;
   public: bool IsConditionStartForLastCalc(int shift);
};


bool CRed::IsConditionStartForLastCalc(int shift)
{
   CArrayRed* arrayWaveBack = ((CArrayRed*)_headArray).GetArrayWaveBack();
   CRed *lastWaveBack = arrayWaveBack.At(arrayWaveBack.Total() - 1);

   _isCalcStart = IsConditionStart(shift) || (lastWaveBack.Start() < Start() && !IsFinish());

   return _isCalcStart;
}

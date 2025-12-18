#include <Arrays\ArrayObj.mqh>

#include "Red.mqh"
#include "..\ArraySubWave.mqh"

class CArrayRed : public CArraySubWave
{
   public: CRed *At(const int index) const;
   public: CArrayRed();
   public: ~CArrayRed();

   protected: bool _isInit;

   protected: CCustomBB *m_BB;

   protected: int _zIndex;
   public: void ResetZIndex(){_zIndex = 0;};
   protected: void IncZIndex(){_zIndex++;};

   protected: int _newZIndex;
   protected: bool _newZIndexBeInc;
   public: void ResetNewZIndex(){_newZIndex = 0;};
   protected: void IncNewZIndex(){if(!_newZIndexBeInc)_newZIndex++; _newZIndexBeInc = true;};

   protected: int _widthDraw;
   protected: bool _isDraw;
   public: double _distanse;

   protected: CArrayGreenDayBear *_arrayGreenDayBear;
   protected: CArrayGreenDayBull *_arrayGreenDayBull;

   protected: CArrayRed *_arrayWave;
   public: void SetArrayWaveBack(CArrayRed *arrayWave){_arrayWave = arrayWave;};
   public: CArrayRed* GetArrayWaveBack(){return _arrayWave;};

   protected: ENUM_TIMEFRAMES _timeframe;

   public: CCustomMA* _MA;
};

CArrayRed::CArrayRed()
{
   _zIndex = 0;
   _isInit = false;
   _newZIndexBeInc = false;
   _newZIndex = 0;
   _dtLastRefresh = 0;
}

CArrayRed::~CArrayRed()
{
}

CRed *CArrayRed::At(const int index) const
{
   return CArrayObj::At(index);
}

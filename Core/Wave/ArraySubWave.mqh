#include <Arrays\ArrayObj.mqh>
#include "AreaWave.mqh"

class CAreaWave;
class CArraySubWave : public CArrayObj
{
   public: CAreaWave *At(const int index) const;
   public: CArraySubWave(const GraphicsSettingsStruct &graphicsSettingsStruct,CAreaWave* headRedWave = NULL);
   public: CArraySubWave(){};
   public: ~CArraySubWave();

   public: virtual void Calculation(int shift = 0);

   public: ENUM_TIMEFRAMES _timeFrame;
   protected: datetime _dtLastRefresh;

   public: CAreaWave* _headRedWave;

   protected: CAreaWave* _tempSubWave;

   protected: GraphicsSettingsStruct _graphicsSettingsStruct;
   public: GraphicsSettingsStruct GetGraphicsSettingsStruct(){return _graphicsSettingsStruct;};

   public: virtual bool Add(CAreaWave *element){return CArrayObj::Add(element);};

   public: int CountStoped(int index);
   public: int NumberWave (int index = 1);
   protected: virtual CAreaWave* NewWave() = 0;
};


CArraySubWave::CArraySubWave(const GraphicsSettingsStruct &graphicsSettingsStruct,CAreaWave* headRedWave = NULL)
{
   _dtLastRefresh = 0;
   _graphicsSettingsStruct = graphicsSettingsStruct;
   _headRedWave = headRedWave;

   if(_headRedWave != NULL)
      _timeFrame = _headRedWave._timeFrame;
}


CArraySubWave::~CArraySubWave()
{
   if(_tempSubWave != NULL)
      delete _tempSubWave;
}


CAreaWave* CArraySubWave::At(const int index) const
{
   return CArrayObj::At(index);
}


void CArraySubWave::Calculation(int shift = 0)
{
   if(_tempSubWave == NULL)
   {
      _tempSubWave = NewWave();
      _tempSubWave._headArray = GetPointer(this);
      _tempSubWave._timeFrame = _timeFrame;
   }

   if(Total() > 0)
      At(Total() - 1).Calculation(shift);

   if(Total() == 0 || (Total() > 0 ? At(Total() - 1).IsFinish() : false))
      _tempSubWave.Calculation(shift);

   if(_tempSubWave.IsStart())
   {
      Add(_tempSubWave);

      _tempSubWave = NewWave();
      _tempSubWave._headArray = GetPointer(this);
      _tempSubWave._timeFrame = _timeFrame;
   }
}


int CArraySubWave::CountStoped(int index)
{
   int result = 0;

   for(int i = Total() - 1; i >= 0; i--)
   {
      if(At(i).Finish() > iTime(Symbol(),_timeFrame,index))
         result++;
   }
   return result;
}


int CArraySubWave::NumberWave(int index = 1)
{
   for(int i = Total() - 1; i >= 0; i--)
   {
      if(At(i).Into(index))
         return i + 1;
   }
   return -1;
}

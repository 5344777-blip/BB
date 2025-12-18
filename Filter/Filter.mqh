#include "Test.mqh"

//распологать в том порядке в каком выполняются шаги
//или хотя бы пытатся делать так если есть возможность
enum ENUM_MODE_PRINT_OR_MODEL
{
   _PRICE,
   _FILTERS_ALL,
   _FILTERS_ML,
   _MODEL_FIL,
};


enum ENUM_MODE_FILTER
{
   _PRINT,
   _WORK,
   _MODEL,
   _SP,
   _OFF
};


enum ENUM_FILTER_TYPE
{
   FILTERS_ALL,
   FILTERS_SUPER,
   FILTERS_ML,
   TP1
};


class CFilter:public CObject
{
   public: CFilter();
   public: CFilter(const CFilter &filter);
   public: ~CFilter(){};

   private: bool _value;

   private: double _weight;
   private: bool _existSubTestForBar;
   public: bool GetExistSubTestForBar(){return _existSubTestForBar;};

   public: void SetTurnOn(bool param){_turnOn = param;};
   private: bool _turnOn;

   private: CArrayObj subTest;
   private: CArrayObj arrSubTestNumberBar;
   public: void AddSubTest(double weight,double valueIndicatorForArtem,ENUM_SIGN sign, int numberBar);
   public: void AddSubTestTP_SAGON(double treshold,int levelNumber,ENUM_SIGN sign);
   public: CTest test1;
   public: CTest test2;

   public: bool Check();
   public: bool CheckForTesting();
   public: bool CheckForTestingSAGON(double &treshold, int &levelNumber,ENUM_SIGN &sign);//смотреть коментрарии в Test.mqh(про наследование)

   public:double GetWeightMultValueAbs();

   public:double GetWeightMultValue();
   public:double GetWeightMultValue(int numberBar);
   public: int GetLevelNumberForSAGON();//смотреть коментрарии в Test.mqh(про наследование)

   public: bool  _resultLogicCond;
   public: bool  _resultLogicCondLong;
   public: bool  _resultLogicCondShort;
   public: void AddLogicCondLong(bool value);
   public: void AddLogicCondShort(bool value);

   public: void SetForShort();
   public: void SetForLong();
   public: void SetForShort(int numberBar);
   public: void SetForLong(int numberBar);

   public: bool _boolMarker;
};


CFilter::CFilter()
{
   _turnOn = true;
   _resultLogicCond = true;
   _resultLogicCondLong = true;
   _resultLogicCondShort = true;
   _boolMarker = false;
   test1._sign = SIGN_MORE;
   test1._right = FUN_VARIABLE;
}


CFilter::CFilter(const CFilter &filter)
{
   test1 = filter.test1;
   test2 = filter.test2;
   _resultLogicCondLong = filter._resultLogicCondLong;
   _resultLogicCondShort = filter._resultLogicCondShort;
   _turnOn = filter._turnOn;
   _boolMarker = filter._boolMarker;

   switch(test1._sign)
   {
      case SIGN_MORE : test1._sign = SIGN_LESS; break;
      case SIGN_LESS : test1._sign = SIGN_MORE; break;
   }
}


double CFilter::GetWeightMultValueAbs()
{
   _weight = 0;
   _value = 0;
   for(int i = 0; i < subTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)subTest.At(i);
      if(currentFilter.Check() && MathAbs(currentFilter._weight) > MathAbs(_weight))
      {
         _value = 1;
         _weight = currentFilter._weight;
      }
   }

   return _value * _weight;
}


double CFilter::GetWeightMultValue(int numberBar)
{
   _weight = INT_MIN;
   _value = 0;
   _existSubTestForBar = true;

   CArrayObj* currentSubTest = arrSubTestNumberBar.At(numberBar - 1);
   if(currentSubTest == NULL)
   {
      _existSubTestForBar = false;
      return 0;
   }

   for(int i = 0; i < currentSubTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)currentSubTest.At(i);
      if(currentFilter.CheckForTesting() && currentFilter._weight > _weight)
      {
         _value = 1;
         _weight = currentFilter._weight;
      }
   }

   return _value * _weight;
}


double CFilter::GetWeightMultValue()
{
   _weight = INT_MIN;
   _value = 0;
   for(int i = 0; i < subTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)subTest.At(i);
      if(currentFilter.CheckForTesting() && currentFilter._weight > _weight)
      {
         _value = 1;
         _weight = currentFilter._weight;
      }
   }

   return _value * _weight;
}


int CFilter::GetLevelNumberForSAGON()
{
   double treshold;
   int levelNumber;
   ENUM_SIGN sign;

   int maxLevelNumber = -1;

   for(int i = 0; i < subTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)subTest.At(i);
      if(currentFilter.CheckForTestingSAGON(treshold, levelNumber,sign))
      {
         //если зашли сюда значит какой-то саьтест сработал,
         //и в treshold,levelNumber,sign записались порог,номер уровня и знак
         //treshold sign дальше не используються, нужны для отладки

         //левел берем максимальный на котором сработал сабТест(вообще нужно убедиться, что зависимость уровня от порога монотонная)
         if(levelNumber > maxLevelNumber) maxLevelNumber = levelNumber;
      }
   }

   return maxLevelNumber;
}


void CFilter::AddSubTestTP_SAGON(double treshold,int levelNumber,ENUM_SIGN sign)
{
   subTest.Add(new CFilter());

   ((CFilter*)subTest.At(subTest.Total() - 1)).test1 = test1;
   ((CFilter*)subTest.At(subTest.Total() - 1)).test1._valueIndicatorForSAGON = treshold;
   ((CFilter*)subTest.At(subTest.Total() - 1)).test1._sign = sign;
   ((CFilter*)subTest.At(subTest.Total() - 1)).test1._levelNumber = levelNumber;
}

void CFilter::AddSubTest(double weight,double valueIndicator,ENUM_SIGN sign, int numberBar)
{
   while(arrSubTestNumberBar.Total() < numberBar)
   {
      arrSubTestNumberBar.Add(new CArrayObj);
   }
   CArrayObj* currentSubTest = arrSubTestNumberBar.At(numberBar - 1);

   currentSubTest.Add(new CFilter());

   ((CFilter*)currentSubTest.At(currentSubTest.Total() - 1)).test1 = test1;
   ((CFilter*)currentSubTest.At(currentSubTest.Total() - 1)).test1._valueIndicator = valueIndicator;
   ((CFilter*)currentSubTest.At(currentSubTest.Total() - 1)).test1._sign = sign;
   ((CFilter*)currentSubTest.At(currentSubTest.Total() - 1))._weight = weight;

   ((CFilter*)currentSubTest.At(currentSubTest.Total() - 1))._resultLogicCondLong = _resultLogicCondLong;
   ((CFilter*)currentSubTest.At(currentSubTest.Total() - 1))._resultLogicCondShort = _resultLogicCondShort;
}


bool CFilter::Check()
{
   if(!_turnOn) return false;

   return test1.Check() && test2.Check() && _resultLogicCond;
}


bool CFilter::CheckForTesting()
{
   if(!_turnOn) return false;

   return test1.CheckForTesting() && _resultLogicCond;
}


bool CFilter::CheckForTestingSAGON(double &treshold, int &levelNumber,ENUM_SIGN &sign)
{
   return test1.CheckForTestingSAGON(treshold, levelNumber, sign);
}


void CFilter::AddLogicCondLong(bool value)
{
   _resultLogicCondLong = _resultLogicCondLong && value;
}


void CFilter::AddLogicCondShort(bool value)
{
   _resultLogicCondShort = _resultLogicCondShort && value;
}


void CFilter::SetForLong()
{
   for(int i = 0; i < subTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)subTest.At(i);
      currentFilter.test1._left = currentFilter.test1._leftLong;
      currentFilter.test2._left = currentFilter.test2._leftLong;
      currentFilter._resultLogicCond = currentFilter._resultLogicCondLong;
   }

   test1._left = test1._leftLong;
   test2._left = test2._leftLong;
   _resultLogicCond = _resultLogicCondLong;
}


void CFilter::SetForShort()
{
   for(int i = 0; i < subTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)subTest.At(i);
      currentFilter.test1._left = currentFilter.test1._leftShort;
      currentFilter.test2._left = currentFilter.test2._leftShort;
      currentFilter._resultLogicCond = currentFilter._resultLogicCondShort;
   }

   test1._left = test1._leftShort;
   test2._left = test2._leftShort;
   _resultLogicCond = _resultLogicCondShort;
}


void CFilter::SetForLong(int numberBar)
{
   CArrayObj* currentSubTest = arrSubTestNumberBar.At(numberBar - 1);
   if(currentSubTest == NULL)
      return;
   for(int i = 0; i < currentSubTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)currentSubTest.At(i);
      currentFilter.test1._left = currentFilter.test1._leftLong;
      currentFilter.test2._left = currentFilter.test2._leftLong;
      currentFilter._resultLogicCond = currentFilter._resultLogicCondLong;
   }

   test1._left = test1._leftLong;
   test2._left = test2._leftLong;
   _resultLogicCond = _resultLogicCondLong;
}


void CFilter::SetForShort(int numberBar)
{
   CArrayObj* currentSubTest = arrSubTestNumberBar.At(numberBar - 1);
   if(currentSubTest == NULL)
      return;
   for(int i = 0; i < currentSubTest.Total(); i++)
   {
      CFilter *currentFilter = (CFilter*)currentSubTest.At(i);
      currentFilter.test1._left = currentFilter.test1._leftShort;
      currentFilter.test2._left = currentFilter.test2._leftShort;
      currentFilter._resultLogicCond = currentFilter._resultLogicCondShort;
   }

   test1._left = test1._leftShort;
   test2._left = test2._leftShort;
   _resultLogicCond = _resultLogicCondShort;
}

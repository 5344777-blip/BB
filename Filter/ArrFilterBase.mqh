#include "Filter.mqh"
#include "OptObj.mqh"
#include <Arrays\ArrayObj.mqh>

class CArrFilterBase : public COptObj
{
   public:  ~CArrFilterBase(){};

   protected: CArrayObj _arrayFilter;
   public: CFilter *At(const int index) const{return _arrayFilter.At(index);};
   public: int TotalFilter() {return _arrayFilter.Total();};
   protected: bool Add(CObject *elem){return _arrayFilter.Add(elem);};

   protected: virtual bool Off() = 0;
   protected: virtual void AddSubTest() = 0;

   protected: CTest* GetLastTest1(){return GetPointer(At(TotalFilter() - 1).test1);};
   protected: CTest* GetLastTest2(){return GetPointer(At(TotalFilter() - 1).test2);};
   protected: CFilter* GetLastFilter(){return At(TotalFilter() - 1);};
   protected: void Create(int numberGroup = -1,bool boolMarker = false);

   protected: void RevertSign();

   public: void WriteValueFilter(datetime waveStart = 0,datetime positionTime = 0);
   public: void GetInd(double &arrNumberVar[],double &arrValueVar[]);
   public: string GetStringValueFilters();
};


void CArrFilterBase::Create(int numberGroup = -1,bool boolMarker = false)
{
   Add(new CFilter());

   GetLastTest2()._leftLong = 1;
   GetLastTest2()._leftShort = 1;
   GetLastTest2()._sign = SIGN_MORE;
   GetLastTest2()._right = FUN_VARIABLE;
   GetLastTest2()._start = 0;
   GetLastTest2()._finish = 0;
   GetLastFilter()._boolMarker = boolMarker;
}


void CArrFilterBase::RevertSign()
{
   Add(new CFilter(GetLastFilter()));
}


void CArrFilterBase::WriteValueFilter(datetime waveStart,datetime positionTime)
{
   int file_handle = FileOpen("Data" + "//" + "IndVal.csv",FILE_WRITE|FILE_READ|FILE_CSV);

   string str = TimeToString(iTime(_Symbol,PERIOD_CURRENT,0)) + " " + TimeToString(waveStart) + " " + TimeToString(positionTime);
   FileSeek(file_handle, 0, SEEK_END);

   for(int i = 0; i < TotalFilter(); i++)
   {
      if(At(i).test1._right == FUN_POINT_ATR)
         str = str  + " " + DoubleToString(At(i).test1._left * 1000 / ATR(1),8);
      else
         str = str  + " " + DoubleToString(At(i).test1._left,8);
   }

   FileWrite(file_handle,str);
   FileClose(file_handle);
}


void CArrFilterBase::GetInd(double &arrNumberVar[],double &arrValueVar[])
{
   for(int i = 0; i < ArraySize(arrNumberVar); i++)
   {
      double value = 0;

      if(At(int(arrNumberVar[i])).test1._right == FUN_POINT_ATR)
         value = At(int(arrNumberVar[i])).test1._left * 1000 / ATR(1);
      else
         value = At(int(arrNumberVar[i])).test1._left;

      arrValueVar[i] = value;
   }
}


string CArrFilterBase::GetStringValueFilters()
{
   string str = "";

   for(int i = 0; i < TotalFilter(); i++)
   {
      if(At(i).test1._right == FUN_POINT_ATR)
         str = str  + " " + DoubleToString(At(i).test1._left * 1000 / ATR(1),8);
      else
         str = str  + " " + DoubleToString(At(i).test1._left,8);
   }

   return str;
}

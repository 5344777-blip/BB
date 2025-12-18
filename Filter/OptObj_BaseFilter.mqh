#include "ArrFilter.mqh"


class COptObj_BaseFilter:public CArrFilter
{
   public: COptObj_BaseFilter();
   public: bool Test();
   protected: virtual bool Trade(int numberBar);

   protected: virtual void SetThreshold() = 0;

   public: bool CheckThresholdFilters(double sumPlusFilter,double sumMinusFilter,int numberExistFiltersForBar,int numberExistFiltersForFirstBar);

   protected: double _stopMinus;
   protected: double _stopPlus;
   protected: double _stopMix;
   protected: double _tradePlus;
   protected: double _tradeMinus;
   protected: double _tradeMix;
   protected: double _maxMinus;
   protected: double _maxPLus;

   protected: double _maxWeightForGroup;
   protected: double _minWeightForGroup;
   protected: bool _isNORMAL;
   protected: bool _isHIGH;
   protected: virtual void CreateAndAdd(CPositionInfo* position);
   protected: void virtual CreateAndAdd_P1(CPositionInfo* position) = 0;
   protected: void CreateAndAdd_P2(CPositionInfo* position){};
   public: virtual bool CheckLong(CPositionInfo* position,double optTP);
   public: virtual bool CheckShort(CPositionInfo* position,double optTP);
   //public : virtual double GetTPForLongForSagon(CPositionInfo* position,double optTP);
   //public : virtual double GetTPForShortForSagon(CPositionInfo* position,double optTP);

   protected: CArrayDouble _levelLong;
   protected: CArrayDouble _levelShort;
   public: int TotalLevelLong() {return _levelLong.Total();};
   public: int TotalLevelShort() {return _levelShort.Total();};
   public: void WriteValueFilterTP(CPositionInfo* position,int length);
   //protected: virtual void SetLevelLong() = 0;
   //protected: virtual void SetLevelShort() = 0;
   //protected: void SetLevel();

   protected: double _optTP;
   protected: int _optSL;
   protected: int _optBorder;
};


//double COptObj_BaseFilter::GetTPForLongForSagon(CPositionInfo* position,double optTP)
//{
//   //_optTP = optTP;
//   CreateAndAdd(position);
//
//   for(int i = 0; i < TotalFilter(); i++)
//      At(i).SetForLong();
//
//   int maxLevelNumber = -1;
//   //тут тоже берем максимум, наверное нужна более хитрая формула, среднее или что-то подобное
//   for(int i = 0; i < TotalFilter(); i++)
//   {
//      if(At(i).GetLevelNumberForSAGON() > maxLevelNumber) maxLevelNumber = At(i).GetLevelNumberForSAGON();
//   }
//
//   return maxLevelNumber;
//}
//
//
//double COptObj_BaseFilter::GetTPForShortForSagon(CPositionInfo* position,double optTP)
//{
//   //_optTP = optTP;
//   CreateAndAdd(position);
//
//   for(int i = 0; i < TotalFilter(); i++)
//      At(i).SetForShort();
//
//   int maxLevelNumber = -1;
//   for(int i = 0; i < TotalFilter(); i++)
//   {
//      if(At(i).GetLevelNumberForSAGON() > maxLevelNumber) maxLevelNumber = At(i).GetLevelNumberForSAGON();
//   }
//
//   return maxLevelNumber;
//}


void COptObj_BaseFilter::CreateAndAdd(CPositionInfo* position)
{
   CreateAndAdd_P1(position);
   CreateAndAdd_P2(position);

   if(_mode == _OFF)
   {
      AddSubTest();
   }
}


COptObj_BaseFilter::COptObj_BaseFilter()
{
   _isNORMAL = false;
   _isHIGH = false;

   SetMode();
}


bool COptObj_BaseFilter::Test()
{
   for(int i = 0; i < TotalFilter(); i++)
      if(At(i).Check())
         return false;

   return true;
}


bool COptObj_BaseFilter::Trade(int numberBar)
{
   double sumMinusFilter = 0;
   double sumPlusFilter = 0;
   int numberExistFiltersForBar = 0;
   int numberExistFiltersForFirstBar = 0;

   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter = At(i).GetWeightMultValue(numberBar);
      if(At(i).GetExistSubTestForBar())
      {
         numberExistFiltersForBar++;
      }
      if(weightFilter > 0)
      {
         sumPlusFilter += weightFilter;
      }
      else
      {
         sumMinusFilter += weightFilter;
      }

      At(i).GetWeightMultValue(1);
      if(At(i).GetExistSubTestForBar())
      {
         numberExistFiltersForFirstBar++;
      }
   }

   SetThreshold();


   return CheckThresholdFilters(sumPlusFilter,sumMinusFilter,numberExistFiltersForBar,numberExistFiltersForFirstBar);
}


void COptObj_BaseFilter::WriteValueFilterTP(CPositionInfo* position,int length)
{
   string str = EnumToString(position.PositionType()) + " " + IntegerToString(length) + " " + IntegerToString(position.Identifier()) + " " + DoubleToString(position.PriceOpen());

   for(int i = 0; i < TotalFilter(); i++)
   {
      if(At(i).test1._right == FUN_POINT_ATR)
         str = str  + " " + DoubleToString(At(i).test1._left * 1000 / ATR(1),8);
      else
         str = str  + " " + DoubleToString(At(i).test1._left,8);
   }

   char stat_fil[];
   StringToCharArray(str,stat_fil);

   if(!FrameAdd("Statistics",1,0,stat_fil))
      Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));
};


bool COptObj_BaseFilter::CheckThresholdFilters(double sumPlusFilter,double sumMinusFilter,int numberExistFiltersForBar,int numberExistFiltersForFirstBar)
{
   if(numberExistFiltersForFirstBar == 0)
   {
      return true;
   }

   double stopPlusNorm = (_stopPlus * numberExistFiltersForBar) / numberExistFiltersForFirstBar;
   double stopMinusNorm = (_stopMinus * numberExistFiltersForBar) / numberExistFiltersForFirstBar;

   if(sumPlusFilter <= stopPlusNorm)
      return false;

   if(sumMinusFilter <= stopMinusNorm)
      return false;

   return true;
}

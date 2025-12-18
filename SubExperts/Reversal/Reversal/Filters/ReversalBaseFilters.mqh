#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CReversalBaseFilters:public COptObj_BaseFilter
{
   public: CReversalBaseFilters();

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2();
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CReversalBaseFilters::CReversalBaseFilters()
{
   _minWeightForGroup = -6;
   _maxWeightForGroup = 6;
}


void CReversalBaseFilters::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayOrangeBull *arrayOrangeBull = ExtExpert.arrayOrangeBull;
   CAreaWave *lastOrangeBull = arrayOrangeBull.At(arrayOrangeBull.Total() - 1);
   CArrayOrangeBear *arrayOrangeBear = ExtExpert.arrayOrangeBear;
   CAreaWave *lastOrangeBear = arrayOrangeBear.At(arrayOrangeBear.Total() - 1);

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABear *arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CMABear*blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);
   CArrayMABull *arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CMABull *blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   CArrayAquaBull *arrayAquaBullH1 = waveBullH1.GetArrayAqua();
   CAquaBull* aquaBullH1 = arrayAquaBullH1.At(arrayAquaBullH1.Total() - 1);
   CArrayAquaBear *arrayAquaBearH1 = waveBearH1.GetArrayAqua();
   CAquaBear* aquaBearH1 = arrayAquaBearH1.At(arrayAquaBearH1.Total() - 1);

   int lastOrangeBullLength = (lastOrangeBull != NULL) ? lastOrangeBull.Length() : 0;
   int lastOrangeBearLength = (lastOrangeBear != NULL) ? lastOrangeBear.Length() : 0;
   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1= (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;

   double rsiA5gLong = RSIAverageLowM5(5,lastOrangeBullLength);
   double rsiA10gLong = RSIAverageLowM5(10,lastOrangeBullLength);
   double rsiA5gShort = RSIAverageHighM5(5,lastOrangeBearLength);
   double rsiA10gShort = RSIAverageHighM5(10,lastOrangeBearLength);
   double rsiA20gLong = RSIAverageLowM5(20,lastOrangeBullLength);
   double rsiA20gShort = RSIAverageHighM5(20,lastOrangeBearLength);

   double lowMA1000 = INT_MAX;
   double highMA1000 = INT_MIN;
   double lowMA500 = INT_MAX;
   double highMA500 = INT_MIN;
   for(int i = 1; i < 100; i++)
   {
      lowMA1000 = MathMin(bb_120.Middle(i * 10),lowMA1000);
      highMA1000 = MathMax(bb_120.Middle(i * 10),highMA1000);
      highMA500 = MathMax(bb_120.Middle(i * 10),highMA500);
      if(i < 50)
         lowMA500 = MathMin(bb_120.Middle(i * 10),lowMA500);
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   //0-1
   Create(0);
   GetLastTest1()._leftLong = waveBullLengthH1;
   GetLastTest1()._leftShort = waveBearLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBullIntoH1);
   GetLastFilter().AddLogicCondShort(waveBearIntoH1);

   //0-1
   Create(0);
   GetLastTest1()._leftLong = waveBearLengthH1;
   GetLastTest1()._leftShort = waveBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1);

   //2
   Create(0);
   GetLastTest1()._leftLong = blueBearLengthH1;
   GetLastTest1()._leftShort = blueBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && arrayBlueBearH1.Total() <= 4 && blueBearIntoH1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && arrayBlueBullH1.Total() <= 4 && blueBullIntoH1);

   //2
   Create(0);
   GetLastTest1()._leftLong = aquaBullLengthH1;
   GetLastTest1()._leftShort = aquaBearLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;
   GetLastFilter().AddLogicCondLong(waveBullIntoH1 && arrayWaveBullH1.Total() <= 3 && aquaBullIntoH1);
   GetLastFilter().AddLogicCondShort(waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1);

   //2
   Create(0);
   GetLastTest1()._leftLong = aquaBearLengthH1;
   GetLastTest1()._leftShort = aquaBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && arrayAquaBullH1.Total() <= 3 && aquaBullIntoH1);

   //0
   Create();
   GetLastTest1()._leftLong = BB_120H1.Delta(1);
   GetLastTest1()._leftShort = BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 700;
   GetLastTest1()._finish = 4000;
   RevertSign();

   //18
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(lastOrangeBullLength + 10) - BB_120H1.Middle(lastOrangeBullLength);
   GetLastTest1()._leftShort = BB_120H1.Middle(lastOrangeBearLength) - BB_120H1.Middle(lastOrangeBearLength + 10);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;

   //2
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();

   //20
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;
   RevertSign();

   //9
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(lastOrangeBullLength) - bb_120.Middle(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Middle(lastOrangeBearLength) - BB_120H1.Lower(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //9
   Create();
   GetLastTest1()._leftLong = BB_120H1.Middle(lastOrangeBullLength) - bb_120.Middle(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Middle(lastOrangeBearLength) - BB_120H1.Middle(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 2000;
   RevertSign();

   //26
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(1000,lastOrangeBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(1000,lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //3
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(1000,1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(1000,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //5
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(300,1);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(300,1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 300;
   RevertSign();

   //5
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(100);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 80;

   //5
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(200);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //5
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //18
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //62
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(100) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;
   RevertSign();

   //53
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(100) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -600;
   GetLastTest1()._finish = 600;
   RevertSign();

   //113
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(500) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(500);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //112
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(300) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(300);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -2000;
   GetLastTest1()._finish = 2000;
   RevertSign();

////// BB H4 D1

   //5
   Create(2);
   GetLastTest1()._leftLong = bb_120.Middle(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - bb_120.Middle(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;
   RevertSign();

   //55
   Create(2);
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1500;
   GetLastTest1()._finish = 1500;
   RevertSign();

   //5
   Create(2);
   GetLastTest1()._leftLong = bb_120.Middle(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - bb_120.Middle(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;
   RevertSign();

   //54
   Create(2);
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;
   RevertSign();

////// bb_120 + 240

   //2
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 600;

   //3
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 1500;

   //4
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Delta(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 600;

   //5
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Delta(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 1500;

   //8
   Create(4);
   GetLastTest1()._leftLong = bb_120.Upper(lastOrangeBullLength) - MA_240.MA(lastOrangeBullLength);
   GetLastTest1()._leftShort = MA_240.MA(lastOrangeBearLength) - bb_120.Lower(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -300;
   GetLastTest1()._finish = 300;

   //9
   Create(4);
   GetLastTest1()._leftLong = bb_120.Upper(1) - MA_240.MA(1);
   GetLastTest1()._leftShort = MA_240.MA(1) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -300;
   GetLastTest1()._finish = 300;

   //12
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(100, lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(100, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //13
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(200, lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(200, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //13
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(200, lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(200, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //13
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(400, lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(400, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;

   //13
   Create(5);
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(600, lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(600, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 300;

   //14
   Create(5);
   GetLastTest1()._leftLong = bb_120.Upper(lastOrangeBullLength + 50) - bb_120.Upper(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(lastOrangeBearLength) - bb_120.Lower(lastOrangeBearLength + 50);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;
   RevertSign();

   //15
   Create(5);
   GetLastTest1()._leftLong = bb_120.Upper(lastOrangeBullLength + 100) - bb_120.Upper(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(lastOrangeBearLength) - bb_120.Lower(lastOrangeBearLength + 100);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;
   RevertSign();

   //15
   Create(5);
   GetLastTest1()._leftLong = bb_120.Upper(lastOrangeBullLength + 200) - bb_120.Upper(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(lastOrangeBearLength) - bb_120.Lower(lastOrangeBearLength + 200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1500;
   RevertSign();

   //33
   Create(5);
   GetLastTest1()._leftLong = bb_120.Upper(200) - bb_120.Upper(1);
   GetLastTest1()._leftShort = bb_120.Lower(1) - bb_120.Lower(200);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;
   RevertSign();

   //33
   Create(5);
   GetLastTest1()._leftLong = bb_120.Upper(400) - bb_120.Upper(1);
   GetLastTest1()._leftShort = bb_120.Lower(1) - bb_120.Lower(400);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1500;
   RevertSign();

   //33
   Create(5);
   GetLastTest1()._leftLong = bb_120.Upper(600) - bb_120.Upper(1);
   GetLastTest1()._leftShort = bb_120.Lower(1) - bb_120.Lower(600);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;
   RevertSign();

   //34
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(10) - bb_120.Middle(1);
   GetLastTest1()._leftShort = bb_120.Middle(1) - bb_120.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();

   //35
   Create(6);
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(50, lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(50, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 50;
   RevertSign();

   //35
   Create(6);
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(100, lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(100, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   RevertSign();

///// M5

   //27
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1200;
   RevertSign();

// M1

   //66-67
   Create(7);
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 300;

   //66-67
   Create(7);
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1500;

   //75
   Create(7);
   GetLastTest1()._leftLong = BB_120_M1.Lower(1) - Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - BB_120_M1.Upper(1); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 400;

   //75
   Create(7);
   GetLastTest1()._leftLong = Bar(1).Close() - BB_120_M1.Upper(1);
   GetLastTest1()._leftShort = BB_120_M1.Lower(1) - Bar(1).Close(); 
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 200;
 
////
//// Levels

   //38
   Create(8);
   GetLastTest1()._leftLong = MathAbs(bb_120.Middle(1) - NormalizeDouble(bb_120.Middle(1),2));
   GetLastTest1()._leftShort = MathAbs(bb_120.Middle(1) - NormalizeDouble(bb_120.Middle(1),2));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;

   //38
   Create(8);
   GetLastTest1()._leftLong = MathAbs(bb_120.Middle(1) - BB_120H1.Lower(1));
   GetLastTest1()._leftShort = MathAbs(bb_120.Middle(1) - BB_120H1.Upper(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 300;

   //38
   Create(8);
   GetLastTest1()._leftLong = MathAbs(bb_120.Middle(1) - BB_120H4.Lower(1));
   GetLastTest1()._leftShort = MathAbs(bb_120.Middle(1) - BB_120H4.Upper(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 400;

   //37
   Create(8);
   GetLastTest1()._leftLong = MathAbs(bb_120.Middle(1) - bb_120_M5.Lower(1));
   GetLastTest1()._leftShort = MathAbs(bb_120.Middle(1) - bb_120_M5.Upper(1));
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 40;
   GetLastTest1()._finish = 200;

///// ATR + SAW + MAXVOL

   //19
   Create(9);
   GetLastTest1()._leftLong = ATR(1) / _Point;
   GetLastTest1()._leftShort = ATR(1) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;
   RevertSign();

   //20
   Create(9);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;
   RevertSign();

   //43
   Create(10);
   GetLastTest1()._leftLong = Saw(100, lastOrangeBullLength);
   GetLastTest1()._leftShort = Saw(100, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;
   RevertSign();

   //45
   Create(10);
   GetLastTest1()._leftLong = Saw(300, lastOrangeBullLength);
   GetLastTest1()._leftShort = Saw(300, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;
   RevertSign();

   //46
   Create(11);
   GetLastTest1()._leftLong = Saw(500, lastOrangeBullLength);
   GetLastTest1()._leftShort = Saw(500, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 20;
   RevertSign();

   //47
   Create(11);
   GetLastTest1()._leftLong = Saw(1000, lastOrangeBullLength);
   GetLastTest1()._leftShort = Saw(1000, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 40;
   RevertSign();

   //53
   Create(12);
   GetLastTest1()._leftLong = KK(200, lastOrangeBullLength, PERIOD_M15);
   GetLastTest1()._leftShort = KK(200, lastOrangeBearLength, PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;
   RevertSign();

   //48
   Create(12);
   GetLastTest1()._leftLong = KK(100, lastOrangeBullLength, PERIOD_M15);
   GetLastTest1()._leftShort = KK(100, lastOrangeBearLength, PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;
   RevertSign();

   //49
   Create(12);
   GetLastTest1()._leftLong = KK(50, lastOrangeBullLength, PERIOD_M15);
   GetLastTest1()._leftShort = KK(50, lastOrangeBearLength, PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;
   RevertSign();

   //50
   Create(12);
   GetLastTest1()._leftLong = KK(20, lastOrangeBullLength, PERIOD_M15);
   GetLastTest1()._leftShort = KK(20, lastOrangeBearLength, PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;
   RevertSign();

   //57
   Create(13);
   GetLastTest1()._leftLong = maxVolM15(200, lastOrangeBullLength);
   GetLastTest1()._leftShort = maxVolM15(200, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //58
   Create(13);
   GetLastTest1()._leftLong = maxVolM15(100, lastOrangeBullLength);
   GetLastTest1()._leftShort = maxVolM15(100, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 2000;
   RevertSign();

   //59
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(40, lastOrangeBullLength);
   GetLastTest1()._leftShort = maxVolM15(40, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;
   RevertSign();

   //60
   Create(14);
   GetLastTest1()._leftLong = maxVolM15(20, lastOrangeBullLength);
   GetLastTest1()._leftShort = maxVolM15(20, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1500;
   RevertSign();

///// RSI
//// RSI LONG

   //10
   Create(15);
   GetLastTest1()._leftLong = RSITouchMA120Low(lastOrangeBullLength);
   GetLastTest1()._leftShort = RSITouchMA120High(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //10
   Create(15);
   GetLastTest1()._leftLong = RSITouchMA120Low(lastOrangeBullLength);
   GetLastTest1()._leftShort = RSITouchMA120High(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 100;

   //11
   Create(15);
   GetLastTest1()._leftLong = RSITouchBBLow(lastOrangeBullLength);
   GetLastTest1()._leftShort = RSITouchBBHigh(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 2;

   //11
   Create(15);
   GetLastTest1()._leftLong = RSITouchBBLow(lastOrangeBullLength);
   GetLastTest1()._leftShort = RSITouchBBHigh(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;

   //19
   Create(15);
   GetLastTest1()._leftLong = bb_120.IndexTouchLowerTop(lastOrangeBullLength, 1000, 20);
   GetLastTest1()._leftShort = bb_120.IndexTouchUpperBottom(lastOrangeBearLength, 1000, 20);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //65
   Create(15);
   GetLastTest1()._leftLong = RSIHigh(200,iLowest(_Symbol,PERIOD_M15,MODE_LOW,200 + lastOrangeBullLength));
   GetLastTest1()._leftShort = RSILow(200,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,200 + lastOrangeBearLength));
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;
   RevertSign();

   //65
   Create(15);
   GetLastTest1()._leftLong = RSIBull(iLowest(_Symbol,PERIOD_M15,MODE_LOW,200 + lastOrangeBullLength),lastOrangeBullLength);
   GetLastTest1()._leftShort = RSIBear(iHighest(_Symbol,PERIOD_M15,MODE_HIGH,200 + lastOrangeBearLength),lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;
   RevertSign();

   //76
   Create(16);
   GetLastTest1()._leftLong = HowManyBullCand(50, lastOrangeBullLength);
   GetLastTest1()._leftShort = HowManyBearCand(50, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 40;
   RevertSign();

   //76
   Create(16);
   GetLastTest1()._leftLong = HowManyBullCand(20, lastOrangeBullLength);
   GetLastTest1()._leftShort = HowManyBearCand(20, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 20;
   RevertSign();

////// RSI SMALL

   //72
   Create(17);
   GetLastTest1()._leftLong = HowManyCandNonStop(8, lastOrangeBullLength);
   GetLastTest1()._leftShort = HowManyCandNonStop(8, lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA5gLong;
   GetLastTest1()._leftShort = rsiA5gShort;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 10;
   RevertSign();

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA10gLong;
   GetLastTest1()._leftShort = rsiA10gShort;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;
   RevertSign();

   //77
   Create(17);
   GetLastTest1()._leftLong = rsiA20gLong;
   GetLastTest1()._leftShort = rsiA20gShort;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;
   RevertSign();

/////// Length

   //
   Create();
   GetLastTest1()._leftLong = lastOrangeBullLength;
   GetLastTest1()._leftShort = lastOrangeBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 100;
   RevertSign();

   //20
   Create();
   GetLastTest1()._leftLong = iHigh(_Symbol, PERIOD_M15, iHighest(_Symbol, PERIOD_M15, MODE_HIGH,100)) - bb_120.Upper(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(lastOrangeBearLength) - iLow(_Symbol, PERIOD_M15, iLowest(_Symbol, PERIOD_M15, MODE_LOW,100));
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 500;

   //24
   Create(19);
   GetLastTest1()._leftLong = highMA1000 - bb_120.Middle(lastOrangeBullLength);
   GetLastTest1()._leftShort = bb_120.Middle(lastOrangeBearLength) - lowMA1000;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 3000;
   RevertSign();

   //24
   Create(19);
   GetLastTest1()._leftLong = bb_120.Middle(lastOrangeBullLength) - lowMA500;
   GetLastTest1()._leftShort = highMA500 - bb_120.Middle(lastOrangeBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1400;
   RevertSign();

   //90
   Create();
   GetLastTest1()._leftLong = waveBear.ZIndex();
   GetLastTest1()._leftShort = waveBull.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //91
   Create();
   GetLastTest1()._leftLong = waveBearLength;
   GetLastTest1()._leftShort = waveBullLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;
   RevertSign();

   //138
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(1) - iLow(_Symbol,PERIOD_D1,0);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,0) - bb_120.Middle(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;

   //139
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;
   RevertSign();

// 0- 139

}


void CReversalBaseFilters::CreateAndAdd_P2()
{
   CArrayOrangeBull *arrayOrangeBull = ExtExpert.arrayOrangeBull;
   CAreaWave *lastOrangeBull = arrayOrangeBull.At(arrayOrangeBull.Total() - 1);

   CArrayOrangeBear *arrayOrangeBear = ExtExpert.arrayOrangeBear;
   CAreaWave *lastOrangeBear = arrayOrangeBear.At(arrayOrangeBear.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 19;

   GetLastTest2()._leftLong = datetimeNow.mon;
   GetLastTest2()._leftShort = datetimeNow.mon;
   GetLastTest2()._sign = SIGN_LESS;
   GetLastTest2()._right = FUN_VARIABLE;
   GetLastTest2()._start = 0;
   GetLastTest2()._finish = 19;
}

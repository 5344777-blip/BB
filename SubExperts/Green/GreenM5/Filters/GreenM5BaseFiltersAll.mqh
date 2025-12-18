#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"

class CGreenM5BaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CGreenM5BaseFiltersAll(){};

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};

   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CGreenM5BaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA* MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_360_M5 = ExtExpert.GetBB_360_M5();
   CCustomBB* BB_120_H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120_H1 = ExtExpert.GetBB_1440_M5();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM5;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();

   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);
   
   CArrayRed *arrayWaveBullM15 = ExtExpert.arrayWaveBull;
   CRedBull *waveBullM15 = arrayWaveBullM15.At(arrayWaveBullM15.Total() - 1);
   CArrayRed *arrayWaveBearM15 = ExtExpert.arrayWaveBear;
   CRedBear *waveBearM15 = arrayWaveBearM15.At(arrayWaveBearM15.Total() - 1);

   CArrayAquaBull *arrayAquaBullM15 = waveBullM15.GetArrayAqua();
   CAquaBull* aquaBullM15 = arrayAquaBullM15.At(arrayAquaBullM15.Total() - 1);
   CArrayAquaBear *arrayAquaBearM15 = waveBearM15.GetArrayAqua();
   CAquaBear* aquaBearM15 = arrayAquaBearM15.At(arrayAquaBearM15.Total() - 1);

   CGreenDayBullAdvanced *greenBull = waveBull.GetGreenDay(waveBull.TotalGreenDays() - 1);
   CArea *continueGreenBull = (greenBull != NULL) ? greenBull.GetContinue() : NULL;
   CGreenDayBearAdvanced *greenBear = waveBear.GetGreenDay(waveBear.TotalGreenDays() - 1);
   CArea *continueGreenBear = (greenBear != NULL) ? greenBear.GetContinue() : NULL;

   CMagentaBull* lastMagentaBull = waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1);
   CMagentaBear* lastMagentaBear = waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1);

   CArrayMABear *arrayBlueBearM15 = waveBearM15.GetArrayBlue();
   CMABear*blueBearM15 = arrayBlueBearM15.At(arrayBlueBearM15.Total() - 1);
   CArrayMABull *arrayBlueBullM15 = waveBullM15.GetArrayBlue();
   CMABull *blueBullM15 = arrayBlueBullM15.At(arrayBlueBullM15.Total() - 1);
   

   int aquaBullLengthM15 = (aquaBullM15 != NULL) ? aquaBullM15.Length() : 0;
   int aquaBearLengthM15 = (aquaBearM15 != NULL) ? aquaBearM15.Length() : 0;
   int waveBullLengthM15 = (waveBullM15 != NULL) ? waveBullM15.Length() : 0;
   int waveBearLengthM15 = (waveBearM15 != NULL) ? waveBearM15.Length() : 0;

   bool aquaBullIntoM15 = (aquaBullM15 != NULL) ? aquaBullM15.Into() : false;
   bool aquaBearIntoM15 = (aquaBearM15 != NULL) ? aquaBearM15.Into() : false;

   bool waveBullIntoM15 = (waveBullM15 != NULL) ? waveBullM15.Into() : false;
   bool waveBearIntoM15 = (waveBearM15 != NULL) ? waveBearM15.Into() : false;

   int blueBullLengthM15 = (blueBullM15 != NULL) ? blueBullM15.Length() : 0;
   int blueBearLengthM15 = (blueBearM15 != NULL) ? blueBearM15.Length() : 0;
   bool blueBullIntoM15 = (blueBullM15 != NULL) ? blueBullM15.Into() : false;
   bool blueBearIntoM15 = (blueBearM15 != NULL) ? blueBearM15.Into() : false;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;

   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;

   int continueGreenBullLength = (continueGreenBull != NULL) ? continueGreenBull.Length() : 0;
   int continueGreenBearLength = (continueGreenBear != NULL) ? continueGreenBear.Length() : 0;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double saw_100 = SawM5(100,1);
   double saw_300 = SawM5(300,1);
   double saw_500 = SawM5(500,1);
   double saw_1000 = SawM5(1000,1);

   double KK_200 = KK(200,1,PERIOD_M5);
   double KK_100 = KK(100,1,PERIOD_M5);
   double KK_50 = KK(50,1,PERIOD_M5);
   double KK_25 = KK(25,1,PERIOD_M5);

   double maxVol_25 = maxVolM5(25,1);
   double maxVol_50 = maxVolM5(50,1);
   double maxVol_100 = maxVolM5(100,1);
   double maxVol_300 = maxVolM5(300,1);
   double maxVol_1000 = maxVolM5(1000,1);

   double k_ATR = 1000 / ATR(1);


   //0
   Create();
   GetLastTest1()._leftLong = waveBullIntoM15 ? waveBullLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoM15 ? waveBearLengthM15 : INT_MIN;

   //1
   Create();
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullLengthM15 : INT_MIN;

   //2
   Create();
   GetLastTest1()._leftLong = (waveBullIntoM15 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoM15 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MIN;

   //3
   Create();
   GetLastTest1()._leftLong = (waveBearIntoM15 && aquaBearIntoM15) ? aquaBearLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoM15 && aquaBullIntoM15) ? aquaBullLengthM15 : INT_MIN;

   //4
   Create();
   GetLastTest1()._leftLong = (waveBullIntoM15 && blueBullIntoM15) ? blueBullLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoM15 && blueBearIntoM15) ? blueBearLengthM15 : INT_MIN;

   //5
   Create();
   GetLastTest1()._leftLong = (waveBearIntoM15 && blueBearIntoM15) ? blueBearLengthM15 : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoM15 && blueBullIntoM15) ? blueBullLengthM15 : INT_MIN;

///

   //6
   Create();
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();

   //7
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;

   //8
   Create();
   GetLastTest1()._leftLong = waveBullIntoM15 ? waveBullM15.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoM15 ? waveBearM15.NewZIndex() : INT_MIN;

   //9
   Create();
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearM15.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullM15.NewZIndex() : INT_MIN;

   //10
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : INT_MIN;

   //11
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.TotalGreenDays() : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.TotalGreenDays() : INT_MIN;

   //12
   Create();
   GetLastTest1()._leftLong = (lastMagentaBear != NULL && waveBullInto) ? lastMagentaBear.GetNumbersBeginningGreenDay() : INT_MIN;
   GetLastTest1()._leftShort = (lastMagentaBull != NULL && waveBearInto) ? lastMagentaBull.GetNumbersBeginningGreenDay() : INT_MIN;

   //13
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? greenBull.H1() * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? greenBear.H1() * k_ATR : INT_MIN;

   //14
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? greenBull.H2() * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? greenBear.H2() * k_ATR : INT_MIN;

   //15
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBearInto) ? greenBull.H1() / (greenBull.H2() + DBL_EPSILON) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? greenBear.H1() / (greenBear.H2() + DBL_EPSILON) : INT_MIN;

   //16
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? Bars(_Symbol,PERIOD_M15,greenBull.dtPenetraition,greenBull.dtStopGreenDay) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? Bars(_Symbol,PERIOD_M15,greenBear.dtPenetraition,greenBear.dtStopGreenDay) : INT_MIN;

//////
//////

   //17
   Create();
   GetLastTest1()._leftLong = BB_120_H1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_H1.Delta(1) * k_ATR;

   //18
   Create();
   GetLastTest1()._leftLong = BB_360_M5.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_360_M5.Delta(1) * k_ATR;

   //19
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(1) * k_ATR;

   //20
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(continueGreenBearLength) * k_ATR;

   //21
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(1) * k_ATR;

////

   //22
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_360_M5.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Middle(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //23
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_120_H1.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //24
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_120_H4.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H4.Middle(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //25
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - bb_120_M5.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Middle(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //26
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(1) - bb_120_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Middle(1) - bb_120_M5.Lower(1)) * k_ATR;

   //27
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_120_M1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(1) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //28
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_360_M5.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Lower(1) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //29
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_120_H1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Lower(1) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

////
   //30
   Create();
   GetLastTest1()._leftLong = (BB_360_M5.Middle(10) - BB_360_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Middle(1) - BB_360_M5.Middle(10)) * k_ATR;

   //31
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Middle(10) - BB_120_H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(1) - BB_120_H1.Middle(10)) * k_ATR;

   //32
   Create();
   GetLastTest1()._leftLong = (BB_120_H4.Middle(10) - BB_120_H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H4.Middle(1) - BB_120_H4.Middle(10)) * k_ATR;

   //33
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Middle(1) - bb_120_M5.Middle(10)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Middle(10) - bb_120_M5.Middle(1)) * k_ATR;

/////

   //34
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(5) - bb_120_M5.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(1) - bb_120_M5.Lower(5)) * k_ATR;

   //35
   Create();
   GetLastTest1()._leftLong = (BB_120_M1.Upper(5) - BB_120_M1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(1) - BB_120_M1.Lower(5)) * k_ATR;

   //36
   Create();
   GetLastTest1()._leftLong = (BB_360_M5.Lower(1) - BB_360_M5.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Upper(5) - BB_360_M5.Upper(1)) * k_ATR;

   //37
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Lower(1) - BB_120_H1.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Upper(5) - BB_120_H1.Upper(1)) * k_ATR;

   //38
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1) / (BB_120_M1.Delta(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120_M5.Delta(1) / (BB_120_M1.Delta(1) + DBL_EPSILON);

   //39
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Middle(1) > BB_120_H1.Middle(5) ? 1 : 0) + (BB_360_M5.Middle(1) > BB_360_M5.Middle(5) ? 1 : 0) + (BB_120_H4.Middle(1) > BB_120_H4.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (BB_120_H1.Middle(1) < BB_120_H1.Middle(5) ? 1 : 0) + (BB_360_M5.Middle(1) < BB_360_M5.Middle(5) ? 1 : 0) + (BB_120_H4.Middle(1) < BB_120_H4.Middle(5) ? 1 : 0);

   //40
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Middle(1) - bb_120_M5.Middle(bb_120_M5.IndexMinMA(100))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Middle(bb_120_M5.IndexMaxMA(100)) - bb_120_M5.Middle(1)) * k_ATR;

   //41
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Middle(1) - bb_120_M5.Middle(bb_120_M5.IndexMinMA(200))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Middle(bb_120_M5.IndexMaxMA(200)) - bb_120_M5.Middle(1)) * k_ATR;

   //42
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Middle(bb_120_M5.IndexMaxMA(500)) - bb_120_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Middle(1) - bb_120_M5.Middle(bb_120_M5.IndexMinMA(500))) * k_ATR;

   //43
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Middle(bb_120_M5.IndexMaxMA(1000)) - bb_120_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Middle(1) - bb_120_M5.Middle(bb_120_M5.IndexMinMA(1000))) * k_ATR;

////

   //44
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - MA_240_M5.MA(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (MA_240_M5.MA(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //45
   Create();
   GetLastTest1()._leftLong = (BB_360_M5.Middle(BB_360_M5.IndexMaxMA(100)) - BB_360_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Middle(1) - BB_360_M5.Middle(BB_360_M5.IndexMinMA(100))) * k_ATR;

   //46
   Create();
   GetLastTest1()._leftLong = (BB_360_M5.Middle(BB_360_M5.IndexMaxMA(250)) - BB_360_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Middle(1) - BB_360_M5.Middle(BB_360_M5.IndexMinMA(250))) * k_ATR;

   //47
   Create();
   GetLastTest1()._leftLong = (BB_360_M5.Middle(BB_360_M5.IndexMaxMA(500)) - BB_360_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Middle(1) - BB_360_M5.Middle(BB_360_M5.IndexMinMA(500))) * k_ATR;

   //48
   Create();
   GetLastTest1()._leftLong = (BB_360_M5.Middle(BB_360_M5.IndexMaxMA(1000)) - BB_360_M5.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Middle(1) - BB_360_M5.Middle(BB_360_M5.IndexMinMA(1000))) * k_ATR;

   //49
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - bb_120_M5.Upper(bb_120_M5.IndexMinMA(25))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(bb_120_M5.IndexMaxMA(25)) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //50
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - bb_120_M5.Upper(bb_120_M5.IndexMinMA(50))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(bb_120_M5.IndexMaxMA(50)) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //51
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - bb_120_M5.Upper(bb_120_M5.IndexMinMA(100))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(bb_120_M5.IndexMaxMA(100)) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //52
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - bb_120_M5.Upper(bb_120_M5.IndexMinMA(250))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(bb_120_M5.IndexMaxMA(250)) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

//////

   //53
   Create();
   GetLastTest1()._leftLong = ATR_P(1);
   GetLastTest1()._leftShort = ATR_P(1);

   //54
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_360_M5.Upper(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Lower(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

   //55
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_360_M5.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_360_M5.Middle(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;

//////
////Under//Over M15 H1

   //56
   Create();
   GetLastTest1()._leftLong = BB_360_M5.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = BB_360_M5.CountBarsUnderLower(500);

   //57
   Create();
   GetLastTest1()._leftLong = BB_360_M5.CountBarsOverUpper(1000);
   GetLastTest1()._leftShort = BB_360_M5.CountBarsUnderLower(1000);

   //58
   Create();
   GetLastTest1()._leftLong = BB_360_M5.CountBarsOverMiddle(500);
   GetLastTest1()._leftShort = BB_360_M5.CountBarsUnderMiddle(500);

   //59
   Create();
   GetLastTest1()._leftLong = BB_360_M5.CountBarsOverMiddle(1000);
   GetLastTest1()._leftShort = BB_360_M5.CountBarsUnderMiddle(1000);

   //60
   Create();
   GetLastTest1()._leftLong = BB_360_M5.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = BB_360_M5.CountBarsOverUpper(500);

   //61
   Create();
   GetLastTest1()._leftLong = BB_360_M5.CountBarsUnderLower(1000);
   GetLastTest1()._leftShort = BB_360_M5.CountBarsOverUpper(1000);

   //62
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverMA(50);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderMA(50);

   //63
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverMA(100);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderMA(100);

   //64
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverMA(250);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderMA(250);

   //65
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverMA(500);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderMA(500);

   //66
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverUpper(25);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderLower(25);

   //67
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverUpper(50);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderLower(50);

   //68
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverUpper(100);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderLower(100);

   //69
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverUpper(250);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderLower(250);

   //70
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsUnderLower(500);

   //71
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsUnderLower(100);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsOverUpper(100);

   //72
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsUnderLower(250);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsOverUpper(250);

   //73
   Create();
   GetLastTest1()._leftLong = bb_120_M5.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = bb_120_M5.CountBarsOverUpper(500);

/////

   //74
   Create();
   GetLastTest1()._leftLong = saw_100;
   GetLastTest1()._leftShort = saw_100;

   //75
   Create();
   GetLastTest1()._leftLong = saw_300;
   GetLastTest1()._leftShort = saw_300;

   //76
   Create();
   GetLastTest1()._leftLong = saw_500;
   GetLastTest1()._leftShort = saw_500;

   //77
   Create();
   GetLastTest1()._leftLong = saw_1000;
   GetLastTest1()._leftShort = saw_1000;

   //78
   Create();
   GetLastTest1()._leftLong = KK_25;
   GetLastTest1()._leftShort = KK_25;

   //79
   Create();
   GetLastTest1()._leftLong = KK_50;
   GetLastTest1()._leftShort = KK_50;

   //80
   Create();
   GetLastTest1()._leftLong = KK_100;
   GetLastTest1()._leftShort = KK_100;

   //81
   Create();
   GetLastTest1()._leftLong = KK_200;
   GetLastTest1()._leftShort = KK_200;

   //82
   Create();
   GetLastTest1()._leftLong = maxVol_25 * k_ATR;
   GetLastTest1()._leftShort = maxVol_25 * k_ATR;

   //83
   Create();
   GetLastTest1()._leftLong = maxVol_50 * k_ATR;
   GetLastTest1()._leftShort = maxVol_50 * k_ATR;

   //84
   Create();
   GetLastTest1()._leftLong = maxVol_100 * k_ATR;
   GetLastTest1()._leftShort = maxVol_100 * k_ATR;

   //85
   Create();
   GetLastTest1()._leftLong = maxVol_300 * k_ATR;
   GetLastTest1()._leftShort = maxVol_300 * k_ATR;

   //86
   Create();
   GetLastTest1()._leftLong = maxVol_1000 * k_ATR;
   GetLastTest1()._leftShort = maxVol_1000 * k_ATR;

///// RSI

   //87
   Create();
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBarM5(waveBullLength - waveBull.IndexHigh() + 1,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBarM5(waveBearLength - waveBear.IndexLow() + 1,waveBear.IndexLow());

   //88
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? RSILowM5(100,waveBull.IndexHigh()) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? RSIHighM5(100,waveBear.IndexLow()) : INT_MIN;

   //89
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? RSILowM5(250,waveBull.IndexHigh()) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? RSIHighM5(250,waveBear.IndexLow()) : INT_MIN;

   //90
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? RSIBullWithSearchFirstBarM5(Bars(_Symbol,PERIOD_M5,greenBull.dtPenetraition,TimeCurrent()) - waveBull.IndexHigh(), waveBull.IndexHigh()) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? RSIBearWithSearchFirstBarM5(Bars(_Symbol,PERIOD_M5,greenBear.dtPenetraition,TimeCurrent()) - waveBear.IndexLow(), waveBear.IndexLow()) : INT_MIN;

   //91
   Create();
   GetLastTest1()._leftLong = RSITouchBBHighM5(continueGreenBullLength);
   GetLastTest1()._leftShort = RSITouchBBLowM5(continueGreenBearLength);

   //92
   Create();
   GetLastTest1()._leftLong = RSITouchBBHighM5(2);
   GetLastTest1()._leftShort = RSITouchBBLowM5(2);

///

   //93
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(5,continueGreenBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM5(5,continueGreenBearLength);


   //94
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(10,continueGreenBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM5(10,continueGreenBearLength);

   //95
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(20,1);
   GetLastTest1()._leftShort = RSIAverageLowM5(20,1);

   //96
   Create();
   GetLastTest1()._leftLong = RSIHighM5(50,continueGreenBullLength);
   GetLastTest1()._leftShort = RSILowM5(50,continueGreenBearLength);

////  Length

   //97
   Create();
   GetLastTest1()._leftLong = MA_240_M5.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240_M5.IndexTouchBottom();

   //98
   Create();
   GetLastTest1()._leftLong = bb_120_M5.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120_M5.IndexTouchUpperBottom();

   //99
   Create();
   GetLastTest1()._leftLong = bb_120_M5.IndexTouchMiddleTop();
   GetLastTest1()._leftShort = bb_120_M5.IndexTouchMiddleBottom();

////

   //100
   Create();
   GetLastTest1()._leftLong = HowManyBearCandM5(20,2);
   GetLastTest1()._leftShort = HowManyBullCandM5(20,2);

   //101
   Create();
   GetLastTest1()._leftLong = HowManyBearCandM5(50,continueGreenBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM5(50,continueGreenBearLength);

   //102
   Create();
   GetLastTest1()._leftLong = HowManyBearCandM5(100,continueGreenBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM5(100,continueGreenBearLength);

   //103
   Create();
   GetLastTest1()._leftLong = (Bar_M5(1).Close() - Bar_M5(1).Open()) * k_ATR;
   GetLastTest1()._leftShort = (Bar_M5(1).Open() - Bar_M5(1).Close()) * k_ATR;

   //104
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).ShadeLow() * k_ATR;
   GetLastTest1()._leftShort = Bar_M5(1).ShadeHigh() * k_ATR;

   //105
   Create();
   GetLastTest1()._leftLong = (Bar_M5(1).Close() - Bar_M5(1).Open()) / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar_M5(1).Open() - Bar_M5(1).Close()) / (Bar_M5(1).ShadeHigh() + Bar_M5(1).ShadeLow() + DBL_EPSILON);

   //106
   Create();
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M5,MODE_HIGH,50);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M5,MODE_LOW,50);

   //107
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(1) - Bar_M5(1).Close()) * k_ATR;
   GetLastTest1()._leftShort = (Bar_M5(1).Close() - bb_120_M5.Lower(1)) * k_ATR;

   //108
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ?(greenBull.High() - Bar_M5(1).Close()) * k_ATR : 0;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBullInto) ? (Bar_M5(1).Close() - greenBear.Low()) * k_ATR : 0;

///// Length

   //109
   Create();
   GetLastTest1()._leftLong = waveBullInto ? ((waveBear.GetArrayMagenta().Total() > 0) ? waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1).Height() * k_ATR : INT_MIN) : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? ((waveBull.GetArrayMagenta().Total() > 0) ? waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1).Height() * k_ATR : INT_MIN) : INT_MIN;

   //110
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (Bar_M5(1).Close() - iLow(_Symbol,PERIOD_M5,waveBull.IndexLow())) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M5,waveBear.IndexHigh()) - Bar_M5(1).Close()) * k_ATR : INT_MIN;

   //111
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? (iClose(_Symbol,PERIOD_M5,greenBull.IndexHigh()) - Bar_M5(1).Close()) / (iClose(_Symbol,PERIOD_M5,greenBull.IndexHigh()) - bb_120_M5.Middle(Bars(_Symbol,PERIOD_M5,greenBull.dtPenetraition,TimeCurrent()))) : 0;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBullInto) ? (Bar_M5(1).Close() - iClose(_Symbol,PERIOD_M5,greenBear.IndexLow())) / (bb_120_M5.Middle(Bars(_Symbol,PERIOD_M5,greenBear.dtPenetraition,TimeCurrent())) - iClose(_Symbol,PERIOD_M5,greenBear.IndexLow())) : 0;

   //112
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,200,waveBull.IndexHigh()))) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,200,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow())) * k_ATR : INT_MIN;

   //113
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (iHigh(_Symbol,PERIOD_M5,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M5,iLowest(_Symbol,PERIOD_M5,MODE_LOW,400,waveBull.IndexHigh()))) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M5,iHighest(_Symbol,PERIOD_M5,MODE_HIGH,400,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M5,waveBear.IndexLow())) * k_ATR : INT_MIN;

   //114
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.Height() * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.Height() * k_ATR : INT_MIN;

   //115
   Create(20);
   GetLastTest1()._leftLong = waveBullInto ? ((waveBull.GetArrayMagenta().Total() > 0) ? waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1).Height() * k_ATR : INT_MIN) : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? ((waveBear.GetArrayMagenta().Total() > 0) ? waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1).Height() * k_ATR : INT_MIN) : INT_MIN;

   //116
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;

   //117
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;

   //118
   Create();
   GetLastTest1()._leftLong = datetimeNow.mon;
   GetLastTest1()._leftShort = datetimeNow.mon;

   //119
   Create();
   GetLastTest1()._leftLong = 1;
   GetLastTest1()._leftShort = 2;

  ///MQL 120-125
   for(int i = 0; i < ExtArrInd.Arr_cci_M5().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci_M5().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }
   //126-131
   for(int i = 0; i < ExtArrInd.Arr_demarker_M5().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker_M5().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }
   //132-137
   for(int i = 0; i < ExtArrInd.Arr_momentum_M5().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum_M5().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }
   //138-143
   for(int i = 0; i < ExtArrInd.Arr_rsi_M5().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi_M5().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }
   //144-149
   for(int i = 0; i < ExtArrInd.Arr_rvi_M5().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi_M5().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }
   //150-155
   for(int i = 0; i < ExtArrInd.Arr_bearsPower_M5().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower_M5().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }
   //156-161
   for(int i = 0; i < ExtArrInd.Arr_bullsPower_M5().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower_M5().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

//// NET ANALOGA

   //165
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Upper(1);
   GetLastTest1()._leftShort = bb_120_M5.Lower(1);

   //166
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).Close();
   GetLastTest1()._leftShort = Bar_M5(1).Close();

   //167
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(continueGreenBearLength) * k_ATR;

   //168
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(continueGreenBearLength) * k_ATR;

   //169
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(continueGreenBearLength) * k_ATR;

   //170
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(continueGreenBullLength) / (BB_120_M1.Delta(continueGreenBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120_M5.Delta(continueGreenBearLength) / (BB_120_M1.Delta(continueGreenBearLength) + DBL_EPSILON);

   //171
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(continueGreenBullLength) / (bb_120_M5.Delta(continueGreenBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120_M5.Delta(continueGreenBearLength) / (bb_120_M5.Delta(continueGreenBearLength) + DBL_EPSILON);

   //172
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(continueGreenBullLength) - BB_120_M1.Upper(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(continueGreenBearLength) - bb_120_M5.Lower(continueGreenBearLength)) * k_ATR;
}

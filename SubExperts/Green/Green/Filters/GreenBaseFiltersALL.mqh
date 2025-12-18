#include "..\..\..\..\Filter\OptObj_BaseFilterAll.mqh"

class CGreenBaseFiltersAll:public COptObj_BaseFilterAll
{
   public: CGreenBaseFiltersAll(){};

   protected: void CreateAndAdd_P1();
   protected: void CreateAndAdd_P2(){};

   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


void CGreenBaseFiltersAll::CreateAndAdd_P1()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120_H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100_D1 = ExtExpert.GetBB_100_D1();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120_H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);

   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);

   CGreenDayBullAdvanced *greenBull = waveBull.GetGreenDay(waveBull.TotalGreenDays() - 1);
   CArea *continueGreenBull = (greenBull != NULL) ? greenBull.GetContinue() : NULL;
   CGreenDayBearAdvanced *greenBear = waveBear.GetGreenDay(waveBear.TotalGreenDays() - 1);
   CArea *continueGreenBear = (greenBear != NULL) ? greenBear.GetContinue() : NULL;

   CMagentaBull* lastMagentaBull = waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1);
   CMagentaBear* lastMagentaBear = waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1);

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
   
   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;

   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;

   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1= (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;
   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;
   
   int continueGreenBullLength = (continueGreenBull != NULL) ? continueGreenBull.Length() : 0;
   int continueGreenBearLength = (continueGreenBear != NULL) ? continueGreenBear.Length() : 0;


   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double saw_100 = Saw(100,1);
   double saw_300 = Saw(300,1);
   double saw_500 = Saw(500,1);
   double saw_1000 = Saw(1000,1);

   double KK_200 = KK(200,1,PERIOD_M15);
   double KK_100 = KK(100,1,PERIOD_M15);
   double KK_50 = KK(50,1,PERIOD_M15);
   double KK_25 = KK(25,1,PERIOD_M15);

   double maxVol_25 = maxVolM15(25,1);
   double maxVol_50 = maxVolM15(50,1);
   double maxVol_100 = maxVolM15(100,1);
   double maxVol_300 = maxVolM15(300,1);
   double maxVol_1000 = maxVolM15(1000,1);

   double k_ATR = 1000 / ATR(1);


   //0
   Create();
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearLengthH1 : INT_MIN;

   //1
   Create();
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullLengthH1 : INT_MIN;

   //2
   Create();
   GetLastTest1()._leftLong = (waveBullIntoH1 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoH1 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MIN;

   //3
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoH1 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MIN;

   //4
   Create();
   GetLastTest1()._leftLong = (waveBullIntoH1 && blueBullIntoH1) ? blueBullLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBearIntoH1 && blueBearIntoH1) ? blueBearLengthH1 : INT_MIN;

   //5
   Create();
   GetLastTest1()._leftLong = (waveBearIntoH1 && blueBearIntoH1) ? blueBearLengthH1 : INT_MIN;
   GetLastTest1()._leftShort = (waveBullIntoH1 && blueBullIntoH1) ? blueBullLengthH1 : INT_MIN;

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
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MIN;

   //9
   Create();
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearH1.NewZIndex() : INT_MIN;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullH1.NewZIndex() : INT_MIN;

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
   GetLastTest1()._leftLong = BB_120_H4.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_H4.Delta(1) * k_ATR;

   //18
   Create();
   GetLastTest1()._leftLong = BB_120_H1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_H1.Delta(1) * k_ATR;

   //19
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = bb_120.Delta(1) * k_ATR;

   //20
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120.Delta(continueGreenBearLength) * k_ATR;

   //21
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(1) * k_ATR;

////

   //22
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - BB_120_H1.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //23
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - BB_120_H4.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H4.Middle(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //24
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - BB_100_D1.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_100_D1.Middle(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //25
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - bb_120.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //26
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(1) - bb_120.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(1) - bb_120.Lower(1)) * k_ATR;

   //27
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - bb_120_M5.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(1) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //28
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - BB_120_H1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Lower(1) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //29
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - BB_120_H4.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H4.Lower(1) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

////
   //30
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Middle(10) - BB_120_H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(1) - BB_120_H1.Middle(10)) * k_ATR;

   //31
   Create();
   GetLastTest1()._leftLong = (BB_120_H4.Middle(10) - BB_120_H4.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H4.Middle(1) - BB_120_H4.Middle(10)) * k_ATR;

   //32
   Create();
   GetLastTest1()._leftLong = (BB_100_D1.Middle(10) - BB_100_D1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_100_D1.Middle(1) - BB_100_D1.Middle(10)) * k_ATR;

   //33
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(1) - bb_120.Middle(10)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(10) - bb_120.Middle(1)) * k_ATR;

/////

   //34
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(5) - bb_120.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(1) - bb_120.Lower(5)) * k_ATR;

   //35
   Create();
   GetLastTest1()._leftLong = (bb_120_M5.Upper(5) - bb_120_M5.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(1) - bb_120_M5.Lower(5)) * k_ATR;

   //36
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Lower(1) - BB_120_H1.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Upper(5) - BB_120_H1.Upper(1)) * k_ATR;

   //37
   Create();
   GetLastTest1()._leftLong = (BB_120_H4.Lower(1) - BB_120_H4.Lower(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H4.Upper(5) - BB_120_H4.Upper(1)) * k_ATR;

   //38
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(1) / (bb_120_M5.Delta(1) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(1) / (bb_120_M5.Delta(1) + DBL_EPSILON);

   //39
   Create();
   GetLastTest1()._leftLong = (BB_120_H4.Middle(1) > BB_120_H4.Middle(5) ? 1 : 0) + (BB_120_H1.Middle(1) > BB_120_H1.Middle(5) ? 1 : 0) + (BB_100_D1.Middle(1) > BB_100_D1.Middle(5) ? 1 : 0);
   GetLastTest1()._leftShort = (BB_120_H4.Middle(1) < BB_120_H4.Middle(5) ? 1 : 0) + (BB_120_H1.Middle(1) < BB_120_H1.Middle(5) ? 1 : 0) + (BB_100_D1.Middle(1) < BB_100_D1.Middle(5) ? 1 : 0);

   //40
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(100))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(bb_120.IndexMaxMA(100)) - bb_120.Middle(1)) * k_ATR;

   //41
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(200))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(bb_120.IndexMaxMA(200)) - bb_120.Middle(1)) * k_ATR;

   //42
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(bb_120.IndexMaxMA(500)) - bb_120.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(500))) * k_ATR;

   //43
   Create();
   GetLastTest1()._leftLong = (bb_120.Middle(bb_120.IndexMaxMA(1000)) - bb_120.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(1000))) * k_ATR;

////

   //44
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - MA_240.MA(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (MA_240.MA(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //45
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Middle(BB_120_H1.IndexMaxMA(100)) - BB_120_H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(1) - BB_120_H1.Middle(BB_120_H1.IndexMinMA(100))) * k_ATR;

   //46
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Middle(BB_120_H1.IndexMaxMA(250)) - BB_120_H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(1) - BB_120_H1.Middle(BB_120_H1.IndexMinMA(250))) * k_ATR;

   //47
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Middle(BB_120_H1.IndexMaxMA(500)) - BB_120_H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(1) - BB_120_H1.Middle(BB_120_H1.IndexMinMA(500))) * k_ATR;

   //48
   Create();
   GetLastTest1()._leftLong = (BB_120_H1.Middle(BB_120_H1.IndexMaxMA(1000)) - BB_120_H1.Middle(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(1) - BB_120_H1.Middle(BB_120_H1.IndexMinMA(1000))) * k_ATR;

   //49
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - bb_120.Upper(bb_120.IndexMinMA(25))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(25)) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //50
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - bb_120.Upper(bb_120.IndexMinMA(50))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(50)) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //51
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - bb_120.Upper(bb_120.IndexMinMA(100))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(100)) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //52
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - bb_120.Upper(bb_120.IndexMinMA(250))) * k_ATR;
   GetLastTest1()._leftShort = (bb_120.Lower(bb_120.IndexMaxMA(250)) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

//////

   //53
   Create();
   GetLastTest1()._leftLong = ATR_P(1);
   GetLastTest1()._leftShort = ATR_P(1);

   //54
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - BB_120_H1.Upper(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Lower(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

   //55
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - BB_120_H1.Middle(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_H1.Middle(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;

//////
////Under//Over M15 H1

   //56
   Create();
   GetLastTest1()._leftLong = BB_120_H1.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = BB_120_H1.CountBarsUnderLower(500);

   //57
   Create();
   GetLastTest1()._leftLong = BB_120_H1.CountBarsOverUpper(1000);
   GetLastTest1()._leftShort = BB_120_H1.CountBarsUnderLower(1000);

   //58
   Create();
   GetLastTest1()._leftLong = BB_120_H1.CountBarsOverMiddle(500);
   GetLastTest1()._leftShort = BB_120_H1.CountBarsUnderMiddle(500);

   //59
   Create();
   GetLastTest1()._leftLong = BB_120_H1.CountBarsOverMiddle(1000);
   GetLastTest1()._leftShort = BB_120_H1.CountBarsUnderMiddle(1000);

   //60
   Create();
   GetLastTest1()._leftLong = BB_120_H1.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = BB_120_H1.CountBarsOverUpper(500);

   //61
   Create();
   GetLastTest1()._leftLong = BB_120_H1.CountBarsUnderLower(1000);
   GetLastTest1()._leftShort = BB_120_H1.CountBarsOverUpper(1000);

   //62
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(50);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(50);

   //63
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(100);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(100);

   //64
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(250);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(250);

   //65
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverMA(500);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderMA(500);

   //66
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(25);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(25);

   //67
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(50);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(50);

   //68
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(100);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(100);

   //69
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(250);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(250);

   //70
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsOverUpper(500);
   GetLastTest1()._leftShort = bb_120.CountBarsUnderLower(500);

   //71
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(100);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(100);

   //72
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(250);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(250);

   //73
   Create();
   GetLastTest1()._leftLong = bb_120.CountBarsUnderLower(500);
   GetLastTest1()._leftShort = bb_120.CountBarsOverUpper(500);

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
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBar(waveBullLength - waveBull.IndexHigh() + 1,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBar(waveBearLength - waveBear.IndexLow() + 1,waveBear.IndexLow());

   //88
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? RSILow(100,waveBull.IndexHigh()) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? RSIHigh(100,waveBear.IndexLow()) : INT_MIN;

   //89
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? RSILow(250,waveBull.IndexHigh()) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? RSIHigh(250,waveBear.IndexLow()) : INT_MIN;

   //90
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? RSIBullWithSearchFirstBar(Bars(_Symbol,PERIOD_M15,greenBull.dtPenetraition,TimeCurrent()) - waveBull.IndexHigh(), waveBull.IndexHigh()) : INT_MIN;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBearInto) ? RSIBearWithSearchFirstBar(Bars(_Symbol,PERIOD_M15,greenBear.dtPenetraition,TimeCurrent()) - waveBear.IndexLow(), waveBear.IndexLow()) : INT_MIN;

   //91
   Create();
   GetLastTest1()._leftLong = RSITouchBBHigh(continueGreenBullLength);
   GetLastTest1()._leftShort = RSITouchBBLow(continueGreenBearLength);

   //92
   Create();
   GetLastTest1()._leftLong = RSITouchBBHigh(2);
   GetLastTest1()._leftShort = RSITouchBBLow(2);

///

   //93
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(5,continueGreenBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(5,continueGreenBearLength);

   //94
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(10,continueGreenBullLength);
   GetLastTest1()._leftShort = RSIAverageLow(10,continueGreenBearLength);

   //95
   Create();
   GetLastTest1()._leftLong = RSIAverageHigh(20,1);
   GetLastTest1()._leftShort = RSIAverageLow(20,1);

   //96
   Create();
   GetLastTest1()._leftLong = RSIHigh(50,continueGreenBullLength);
   GetLastTest1()._leftShort = RSILow(50,continueGreenBearLength);

////  Length

   //97
   Create();
   GetLastTest1()._leftLong = MA_240.IndexTouchTop();
   GetLastTest1()._leftShort = MA_240.IndexTouchBottom();

   //98
   Create();
   GetLastTest1()._leftLong = bb_120.IndexTouchLowerTop();
   GetLastTest1()._leftShort = bb_120.IndexTouchUpperBottom();

   //99
   Create();
   GetLastTest1()._leftLong = bb_120.IndexTouchMiddleTop();
   GetLastTest1()._leftShort = bb_120.IndexTouchMiddleBottom();

////

   //100
   Create();
   GetLastTest1()._leftLong = HowManyBearCand(20,2);
   GetLastTest1()._leftShort = HowManyBullCand(20,2);

   //101
   Create();
   GetLastTest1()._leftLong = HowManyBearCand(50,continueGreenBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(50,continueGreenBearLength);

   //102
   Create();
   GetLastTest1()._leftLong = HowManyBearCand(100,continueGreenBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(100,continueGreenBearLength);

   //103
   Create();
   GetLastTest1()._leftLong = (Bar(1).Close() - Bar(1).Open()) * k_ATR;
   GetLastTest1()._leftShort = (Bar(1).Open() - Bar(1).Close()) * k_ATR;

   //104
   Create();
   GetLastTest1()._leftLong = Bar(1).ShadeLow() * k_ATR;
   GetLastTest1()._leftShort = Bar(1).ShadeHigh() * k_ATR;

   //105
   Create();
   GetLastTest1()._leftLong = (Bar(1).Close() - Bar(1).Open()) / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);
   GetLastTest1()._leftShort = (Bar(1).Open() - Bar(1).Close()) / (Bar(1).ShadeHigh() + Bar(1).ShadeLow() + DBL_EPSILON);

   //106
   Create();
   GetLastTest1()._leftLong = iHighest(_Symbol,PERIOD_M15,MODE_HIGH,50);
   GetLastTest1()._leftShort = iLowest(_Symbol,PERIOD_M15,MODE_LOW,50);

   //107
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(1) - Bar(1).Close()) * k_ATR;
   GetLastTest1()._leftShort = (Bar(1).Close() - bb_120.Lower(1)) * k_ATR;

   //108
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ?(greenBull.High() - Bar(1).Close()) * k_ATR : 0;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBullInto) ? (Bar(1).Close() - greenBear.Low()) * k_ATR : 0;

///// Length

   //109
   Create();
   GetLastTest1()._leftLong = waveBullInto ? ((waveBear.GetArrayMagenta().Total() > 0) ? waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1).Height() * k_ATR : INT_MIN) : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? ((waveBull.GetArrayMagenta().Total() > 0) ? waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1).Height() * k_ATR : INT_MIN) : INT_MIN;

   //110
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (Bar(1).Close() - iLow(_Symbol,PERIOD_M15,waveBull.IndexLow())) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M15,waveBear.IndexHigh()) - Bar(1).Close()) * k_ATR : INT_MIN;

   //111
   Create();
   GetLastTest1()._leftLong = (greenBull != NULL && waveBullInto) ? (iClose(_Symbol,PERIOD_M15,greenBull.IndexHigh()) - Bar(1).Close()) / (iClose(_Symbol,PERIOD_M15,greenBull.IndexHigh()) - bb_120.Middle(Bars(_Symbol,PERIOD_M15,greenBull.dtPenetraition,TimeCurrent()))) : 0;
   GetLastTest1()._leftShort = (greenBear != NULL && waveBullInto) ? (Bar(1).Close() - iClose(_Symbol,PERIOD_M15,greenBear.IndexLow())) / (bb_120.Middle(Bars(_Symbol,PERIOD_M15,greenBear.dtPenetraition,TimeCurrent())) - iClose(_Symbol,PERIOD_M15,greenBear.IndexLow())) : 0;

   //112
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,200,waveBull.IndexHigh()))) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,200,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow())) * k_ATR : INT_MIN;

   //113
   Create();
   GetLastTest1()._leftLong = waveBullInto ? (iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,400,waveBull.IndexHigh()))) * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? (iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,400,waveBear.IndexLow())) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow())) * k_ATR : INT_MIN;

   //114
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.Height() * k_ATR : INT_MIN;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.Height() * k_ATR : INT_MIN;

   //115
   Create();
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
   for(int i = 0; i < ExtArrInd.Arr_cci().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }
   //126-131
   for(int i = 0; i < ExtArrInd.Arr_demarker().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }
   //132-137
   for(int i = 0; i < ExtArrInd.Arr_momentum().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }
   //138-143
   for(int i = 0; i < ExtArrInd.Arr_rsi().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }
   //144-149
   for(int i = 0; i < ExtArrInd.Arr_rvi().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }
   //150-155
   for(int i = 0; i < ExtArrInd.Arr_bearsPower().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }
   //156-161
   for(int i = 0; i < ExtArrInd.Arr_bullsPower().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

//// NET ANALOGA

   //162
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(1) * k_ATR;

   //163
   Create();
   GetLastTest1()._leftLong = (BB_120_M1.Upper(1) - BB_120_M1.Upper(5)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(5) - BB_120_M1.Lower(1)) * k_ATR;

   //164
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(1) - BB_120_M1.Upper(1)) * k_ATR;
   GetLastTest1()._leftShort = (BB_120_M1.Lower(1) - bb_120.Lower(1)) * k_ATR;

   //165
   Create();
   GetLastTest1()._leftLong = bb_120.Upper(1);
   GetLastTest1()._leftShort = bb_120.Lower(1);

   //166
   Create();
   GetLastTest1()._leftLong = Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close();

   //167
   Create();
   GetLastTest1()._leftLong = bb_120_M5.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120_M5.Delta(continueGreenBearLength) * k_ATR;

   //168
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = bb_120.Delta(continueGreenBearLength) * k_ATR;

   //169
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(continueGreenBullLength) * k_ATR;
   GetLastTest1()._leftShort = BB_120_M1.Delta(continueGreenBearLength) * k_ATR;

   //170
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(continueGreenBullLength) / (BB_120_M1.Delta(continueGreenBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(continueGreenBearLength) / (BB_120_M1.Delta(continueGreenBearLength) + DBL_EPSILON);

   //171
   Create();
   GetLastTest1()._leftLong = bb_120.Delta(continueGreenBullLength) / (bb_120_M5.Delta(continueGreenBullLength) + DBL_EPSILON);
   GetLastTest1()._leftShort = bb_120.Delta(continueGreenBearLength) / (bb_120_M5.Delta(continueGreenBearLength) + DBL_EPSILON);

   //172
   Create();
   GetLastTest1()._leftLong = (bb_120.Upper(continueGreenBullLength) - bb_120_M5.Upper(continueGreenBullLength)) * k_ATR;
   GetLastTest1()._leftShort = (bb_120_M5.Lower(continueGreenBearLength) - bb_120.Lower(continueGreenBearLength)) * k_ATR;
}
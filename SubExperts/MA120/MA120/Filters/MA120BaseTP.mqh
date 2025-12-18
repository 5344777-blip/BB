class CMA120BaseTP:public COptObj_BaseFilter
{
   protected: void CreateAndAdd_P1(CPositionInfo* position);
   protected: void CreateAndAdd_P2(CPositionInfo* position){};

   protected: void CreateAndAdd_P1(){};
   protected: void CreateAndAdd_P2(){};
   protected: virtual void SetLevelLong();
   protected: virtual void SetLevelShort();

   protected : virtual bool Trade();
};


bool CMA120BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


void CMA120BaseTP::SetLevelLong()
{
   for(int i = 0; i < 10; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M15().Middle(1) + PointATR(i * 100));
   }
}


void CMA120BaseTP::SetLevelShort()
{
   for(int i = 0; i < 10; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M15().Middle(1) - PointATR(i * 100));
   }
}


void CMA120BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);

   CArrayMABull *arrayBlueBull = waveBull.GetArrayBlue();
   CMABull *blueBull = arrayBlueBull.At(arrayBlueBull.Total() - 1);
   CArrayMABear *arrayBlueBear = waveBear.GetArrayBlue();
   CMABear *blueBear = arrayBlueBear.At(arrayBlueBear.Total() - 1);

   CArrayRed *arrayWaveH1Bear = ExtExpert.arrayWaveBearH1;
   CRedBear *waveH1Bear = arrayWaveH1Bear.At(arrayWaveH1Bear.Total() - 1);
   CArrayRed *arrayWaveH1Bull = ExtExpert.arrayWaveBullH1;
   CRedBull *waveH1Bull = arrayWaveH1Bull.At(arrayWaveH1Bull.Total() - 1);
 
   bool isSpecialBull = false;
   bool isSpecialBear = false;

   int numberBigWaveOpenBull = waveBull.GetArrayMagenta().NumberWave(indexPosition);
   int numberBigWaveOpenBear = waveBear.GetArrayMagenta().NumberWave(indexPosition);

   int countStopedGreenDayBull = waveBull.CountStopedGreenDay(indexPosition);
   int countStopedGreenDayBear = waveBear.CountStopedGreenDay(indexPosition);

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLength = (blueBull != NULL) ? blueBull.Length() : 0;
   int blueBearLength = (blueBear != NULL) ? blueBear.Length() : 0;

   int waveBullLengthH1 = (waveH1Bull != NULL) ? waveH1Bull.Length() : 0;
   int waveBearLengthH1 = (waveH1Bear != NULL) ? waveH1Bear.Length() : 0;

   bool waveBullIntoH1 = (waveH1Bull != NULL) ? waveH1Bull.Into() : false;
   bool waveBearIntoH1 = (waveH1Bear != NULL) ? waveH1Bear.Into() : false;

   double rsiA10gShort = RSIAverageLow(10,blueBearLength);
   double rsiA10gLong = RSIAverageHigh(10,blueBullLength);

   int numberBigWaveH1Bull = waveH1Bull.GetArrayMagenta().NumberWave(1);
   int numberBigWaveH1Bear = waveH1Bear.GetArrayMagenta().NumberWave(1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double h1Bear = 0;
   double h2Bear = 0;
   double h1Bull = 0;
   double h2Bull = 0;
   int countBarsAfterGreenBull = 0;
   int countBarsAfterGreenBear = 0;

   CGreenDayBullAdvanced *lastGreenDayBull = NULL;
   CGreenDayBearAdvanced *lastGreenDayBear = NULL;

   if(waveBull.TotalStopedGreenDays() > 0 && countStopedGreenDayBull >= 1)
   {
      lastGreenDayBull = waveBull.GetGreenDay(waveBull.TotalStopedGreenDays() - 1);
      isSpecialBull = lastGreenDayBull.GetContinue().IsSpecial();
      h1Bull = (lastGreenDayBull.GetIsStart() && lastGreenDayBull.GetIsFinish()) ? lastGreenDayBull.H1() : 0;
      h2Bull = (lastGreenDayBull.GetIsStart() && lastGreenDayBull.GetIsFinish()) ? lastGreenDayBull.H2() : 0;
      countBarsAfterGreenBull = Bars(_Symbol,PERIOD_M15,lastGreenDayBull.dtStopGreenDay,TimeCurrent());
   }

   if(waveBear.TotalStopedGreenDays() > 0 && countStopedGreenDayBear >= 1)
   {
      lastGreenDayBear = waveBear.GetGreenDay(waveBear.TotalStopedGreenDays() - 1);
      isSpecialBear = lastGreenDayBear.GetContinue().IsSpecial();
      h1Bear = (lastGreenDayBear.GetIsStart() && lastGreenDayBear.GetIsFinish()) ? lastGreenDayBear.H1() : 0;
      h2Bear = (lastGreenDayBear.GetIsStart() && lastGreenDayBear.GetIsFinish()) ? lastGreenDayBear.H2() : 0;
      countBarsAfterGreenBear = Bars(_Symbol,PERIOD_M15,lastGreenDayBear.dtStopGreenDay,TimeCurrent());
   }

   double totalBlueSpecialBear = 0;
   double totalBlueSpecialBull = 0;
   for(int i = 0; i <= arrayBlueBear.Total() - 1;i++)
   {
      if(arrayBlueBear.At(i).IsSpecial())
         totalBlueSpecialBear = totalBlueSpecialBear + 1;
   }
   for(int i = 0; i <= arrayBlueBull.Total() - 1;i++)
   {
      if(arrayBlueBull.At(i).IsSpecial())
         totalBlueSpecialBull = totalBlueSpecialBull + 1;
   }

   double totalAquaSpecialBear = 0;
   double totalAquaSpecialBull = 0;
   for(int i = 0; i <= arrayAquaBear.Total() - 1;i++)
   {
      if(arrayAquaBear.At(i).IsSpecial())
         totalAquaSpecialBear = totalAquaSpecialBear + 1;
   }
   for(int i = 0; i <= arrayAquaBull.Total() - 1;i++)
   {
      if(arrayAquaBull.At(i).IsSpecial())
         totalAquaSpecialBull = totalAquaSpecialBull + 1;
   }

   double maxMAProfitShort = 0;
   double maxMAProfitLong = 0;
   for(int i = 1; i <= MathMin(indexPosition, 60); i++)
   {
      maxMAProfitLong = MathMax(maxMAProfitLong, iHigh(_Symbol, PERIOD_M15,i) - MA_240.MA(indexPosition));
      maxMAProfitShort = MathMax(maxMAProfitShort, MA_240.MA(indexPosition) - iLow(_Symbol, PERIOD_M15,i));
   }

   bool touchBBShort = false;
   bool touchBBLong = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar(i).High() > bb_120.Upper(i) - PointATR(30))
         touchBBLong = true;

      if(Bar(i).Low() < bb_120.Lower(i) + PointATR(30))
         touchBBShort = true;
   }


   //0
   Create(0,true);
   GetLastTest1()._leftLong = waveBearLengthH1;
   GetLastTest1()._leftShort = waveBullLengthH1;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(arrayWaveH1Bear.Total() > 0 && waveBearIntoH1);
   GetLastFilter().AddLogicCondShort(arrayWaveH1Bull.Total() > 0 && waveBullIntoH1);

   //1-2
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Upper(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;
   RevertSign();

   //3
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //4
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //5
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(400,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(400,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;

   //6
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(1000,waveBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(1000,waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(arrayWaveBull.Total() > 0 && arrayBlueBull.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayWaveBear.Total() > 0 && arrayBlueBear.Total() == 1);

   //7
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMA(300,waveBullLength);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMA(300,waveBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(arrayWaveBull.Total() > 0 && arrayBlueBull.Total() == 1);
   GetLastFilter().AddLogicCondShort(arrayWaveBear.Total() > 0 && arrayBlueBear.Total() == 1);

   //8
   Create(-1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1000;

   //9
   Create(0,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //10
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(300,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(300,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //11-12
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(indexPosition) - BB_100D1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_100D1.Middle(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;
   RevertSign();

   //13
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 100;

   //14-15
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._leftShort = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;
   RevertSign();

   //16-17
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(10);
   GetLastTest1()._leftShort = BB_120H1.Lower(10) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;
   RevertSign();

   //18-19
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();

   //20
   Create(-1,true);
   GetLastTest1()._leftLong = bb_120.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._leftShort = BB_120H1.Middle(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //21
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(900,indexPosition) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(900,indexPosition) <= 4);

   //22
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(400,indexPosition) <= 4);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(400,indexPosition) <= 4);

   //23
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(BB_120H1.Upper(10) - BB_120H1.Upper(1) > PointATR(40));
   GetLastFilter().AddLogicCondShort(BB_120H1.Lower(1) - BB_120H1.Lower(10) > PointATR(40));

   //24
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && numberBigWaveH1Bear == 1);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && numberBigWaveH1Bull == 1);

   //25
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Upper(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(waveBearIntoH1 && numberBigWaveH1Bear >= 2);
   GetLastFilter().AddLogicCondShort(waveBullIntoH1 && numberBigWaveH1Bull >= 2);

   //26
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(300,indexPosition) <= 5);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(300,indexPosition) <= 5);

   //27
   Create(1,true);
   GetLastTest1()._leftLong = BB_120H1.Middle(indexPosition)- bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - BB_120H1.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 100;
   GetLastTest1()._finish = 1000;

////////////BBH1+
////////////bb_120

   //28
   Create(2);
   GetLastTest1()._leftLong = bb_120.Upper(indexPosition) - bb_120.Lower(indexPosition);
   GetLastTest1()._leftShort = bb_120.Upper(indexPosition) - bb_120.Lower(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 700;
   GetLastTest1()._finish = 2000;

   //29-30
   Create();
   GetLastTest1()._leftLong = bb_120.Middle(10 + indexPosition) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - bb_120.Middle(10 + indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 100;
   RevertSign();

//////////MA_240
//////////SAW + ATR + KK

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLength);
   GetLastTest1()._leftShort = Saw(100,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 8;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLength);
   GetLastTest1()._leftShort = Saw(200,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 7;
   GetLastTest1()._finish = 12;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLength);
   GetLastTest1()._leftShort = Saw(500,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 20;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLength);
   GetLastTest1()._leftShort = Saw(1000,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 15;
   GetLastTest1()._finish = 30;

   //26
   Create(3);
   GetLastTest1()._leftLong = Saw(100,blueBullLength);
   GetLastTest1()._leftShort = Saw(100,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 6;

   //27
   Create(3);
   GetLastTest1()._leftLong = Saw(200,blueBullLength);
   GetLastTest1()._leftShort = Saw(200,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 8;

   //28
   Create(4);
   GetLastTest1()._leftLong = Saw(500,blueBullLength);
   GetLastTest1()._leftShort = Saw(500,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //29
   Create(4);
   GetLastTest1()._leftLong = Saw(1000,blueBullLength);
   GetLastTest1()._leftShort = Saw(1000,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 10;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(50,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(50,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(50,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(100,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(100,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(100,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //31
   Create(5);
   GetLastTest1()._leftLong = KK(200,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 2;

   //31
   Create(5,true);
   GetLastTest1()._leftLong = KK(200,blueBullLength,PERIOD_M15);
   GetLastTest1()._leftShort = KK(200,blueBearLength,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 2.8;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 2500;

   //20
   Create(6,true);
   GetLastTest1()._leftLong = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1000;

   //57
   Create(-1,true);
   GetLastTest1()._leftLong = Saw(indexPosition,1);
   GetLastTest1()._leftShort = Saw(indexPosition,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(indexPosition > 40);
   GetLastFilter().AddLogicCondShort(indexPosition > 40);

   //59
   Create(-1,true);
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M15);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M15);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;
   GetLastFilter().AddLogicCondLong(indexPosition > 40);
   GetLastFilter().AddLogicCondShort(indexPosition > 40);

////////   /// SAW + ATR + KK
////////   /// RSI Bull Long

   //49-50
   Create(7);
   GetLastTest1()._leftLong = RSITouchBBHigh(blueBullLength);
   GetLastTest1()._leftShort = RSITouchBBLow(blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 4;
   RevertSign();

   //51-52
   Create(7);
   GetLastTest1()._leftLong = RSIBullWithSearchFirstBar(80,waveBull.IndexHigh());
   GetLastTest1()._leftShort = RSIBearWithSearchFirstBar(80,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 3;
   RevertSign();

   //53-54
   Create(7);
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBar(waveBull.IndexHigh() - blueBullLength + 1,blueBullLength);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBar(waveBear.IndexLow() - blueBearLength + 1,blueBearLength);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.1;
   GetLastTest1()._finish = 8;
   RevertSign();

////////   /// RSI Bull Long
////////   /// RSI Bear Long

   //56
   Create(7);
   GetLastTest1()._leftLong = HowManyBearCand(50,blueBullLength);
   GetLastTest1()._leftShort = HowManyBullCand(50,blueBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 40;

   //58
   Create(8);
   GetLastTest1()._leftLong = rsiA10gLong;
   GetLastTest1()._leftShort = rsiA10gShort;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

////////// Length

   //59
   Create(9,true);
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //60
   Create(9,true);
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //61
   Create(9,true);
   GetLastTest1()._leftLong = totalBlueSpecialBull;
   GetLastTest1()._leftShort = totalBlueSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //62
   Create(9,true);
   GetLastTest1()._leftLong = arrayBlueBull.Total();
   GetLastTest1()._leftShort = arrayBlueBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(arrayAquaBull.Total() == 2);
   GetLastFilter().AddLogicCondShort(arrayAquaBear.Total() == 2);

   //63
   Create(9,true);
   GetLastTest1()._leftLong = arrayBlueBull.Total();
   GetLastTest1()._leftShort = arrayBlueBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(arrayAquaBull.Total() >= 3);
   GetLastFilter().AddLogicCondShort(arrayAquaBear.Total() >= 3);

   //64
   Create(-1,true);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,iHighest(_Symbol,PERIOD_M15,MODE_HIGH,indexPosition)) -  Bar(1).Close();
   GetLastTest1()._leftShort = Bar(1).Close() - iLow(_Symbol,PERIOD_M15,iLowest(_Symbol,PERIOD_M15,MODE_LOW,indexPosition));
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 10;
   GetLastTest1()._finish = 800;

   //65
   Create(10,true);
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //66
   Create(10,true);
   GetLastTest1()._leftLong = waveBull.Height();
   GetLastTest1()._leftShort = waveBear.Height();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //67
   Create(14,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(bb_120.CountBarsOverMiddle(indexPosition,1) <= 1);
   GetLastFilter().AddLogicCondShort(bb_120.CountBarsUnderMiddle(indexPosition,1) <= 1);

   //68
   Create(14,true);
   GetLastTest1()._leftLong = blueBullLength;
   GetLastTest1()._leftShort = blueBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(bb_120.CountBarsOverMiddle(indexPosition,1) <= 4);
   GetLastFilter().AddLogicCondShort(bb_120.CountBarsUnderMiddle(indexPosition,1) <= 4);

   //19
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverMiddle(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderMiddle(indexPosition,1) == 0);

   //19
   Create(14,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;
   GetLastFilter().AddLogicCondLong(BB_120H1.CountBarsOverUpper(indexPosition,1) == 0);
   GetLastFilter().AddLogicCondShort(BB_120H1.CountBarsUnderLower(indexPosition,1) == 0);

   //69
   Create(10,true);
   GetLastTest1()._leftLong = bb_120.Middle(indexPosition) - iLow(_Symbol,PERIOD_D1,5);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,5) - bb_120.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //70
   Create(10,true);
   GetLastTest1()._leftLong = bb_120.Middle(indexPosition) - iLow(_Symbol,PERIOD_D1,3);
   GetLastTest1()._leftShort = iHigh(_Symbol,PERIOD_D1,3) - bb_120.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //71
   Create(-1,true);
   GetLastTest1()._leftLong = iHigh(_Symbol,PERIOD_M15,waveBull.IndexHigh()) - bb_120.Middle(indexPosition);
   GetLastTest1()._leftShort = bb_120.Middle(indexPosition) - iLow(_Symbol,PERIOD_M15,waveBear.IndexLow());
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 600;
   GetLastTest1()._finish = 1500;

   //72
   Create(10,true);
   GetLastTest1()._leftLong = bb_120.Middle(indexPosition) - bb_120.Upper(waveBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(waveBearLength) - bb_120.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 3000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBull == 0);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBear == 0);

   //73
   Create(10,true);
   GetLastTest1()._leftLong = bb_120.Middle(indexPosition) - bb_120.Upper(waveBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(waveBearLength) - bb_120.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 4000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBull == 1);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBear == 1);

   //74
   Create(10,true);
   GetLastTest1()._leftLong = bb_120.Middle(indexPosition) - bb_120.Upper(waveBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(waveBearLength) - bb_120.Middle(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 4000;
   GetLastFilter().AddLogicCondLong(totalBlueSpecialBull >= 2);
   GetLastFilter().AddLogicCondShort(totalBlueSpecialBear >= 2);

   //80
   Create(11,true);
   GetLastTest1()._leftLong = waveBull.NewZIndex();
   GetLastTest1()._leftShort = waveBear.NewZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //81
   Create(11,true);
   GetLastTest1()._leftLong = waveBull.ZIndex();
   GetLastTest1()._leftShort = waveBear.ZIndex();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //82
   Create(11,true);
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 1000;
   GetLastFilter().AddLogicCondLong(waveBull.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBear.NewZIndex() >= 3);

   //83
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //84
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(waveBull.NewZIndex() >= 3);
   GetLastFilter().AddLogicCondShort(waveBear.NewZIndex() >= 3);

   //85
   Create();
   GetLastTest1()._leftLong = h1Bull;
   GetLastTest1()._leftShort = h1Bear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBull == 1 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBear == 1 && h2Bear > 0);

   //86
   Create();
   GetLastTest1()._leftLong = h1Bull;
   GetLastTest1()._leftShort = h1Bear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 1200;
   GetLastFilter().AddLogicCondLong(countStopedGreenDayBull >= 2 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(countStopedGreenDayBear >= 2 && h2Bear > 0);

   //87
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2Bull < 0.7 * h1Bull && countStopedGreenDayBull == 1 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(h2Bear < 0.7 * h1Bear && countStopedGreenDayBear == 1 && h2Bear > 0);

   //89
   Create(13);
   GetLastTest1()._leftLong = countStopedGreenDayBull;
   GetLastTest1()._leftShort = countStopedGreenDayBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;
   GetLastFilter().AddLogicCondLong(h2Bull > 0);
   GetLastFilter().AddLogicCondShort(h2Bear > 0);

   //91
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2Bull < 0.7 * h1Bull && countStopedGreenDayBull == 1 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(h2Bear < 0.7 * h1Bear && countStopedGreenDayBear == 1 && h2Bear > 0);

   //92
   Create(12);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2Bull > 0.7 * h1Bull && countStopedGreenDayBull == 1 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(h2Bear > 0.7 * h1Bear && countStopedGreenDayBear == 1 && h2Bear > 0);

   //95
   Create(12,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   GetLastFilter().AddLogicCondLong(h2Bull > 0 && countStopedGreenDayBull >= 2);
   GetLastFilter().AddLogicCondShort(h2Bear > 0 && countStopedGreenDayBear >= 2);

   //96
   Create(13);
   GetLastTest1()._leftLong = h2Bull/(h1Bull + DBL_EPSILON);
   GetLastTest1()._leftShort = h2Bear/(h1Bear + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h2Bull > 0 && countStopedGreenDayBull == 1);
   GetLastFilter().AddLogicCondShort(h2Bear > 0 && countStopedGreenDayBear == 1);

   //99
   Create(13,true);
   GetLastTest1()._leftLong = h2Bull/(h1Bull + DBL_EPSILON);
   GetLastTest1()._leftShort = h2Bear/(h1Bear + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.5;
   GetLastTest1()._finish = 1.7;
   GetLastFilter().AddLogicCondLong(h2Bull > 0 && countStopedGreenDayBull >= 2);
   GetLastFilter().AddLogicCondShort(h2Bear > 0 && countStopedGreenDayBear >= 2);

   //100
   Create();
   GetLastTest1()._leftLong = countBarsAfterGreenBull;
   GetLastTest1()._leftShort = countBarsAfterGreenBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;
   GetLastFilter().AddLogicCondLong(!isSpecialBull && h1Bull > PointATR(300) && countStopedGreenDayBull == 1 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBear && h1Bear > PointATR(300) && countStopedGreenDayBear == 1 && h2Bear > 0);

   //101
   Create(-1,true);
   GetLastTest1()._leftLong = countBarsAfterGreenBull;
   GetLastTest1()._leftShort = countBarsAfterGreenBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 60;
   GetLastFilter().AddLogicCondLong(!isSpecialBull && h1Bull > PointATR(300) && countStopedGreenDayBull >= 2 && h2Bull > 0);
   GetLastFilter().AddLogicCondShort(!isSpecialBear && h1Bear > PointATR(300) && countStopedGreenDayBear >= 2 && h2Bear > 0);

   //102
   Create(-1,true);
   GetLastTest1()._leftLong = datetimeNow.day_of_year;
   GetLastTest1()._leftShort = datetimeNow.day_of_year;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 347;
   GetLastTest1()._finish = 366;

   //103
   Create(-1,true);
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 120;
   GetLastFilter().AddLogicCondLong(datetimeNow.hour >= 20);
   GetLastFilter().AddLogicCondShort(datetimeNow.hour >= 20);

   //int total = Total();
   //int stop = 0;
}


//void CMA120BaseTP::CreateAndAdd_P2()
//{
//   int indexPosition = iBarShift(_Symbol,PERIOD_M15,_position.Time());
//
//   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
//   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
//   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
//
//   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBull;
//   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
//
//   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
//   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
//
//   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBear;
//   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);
//
//   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();
//   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);
//
//   CArrayMABull *arrayBlueBull = waveBull.GetArrayBlue();
//   CMABull *blueBull = arrayBlueBull.At(arrayBlueBull.Total() - 1);
//
//   CArrayMABear *arrayBlueBear = waveBear.GetArrayBlue();
//   CMABear *blueBear = arrayBlueBear.At(arrayBlueBear.Total() - 1);
//
//   double rsiOpentoNowBull = RSIBull(indexPosition + 1,1);
//   double rsiOpentoNowBear = RSIBear(indexPosition + 1,1);
//
//   double maxMAProfitLong = 0;
//   double maxMAProfitShort = 0;
//   for(int i = 1; i <= MathMin(indexPosition, 60); i++)
//   {
//      maxMAProfitLong = MathMax(maxMAProfitLong, iHigh(_Symbol, PERIOD_M15,i) - MA_240.MA(indexPosition));
//      maxMAProfitShort = MathMax(maxMAProfitShort, MA_240.MA(indexPosition) - iLow(_Symbol, PERIOD_M15,i));
//
//   }
//
//   int blueBullLength = (blueBull != NULL) ? blueBull.Length() : 0;
//   int blueBearLength = (blueBear != NULL) ? blueBear.Length() : 0;
//
//   //104
//   Create(14,true);
//   GetLastTest1()._leftLong = blueBullLength;
//   GetLastTest1()._leftShort = blueBearLength;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 20;
//   GetLastTest1()._finish = 100;
//
//   GetLastTest2()._leftLong = arrayBlueBull.Total();
//   GetLastTest2()._leftShort = arrayBlueBear.Total();
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 0;
//   GetLastTest2()._finish = 9;
//   GetLastFilter().AddLogicCondLong(bb_120.CountBarsOverUpper(indexPosition,1) <= 1);
//   GetLastFilter().AddLogicCondShort(bb_120.CountBarsUnderLower(indexPosition,1) <= 1);
//
//   //105
//   Create(14,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 20;
//   GetLastTest1()._finish = 80;
//
//   GetLastTest2()._leftLong = maxMAProfitLong;
//   GetLastTest2()._leftShort = maxMAProfitShort;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 100;
//   GetLastTest2()._finish = 600;
//
//   //107
//   Create(15,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 10;
//   GetLastTest1()._finish = 100;
//
//   GetLastTest2()._leftLong = rsiOpentoNowBull;
//   GetLastTest2()._leftShort = rsiOpentoNowBear;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 1.6;
//
//   //108
//   Create(15,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 10;
//   GetLastTest1()._finish = 60;
//
//   GetLastTest2()._leftLong = rsiOpentoNowBull;
//   GetLastTest2()._leftShort = rsiOpentoNowBear;
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 1.6;
//   GetLastFilter().AddLogicCondLong(bb_120.CountBarsOverUpper(blueBullLength,1) <= 1);
//   GetLastFilter().AddLogicCondShort(bb_120.CountBarsUnderLower(blueBearLength,1) <= 1);
//
//   //109
//   Create(16,true);
//   GetLastTest1()._leftLong = indexPosition;
//   GetLastTest1()._leftShort = indexPosition;
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 50;
//   GetLastTest1()._finish = 110;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(1) - bb_120.Middle(blueBullLength);
//   GetLastTest2()._leftShort = bb_120.Middle(blueBearLength) - BB_120H1.Lower(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //110
//   Create(16,true);
//   GetLastTest1()._leftLong = waveBull.NewZIndex();
//   GetLastTest1()._leftShort = waveBear.NewZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(blueBullLength) - bb_120.Middle(blueBullLength);
//   GetLastTest2()._leftShort = bb_120.Middle(blueBearLength) - BB_120H1.Lower(blueBullLength);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //111
//   Create(16,true);
//   GetLastTest1()._leftLong = arrayBlueBull.Total();
//   GetLastTest1()._leftShort = arrayBlueBear.Total();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = BB_120H1.Upper(blueBullLength) - bb_120.Middle(blueBullLength);
//   GetLastTest2()._leftShort = bb_120.Middle(blueBearLength) - BB_120H1.Lower(blueBullLength);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 400;
//   GetLastTest2()._finish = 1300;
//
//   //112
//   Create(-1,true);
//   GetLastTest1()._leftLong = arrayBlueBull.Total();
//   GetLastTest1()._leftShort = arrayBlueBear.Total();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1;
//   GetLastTest1()._finish = 10;
//
//   GetLastTest2()._leftLong = waveBull.NewZIndex();
//   GetLastTest2()._leftShort = waveBear.NewZIndex();
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1;
//   GetLastTest2()._finish = 10;
//
//   //113
//   Create(2,true);
//   GetLastTest1()._leftLong = waveBull.ZIndex();
//   GetLastTest1()._leftShort = waveBear.ZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = bb_120.Delta(1);
//   GetLastTest2()._leftShort = bb_120.Delta(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //114
//   Create(2,true);
//   GetLastTest1()._leftLong = waveBull.NewZIndex();
//   GetLastTest1()._leftShort = waveBear.NewZIndex();
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 0;
//   GetLastTest1()._finish = 9;
//
//   GetLastTest2()._leftLong = bb_120.Delta(1);
//   GetLastTest2()._leftShort = bb_120.Delta(1);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //116
//   Create();
//   GetLastTest1()._leftLong = RSIBearWithSearchFirstBar(waveBull.IndexHigh() - blueBullLength + 1,blueBullLength);
//   GetLastTest1()._leftShort = RSIBullWithSearchFirstBar(waveBear.IndexLow() - blueBearLength + 1,blueBearLength);
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1.6;
//   GetLastTest1()._finish = 2.5;
//
//   GetLastTest2()._leftLong = RSILow(100,waveBull.IndexHigh() + 1);
//   GetLastTest2()._leftShort = RSIHigh(100,waveBear.IndexLow() + 1);
//   GetLastTest2()._sign = SIGN_LESS;
//   GetLastTest2()._right = FUN_VARIABLE;
//   GetLastTest2()._start = 1.1;
//   GetLastTest2()._finish = 2;
//
//   //117
//   Create(2,true);
//   GetLastTest1()._leftLong = RSITouchBBHigh(blueBullLength);
//   GetLastTest1()._leftShort = RSITouchBBLow(blueBearLength);
//   GetLastTest1()._sign = SIGN_MORE;
//   GetLastTest1()._right = FUN_VARIABLE;
//   GetLastTest1()._start = 1.6;
//   GetLastTest1()._finish = 6;
//
//   GetLastTest2()._leftLong = bb_120.Delta(blueBullLength);
//   GetLastTest2()._leftShort = bb_120.Delta(blueBearLength);
//   GetLastTest2()._sign = SIGN_MORE;
//   GetLastTest2()._right = FUN_POINT_ATR;
//   GetLastTest2()._start = 600;
//   GetLastTest2()._finish = 1500;
//
//   //int total = Total();
//   //int stop = 0;
//}
